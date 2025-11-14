#INCLUDE "Protheus.ch"

//------------------------------------------------------------------------
/*/{Protheus.doc} NFE11R101
Funcao que atualiza as tabelas da NF-e e NFS-e Protheus 10

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.
			aOrdem		Array com a tabela e proxima ordem do campo

@return		Nil
@obs
/*/
//-------------------------------------------------------------------------
Function NFE11R101(cUpdate, aOrdem)
Local aRet      := {{},{},{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX6                                    ³
//³ aRet[06] - Array com os dados SX7                                    ³
//³ aRet[07] - Array com os dados SXA                                    ³
//³ aRet[08] - Array com os dados SXB                                    ³
//³ aRet[09] - Array com os dados SX1                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := NFEAtuSX2(cUpdate)
aRet[2] := NFEAtuSIX(cUpdate)
aRet[3] := NFEAtuSX3(cUpdate,@aOrdem)
aRet[4] := NFEAtuSX5(cUpdate)
aRet[5] := NFEAtuSX6(cUpdate)
aRet[6] := NFEAtuSX7(cUpdate)
aRet[7] := NFEAtuSXA(cUpdate)
aRet[8] := NFEAtuSXB(cUpdate)
aRet[9] := NFEAtuSX1(cUpdate)

//-- Atualizacao dos Helps
NFEAtuHlp(cUpdate)

Return(aRet)

//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSX2
Retorna os dados para atualizacao do SX2 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX2		Array com dados para atualizacao do SX2
@obs
/*/
//-----------------------------------------------------------------------
Static Function NFEAtuSX2(cUpdate)
Local aSX2      := {}
/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Local cPath     := ""
Local cNome     := ""


Do Case

	Case "NFE11R101" $ cUpdate

		cNome:= SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)
		cPath:= Posicione('SX2',1,'DT6','X2_PATH')

		AAdd(aSX2,{	"DWY",; 					//Chave
						cPath,;					//Path
						"DWY"+cNome,;			//Nome do Arquivo
						"Feriados Regionais",;	//Nome Port
						"Feriados Relionales",;	//Nome Esp
						"Regional Holidays",;	//Nome Ing
						0,;						//Delete
						"C",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S"})					//Pyme
EndIF
EndCase
*/
Local cPath     := ""
Local cNome     := ""

Do Case

	Case "NFE11R122" $ cUpdate

		cNome:= SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)
		cPath:= Posicione('SX2',1,'DT6','X2_PATH')

		AAdd(aSX2,{	"C00",; 					//Chave
						cPath,;					//Path
						"C00"+cNome,;			//Nome do Arquivo
						"Manifesto do Destinatario",;	//Nome Port
						"Manifesto do Destinatario",;	//Nome Esp
						"Manifesto do Destinatario",;	//Nome Ing
						0,;						//Delete
						"E",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S",;					//Pyme
						"C00_FILIAL+C00_CHVNFE"})//Unico

	case "NFE11R153" $ cUpdate

		cNome:= SM0->M0_CODIGO+"0"
		cPath:= Posicione('SX2',1,'DT6','X2_PATH')

		AAdd(aSX2,{	"C0P",; 					//Chave
						cPath,;					//Path
						"C0P"+cNome,;			//Nome do Arquivo
						"Tabela de AIDF",;	//Nome Port
						"Tabela de AIDF",;	//Nome Esp
						"Tabela de AIDF",;	//Nome Ing
						0,;						//Delete
						"E",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S",;					//Pyme
						"C0P_FILIAL+C0P_RPS+C0P_BLOCO+C0P_SEQ"})//Unico

	Case "NFE11R157" $ cUpdate

		cNome:= SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)
		cPath:= Posicione('SX2',1,'DT6','X2_PATH')

		AAdd(aSX2,{	"CC0",; 				//Chave
						cPath,;				//Path
						"CC0"+cNome,;			//Nome do Arquivo
						"Manifesto Documentos Fiscais",;//Nome Port
						"Manifesto Tax Documents",;		//Nome Esp
						"Documentos Tributarios Manifiesto",;	//Nome Ing
						0,;						//Delete
						"E",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S",;					//Pyme
						"CC0_FILIAL+CC0_SERMDF+CC0_NUMMDF"})//Unico
EndCase

Return(aSX2)


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSIX
Retorna os dados para atualizacao do SIX conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSIX		Array com dados para atualizacao do SIX
@obs
/*/
//-----------------------------------------------------------------------
Static Function NFEAtuSIX(cUpdate)
Local aSIX := {}

/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case

	Case "NFE11R101" $ cUpdate
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ OPERADORAS x ROTAS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aSIX,{	"DEK",; 										//Indice
					"3",;                  							//Ordem
					"DEK_FILIAL+DEK_ROTA+DEK_FROVEI+DEK_CODOPE",;	//Chave
					"Rota + Frota + Cod. Operad. ",; 				//Descricao Port.
					"",;											//Descricao Spa.
					"",;											//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
EndCase
*/

Do Case
	Case "NFE11R122" $ cUpdate
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ OPERADORAS x ROTAS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aSIX,{	"C00",; 										//Indice
					"1",;                  							//Ordem
					"C00_FILIAL+C00_CHVNFE",;						//Chave
					"Filial + Chave da NFe",;		 				//Descricao Port.
					"",;											//Descricao Spa.
					"",;											//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
	Case "NFE11R153" $ cUpdate
		aadd(aSIX,{	"C0P",; 										//Indice
					"1",;                  							//Ordem
					"C0P_FILIAL+C0P_RPS+C0P_BLOCO+C0P_SEQ",;						//Chave
					"Filial +RPS +BLOCO +SEQ",;		 						//Descricao Port.
					"",;											//Descricao Spa.
					"",;											//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		aadd(aSIX,{	"C0P",; 									//Indice
					"2",;                  							//Ordem
					"C0P_FILIAL+C0P_BLOCO+C0P_SEQ",;			//Chave
					"Filial +BLOCO +SEQ",;						//Descricao Port.
					"",;											//Descricao Spa.
					"",;											//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})

	Case "NFE11R157" $ cUpdate
		aadd(aSIX,{	"CC0",; 									//Indice
					"1",;                  							//Ordem
					"CC0_FILIAL+CC0_SERMDF+CC0_NUMMDF",;		//Chave
					"Filial + Serie e Numero MDFe",; 			//Descricao Port.
					"Sucursal + Serie e Numero MDFe",;			//Descricao Spa.
					"Branch + MDFe Series and Number",;		//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq

	Case "NFE11R120" $ cUpdate
		aadd(aSIX,{	"SF3",; 									//Indice
					"8",;                  						//Ordem
					"F3_FILIAL+F3_NFELETR+DTOS(F3_EMINFE)+F3_CLIEFOR+F3_LOJA+DTOS(F3_DTCANC)+F3_CODRSEF+F3_CODRET",;		//Chave
					"NF Eletr.+Emissao NF-e+Clien/Fornec+Loja+DTExclusao+Ret Pref.+Ret ER  ",; 		//Descricao Port.
					"NF Eletr.+Emissao NF-e+Clien/Fornec+Loja+DTExclusao+Ret Pref.+Ret ER  ",;		//Descricao Spa.
					"NF Eletr.+Emissao NF-e+Clien/Fornec+Loja+DTExclusao+Ret Pref.+Ret ER  ",;		//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq

EndCase

Return(aSIX)
//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSX3
Retorna os dados para atualizacao do SX3 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX3		Array com dados para atualizacao do SX3
@obs
/*/
//-----------------------------------------------------------------------
Static Function NFEAtuSX3(cUpdate, aOrdem)

Local aSX3      := {}
Local aPropCpos	:= {}
Local aTemp		:= {}

Local cOrdem2	:= ""

Local lExist	:= .F.

Default	aOrdem	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPropCpos	:= getPropSX3()

Do Case

	Case "NFE11R101" $ cUpdate
		Aadd(aSX3,{	"SB5",;						//Arquivo
					"75",;						//Ordem
					"B5_DESCNFE",;				//Campo
					"M",;						//Tipo
					500,;						//Tamanho
					0,;					   		//Decimal
					'Inf.Ad.Prod',;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Inf. Adicionais da NFE",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME
	Case "NFE11R104" $ cUpdate
		If (SF2->(FieldPos('F2_CLEOK')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_CLEOK')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_CLEOK  ",;				//Campo
					"C",;						//Tipo
					004,;						//Tamanho
					0,;					   		//Decimal
					'Flag CLe',;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Flag da capa de lote",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME
		If (SF2->(FieldPos('F2_CHVCLE')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_CHVCLE')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_CHVCLE",;				//Campo
					"C",;						//Tipo
					014,;						//Tamanho
					0,;					   		//Decimal
					'Chave CLe',;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Chave da Capa de Lote",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF2->(FieldPos('F2_IDCLE')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_IDCLE')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_IDCLE",;				//Campo
					"C",;						//Tipo
					012,;						//Tamanho
					0,;					   		//Decimal
					'ID_CLE',;					//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Identificacao da CLe",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (DA3->(FieldPos('DA3_TIPTRA')) == 0)
			cOrdem:=RetornaOrdem("DA3",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('DA3_TIPTRA')
	    EndIf
		Aadd(aSX3,{	"DA3",;						//Arquivo
					cOrdem,;					//Ordem
					"DA3_TIPTRA",;				//Campo
					"C",;						//Tipo
					002,;						//Tamanho
					0,;					   		//Decimal
					'Tipo Transp',;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Tipo do Transporte",;		//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"R=rodoviario;AE=Aereo;AQ=Aquaviario;F=Ferroviario;D=Dutoviario;O=Outro",;//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	// Carta de Correcao Eletronica - CC-e
	Case "NFE11R106" $ cUpdate
		If (SF2->(FieldPos('F2_EVENFLG')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_EVENFLG')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_EVENFLG",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					001,;						//Tamanho
					0,;					   		//Decimal
					"Flag CCe",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Flag da carta de correcao",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	   	If (SF2->(FieldPos('F2_IDCCE')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_IDCCE')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_IDCCE",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					054,;						//Tamanho
					0,;					   		//Decimal
					"Id CC-e",;					//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Id da CC-e",;				//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

        //Entrada
        If (SF1->(FieldPos('F1_EVENFLG')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_EVENFLG')
	    EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_EVENFLG",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					001,;						//Tamanho
					0,;					   		//Decimal
					"Flag CCe",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Flag da carta de correcao",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF1->(FieldPos('F1_IDCCE')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_IDCCE')
	    EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_IDCCE",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					054,;						//Tamanho
					0,;					   		//Decimal
					"Id CC-e",;					//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Id da CC-e",;				//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	Case "NFE11R109" $ cUpdate
		If (CC2->(FieldPos('CC2_CDSIAF')) == 0)
			cOrdem:=RetornaOrdem("CC2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('CC2_CDSIAF')
	    EndIf
		Aadd(aSX3,{	"CC2",;						//Arquivo
					cOrdem,;					//Ordem
					"CC2_CDSIAF",;				//Campo
					"C",;						//Tipo
					004,;						//Tamanho
					0,;					   		//Decimal
					"Cod.Mun.SIAF",;			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Cod.Municipio SIAFI",;		//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					""})						//PYME


	// Registro de Saida - NF-e
	Case "NFE11R113" $ cUpdate
		If (SF2->(FieldPos('F2_FLAGRGS')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_FLAGRGS')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_FLAGRGS",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					004,;						//Tamanho
					0,;					   		//Decimal
					"Flag CCe",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Flag da carta de correcao",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF2->(FieldPos('F2_IDRGS')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_IDRGS')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_IDRGS",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					054,;						//Tamanho
					0,;					   		//Decimal
					"Id CC-e",;					//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Id da CC-e",;				//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF2->(FieldPos('F2_CODRGS')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_CODRGS')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_CODRGS",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					001,;						//Tamanho
					0,;					   		//Decimal
					"Status RGS",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Status registro saida",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

        //Entrada
		If (SF1->(FieldPos('F1_FLAGRGS')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_FLAGRGS')
	    EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_FLAGRGS",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					004,;						//Tamanho
					0,;					   		//Decimal
					"Flag CCe",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Flag da carta de correcao",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF1->(FieldPos('F1_IDRGS')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_IDRGS')
	    EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_IDRGS",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					054,;						//Tamanho
					0,;					   		//Decimal
					"Id CC-e",;					//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Id da CC-e",;				//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME
		If (SF1->(FieldPos('F1_CODRGS')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_CODRGS')
	    EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_CODRGS",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					001,;						//Tamanho
					0,;					   		//Decimal
					"Status RGS",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Status registro saida",;  //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME
    Case "NFE11R114" $ cUpdate
		//saida
		If (SF2->(FieldPos('F2_DAUTNFE')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_DAUTNFE')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_DAUTNFE",;				//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data de Autorizacao da NFe",;//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Data de Autorizacao da NFe",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF2->(FieldPos('F2_HAUTNFE')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_HAUTNFE')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;					//Ordem
					"F2_HAUTNFE",;				//Campo
					"C",;						//Tipo
					005,;						//Tamanho
					0,;					   		//Decimal
					"Hora de Autorizacao da NFe",;//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Hora de Autorizacao da NFe",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME
		//entrada
		If (SF1->(FieldPos('F1_DAUTNFE')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_DAUTNFE')
	    EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_DAUTNFE",;				//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data de Autorizacao da NFe",;//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Data de Autorizacao da NFe",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF1->(FieldPos('F1_HAUTNFE')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_HAUTNFE')
	    EndIf

		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_HAUTNFE",;				//Campo
					"C",;						//Tipo
					005,;						//Tamanho
					0,;					   		//Decimal
					"Hora de Autorizacao da NFe",;//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Hora de Autorizacao da NFe",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME
	Case "NFE11R116" $ cUpdate
		If (AF8->(FieldPos('AF8_ART')) == 0)
			cOrdem:=RetornaOrdem("AF8",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('AF8_ART')
	    EndIf
		Aadd(aSX3,{	"AF8",;						//Arquivo
					cOrdem,;					//Ordem
					"AF8_ART",;					//Campo
					"C",;						//Tipo
					015,;						//Tamanho
					0,;					   		//Decimal
					"Codigo Art",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Anotação Responsab Técn",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	// Job NFSe
	Case "NFE11R120" $ cUpdate
		If (SF3->(FieldPos('F3_CODRET')) == 0)
			cOrdem:=RetornaOrdem("SF3",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F3_CODRET')
	    EndIf
		Aadd(aSX3,{	"SF3",;						//Arquivo
					cOrdem,;					//Ordem
					"F3_CODRET",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					010,;						//Tamanho
					0,;					   		//Decimal
					"Cod retorno",;  			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Codigo de retorno da Nfse",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		If (SF3->(FieldPos('F3_DESCRET')) == 0)
			cOrdem:=RetornaOrdem("SF3",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F3_DESCRET')
	    EndIf
		Aadd(aSX3,{	"SF3",;						//Arquivo
					cOrdem,;					//Ordem
					"F3_DESCRET",;				//Campo
					"C",;						//Tipo:	1-Nfe com evento vinculado ### 2-Nfe sem evento vinculado
					250,;						//Tamanho
					0,;					   		//Decimal
					"Desc retorno",;			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Desc do retorno da Nfse",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	Case "NFE11R122" $ cUpdate
		cOrdem:=RetornaOrdem("C00",@aOrdem)
		IF (cOrdem == "01")
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_FILIAL')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_FILIAL",;				//Campo
					"C",;						//Tipo
					FWSizeFilial(),;			//Tamanho
					0,;					   		//Decimal
					"Filial",;			       	//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Filial do Sistema",;    	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_CHVNFE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_CHVNFE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_CHVNFE",;				//Campo
					"C",;						//Tipo
					044,;						//Tamanho
					0,;					   		//Decimal
					"Chave da NFe",;  			//Titulo
					"",;						//Titulo SPA
					"",;				    	//Titulo ENG
					"Chave de Acesso da NFe",;  //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or.(C00->(FieldPos('C00_SERNFE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_SERNFE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_SERNFE",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Serie",;		            //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Serie da NFe",;            //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or.(C00->(FieldPos('C00_NUMNFE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_NUMNFE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_NUMNFE",;				//Campo
					"C",;						//Tipo
					009,;						//Tamanho
					0,;					   		//Decimal
					"Numero",;		           	//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Numero da NFe",;           //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_VLDOC')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_VLDOC')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_VLDOC",;				//Campo
					"N",;						//Tipo
					013,;						//Tamanho
					2,;					   		//Decimal
					"Valor NFe",;			    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Valor total do documento",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@E 99,999,999,999.99",;//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_STATUS')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_STATUS')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_STATUS",;				//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Status",;					//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Status da Manifestacao",;  //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_SITDOC')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_SITDOC')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_SITDOC",;				//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Sit. NFe",;		    	//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Situacao do Documento",;   //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_NOEMIT')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_NOEMIT')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_NOEMIT",;				//Campo
					"C",;						//Tipo
					060,;						//Tamanho
					0,;					   		//Decimal
					"Nome/Razao",;		        //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Nome/Razao Social do emitente",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME


		IF !lExist .or.(C00->(FieldPos('C00_CNPJEM')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_CNPJEM')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_CNPJEM",;				//Campo
					"C",;						//Tipo
					014,;						//Tamanho
					0,;					   		//Decimal
					"Cpf/Cnpj",;			    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Cnpj do emitente",;        //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or.(C00->(FieldPos('C00_IEEMIT')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_IEEMIT')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_IEEMIT",;				//Campo
					"C",;						//Tipo
					018,;						//Tamanho
					0,;					   		//Decimal
					"Iscr. Est.",;      		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"IE do emitente",;          //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME


		IF !lExist .or. (C00->(FieldPos('C00_MESNFE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_MESNFE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_MESNFE",;				//Campo
					"C",;						//Tipo
					002,;						//Tamanho
					0,;					   		//Decimal
					"Mes Emissao",;             //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Mes de emissao da NFe",;   //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_ANONFE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_ANONFE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C00_ANONFE",;				//Campo
					"C",;						//Tipo
					004,;						//Tamanho
					0,;					   		//Decimal
					"Ano Emissao",;				//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Ano de emissao da NFe",;   //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_DTEMI')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_DTEMI')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"C00_DTEMI",;				//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data Emis.",;		        //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Data de Emissao",;         //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME


		IF !lExist .or. (C00->(FieldPos('C00_DTREC')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_DTREC')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"C00_DTREC",;				//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data Aut.",;			    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Data recebimento",;        //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[2][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_CODRET')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_CODRET')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"C00_CODRET",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Cod.Process.",;            //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Status da Resposta",;   //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_DESRES')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_DESRES')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"C00_DESRES",;				//Campo
					"C",;						//Tipo
					150,;						//Tamanho
					0,;					   		//Decimal
					"Desc.Proces.",;               //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Descricao do Processamento",;   //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_OK')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_OK')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"C00_OK",;				//Campo
					"C",;						//Tipo
					004,;						//Tamanho
					0,;					   		//Decimal
					"OK",;			            //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"OK",;   						//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"",;						//PROPRI
					"N",;						//BROWSE
					"",;						//VISUAL
					"",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					""})						//PYME

		IF !lExist .or. (C00->(FieldPos('C00_CODEVE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C00_CODEVE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C00",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"C00_CODEVE",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Cod.Evento.",;            //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Status do Evento",;   //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	Case "NFE11R124" $ cUpdate
		If (SA1->(FieldPos('A1_OUTRMUN')) == 0)
			cOrdem:=RetornaOrdem("SA1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('A1_OUTRMUN')
	    EndIf
		Aadd(aSX3,{	"SA1",;						//Arquivo
					cOrdem,;					//Ordem
					"A1_OUTRMUN",;	    		//Campo
					"C",;						//Tipo
					010,;						//Tamanho
					0,;					   		//Decimal
					"Outros Mun. ",;    		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Cod. Outros Municipios",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	Case "NFE11R182" $ cUpdate
		If (SA2->(FieldPos('A2_CONTRIB')) == 0)
			cOrdem:=RetornaOrdem("SA2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('A2_CONTRIB')
	    EndIf
		Aadd(aSX3,{	"SA2",;					//Arquivo
					cOrdem,;						//Ordem
					"A2_CONTRIB",;				//Campo
					"C",;							//Tipo
					001,;							//Tamanho
					0,;					   			//Decimal
					"Contribuinte",; 	    		//Titulo
					"",;							//Titulo SPA
					"",;							//Titulo ENG
					"Contribuinte do ICMS",;		//Descricao
					"",; 							//Descricao SPA
					"",;							//Descricao ENG
					"@!",;							//Picture
					'Pertence(" 12")',;  		//VALID
					aPropCpos[4][2][1],;			//USADO
					"",;							//RELACAO
					"",;	   						//F3
					1,;		   						//NIVEL
					aPropCpos[4][2][2],;			//RESERV
					"",;							//CHECK
					"",;							//TRIGGER
					"S",;							//PROPRI
					"S",;							//BROWSE
					"A",;							//VISUAL
					"R",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"1=Sim;2=Não",;				//CBOX
					"1=Si;2=No",;	     			//CBOX SPA
					"1=Yes;2=No",;	   			//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"",;							//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME

		aPHelpPor := {"Indica se o fornecedor é contribuinte ou",;
					   "não do ICMS em seu estado. Caso este",;
					   "campo esteja configurado como 2-Não,",;
					   "mesmo que o fornecedor possua Inscrição",;
					   "Estadual, ele será tratado como não",;
					   "contribuinte do ICMS pelo sistema,",;
					   "utilizando essa configuração para",;
					   "determinar a alíquota do ICMS durante",;
					   "o faturamento."}

		aPHelpEng := {"Indica se o fornecedor é contribuinte ou",;
					   "não do ICMS em seu estado. Caso este",;
					   "campo esteja configurado como 2-Não,",;
					   "mesmo que o fornecedor possua Inscrição",;
					   "Estadual, ele será tratado como não",;
					   "contribuinte do ICMS pelo sistema,",;
					   "utilizando essa configuração para",;
					   "determinar a alíquota do ICMS durante",;
					   "o faturamento."}

		aPHelpSpa := {"Indica se o fornecedor é contribuinte ou",;
					   "não do ICMS em seu estado. Caso este",;
					   "campo esteja configurado como 2-Não,",;
					   "mesmo que o fornecedor possua Inscrição",;
					   "Estadual, ele será tratado como não",;
					   "contribuinte do ICMS pelo sistema,",;
					   "utilizando essa configuração para",;
					   "determinar a alíquota do ICMS durante",;
					   "o faturamento."}

		PutHelp("PA2_CONTRIB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		Case "NFE11R185" $ cUpdate

			If (SC5->(FieldPos('C5_CLIRET')) == 0)
				cOrdem:=RetornaOrdem("SC5",@aOrdem)
		    Else
		    	cOrdem:=GetOrdem('C5_CLIRET')
		    EndIf
			Aadd(aSX3,{	"SC5",;					//Arquivo
						cOrdem,;						//Ordem
						"C5_CLIRET",;				//Campo
						"C",;							//Tipo
						6,;							//Tamanho
						0,;					   			//Decimal
						"Cli.Retirada",; 	    		//Titulo
						"Cli.Retirada",;				//Titulo SPA
						"Cli.Retirada",;				//Titulo ENG
						"Cli.Retirada",;				//Descricao
						"Cli.Retirada",; 				//Descricao SPA
						"Cli.Retirada",;				//Descricao ENG
						"@!",;							//Picture
						'ExistCpo("SA1")',; 	 		//VALID
						aPropCpos[4][2][1],;			//USADO
						"",;							//RELACAO
						"SA1",;	   						//F3
						1,;		   						//NIVEL
						aPropCpos[4][2][2],;			//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;	   			  			//CBOX SPA
						"",;	   						//CBOX ENG
						"",;							//PICTVAR
						"IIF(M->C5_TIPO$'DB',.F.,.T.)",;//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S"})							//PYME

			aPHelpPor := {"Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpEng := {"Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpSpa := {"Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			PutHelp("C5_CLIRET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

			If (SC5->(FieldPos('C5_LOJARET')) == 0)
				cOrdem:=RetornaOrdem("SC5",@aOrdem)
		    Else
		    	cOrdem:=GetOrdem('C5_LOJARET')
		    EndIf
			Aadd(aSX3,{	"SC5",;					//Arquivo
						cOrdem,;						//Ordem
						"C5_LOJARET",;				//Campo
						"C",;							//Tipo
						2,;							//Tamanho
						0,;					   			//Decimal
						"Lj. Retirada",; 	    		//Titulo
						"Lj. Retirada",;				//Titulo SPA
						"Lj. Retirada",;				//Titulo ENG
						"Lj. Retirada",;				//Descricao
						"Lj. Retirada",; 				//Descricao SPA
						"Lj. Retirada",;				//Descricao ENG
						"@!",;							//Picture
						'ExistCpo("SA1",M->C5_CLIRET+M->C5_LOJARET)',; 	 		//VALID
						aPropCpos[4][2][1],;			//USADO
						"",;							//RELACAO
						"",;	   						//F3
						1,;		   						//NIVEL
						aPropCpos[4][2][2],;			//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;	   			  			//CBOX SPA
						"",;	   						//CBOX ENG
						"",;							//PICTVAR
						"IIF(M->C5_TIPO$'DB',.F.,.T.)",;//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S"})							//PYME

			aPHelpPor := {"Loja do Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpEng := {"Loja do Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpSpa := {"Loja do Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			PutHelp("C5_LOJARET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

			If (SF2->(FieldPos('F2_CLIRET')) == 0)
				cOrdem:=RetornaOrdem("SF2",@aOrdem)
		    Else
		    	cOrdem:=GetOrdem('F2_CLIRET')
		    EndIf
			Aadd(aSX3,{	"SF2",;						//Arquivo
						cOrdem,;					//Ordem
						"F2_CLIRET",;				//Campo
						"C",;						//Tipo
						6,;							//Tamanho
						0,;					   		//Decimal
						"Cli.Retirada",; 	    	//Titulo
						"Cli.Retirada",;			//Titulo SPA
						"Cli.Retirada",;			//Titulo ENG
						"Cli.Retirada",;			//Descricao
						"Cli.Retirada",; 			//Descricao SPA
						"Cli.Retirada",;			//Descricao ENG
						"@!",;						//Picture
						'',; 	 					//VALID
						aPropCpos[4][2][1],;		//USADO
						"",;						//RELACAO
						"",;	   					//F3
						1,;		   					//NIVEL
						aPropCpos[4][2][2],;		//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"",;						//PROPRI
						"N",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;	   			  		//CBOX SPA
						"",;	   					//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S"})						//PYME

			aPHelpPor := {"Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpEng := {"Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpSpa := {"Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			PutHelp("F2_CLIRET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

			If (SF2->(FieldPos('F2_LOJARET')) == 0)
				cOrdem:=RetornaOrdem("SF2",@aOrdem)
		    Else
		    	cOrdem:=GetOrdem('F2_LOJARET')
		    EndIf
			Aadd(aSX3,{	"SF2",;					//Arquivo
						cOrdem,;						//Ordem
						"F2_LOJARET",;				//Campo
						"C",;							//Tipo
						2,;							//Tamanho
						0,;					   			//Decimal
						"Lj. Retirada",; 	    		//Titulo
						"Lj. Retirada",;				//Titulo SPA
						"Lj. Retirada",;				//Titulo ENG
						"Lj. Retirada",;				//Descricao
						"Lj. Retirada",; 				//Descricao SPA
						"Lj. Retirada",;				//Descricao ENG
						"@!",;					   		//Picture
						'',; 	 						//VALID
						aPropCpos[4][2][1],;			//USADO
						"",;							//RELACAO
						"",;	   						//F3
						1,;		   						//NIVEL
						aPropCpos[4][2][2],;			//RESERV
						"",;							//CHECK
						"",;							//TRIGGER
						"",;							//PROPRI
						"N",;							//BROWSE
						"A",;							//VISUAL
						"R",;							//CONTEXT
						"",;							//OBRIGAT
						"",;							//VLDUSER
						"",;							//CBOX
						"",;	   			  			//CBOX SPA
						"",;	   						//CBOX ENG
						"",;							//PICTVAR
						"",;							//WHEN
						"",;							//INIBRW
						"",;							//SXG
						"",;							//FOLDER
						"S"})							//PYME

			aPHelpPor := {"Loja do Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpEng := {"Loja do Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			aPHelpSpa := {"Loja do Cliente de Retirada para geração da ",;
						   "o grupo de tag <Retirada> no arquivo",;
						   " xml para transmissão."}

			PutHelp("F2_LOJARET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R125" $ cUpdate
		aTemp	:= getRegSX3( "E1_NFELETR" )
		if !empty( aTemp )
			aTemp[5]	:= 15 // X3_TAMANHO
			aTemp[19]	:= aPropCpos[4][2][2] // X3_RESERV
			aAdd( aSX3, aTemp )
		endif

	Case "NFE11R127" $ cUpdate
		If (SF3->(FieldPos('F3_SERTXT')) == 0)
			cOrdem:=RetornaOrdem("SF3",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F3_SERTXT')
	    EndIf
		Aadd(aSX3,{	"SF3",;						//Arquivo
					cOrdem,;					//Ordem
					"F3_SERTXT",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Serie Original",; 			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Serie original TXT/TSF   ",;//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;					  	//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	Case "NFE11R131" $ cUpdate
		If (SF4->(FieldPos('F4_MSGLT')) == 0)
			cOrdem:=RetornaOrdem("SF4",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F4_MSGLT')
	    EndIf
		Aadd(aSX3,{	"SF4",;						//Arquivo
					cOrdem,;					//Ordem
					"F4_MSGLT",;				//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Imp Msg Lote",; 			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Impressão Msg. do Lote ",; //Descricao
					"Impressão Msg. do Lote",; 	//Descricao SPA
					"Impressão Msg. do Lote",;	//Descricao ENG
					"@!",;						//Picture
					'Pertence(" 12")',;			//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Sim;2=Nao",;				//CBOX
					"1=Sim;2=Nao",;				//CBOX SPA
					"1=Sim;2=Nao",;				//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


	Case "NFE11R134" $ cUpdate
		If (SA1->(FieldPos('A1_TPNFSE')) == 0)
			cOrdem:=RetornaOrdem("SA1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('A1_TPNFSE')
	    EndIf
		Aadd(aSX3,{	"SA1",;						//Arquivo
					cOrdem,;					//Ordem
					"A1_TPNFSE",;				//Campo
					"C",;						//Tipo
					002,;						//Tamanho
					0,;					   		//Decimal
					"T.P NFSE    ",;	 		//Titulo
					"T.P E-FACTS ",;			//Titulo SPA
					"NFSE T.P	 ",;			//Titulo ENG
					"Tipo de Pessoa NFSE     ",;//Descricao
					"Tipo de Persona E-FACTS ",;//Descricao SPA
					"NFSE Person Type		 ",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"U",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"0=Outro;1=SUS;2=Executivo;3=Bancos;4=Comercio/Industria;5=Legislativo/Judiciario",;//CBOX
					"0=Otro;1=SUS;2=Ejecutivo;3=Bancos;4=Comercio/Industria;5=Legislativo/Judiciario",;//CBOX SPA
					"0=Other;1=SUS;2=Executive;3=Banks;4=Commerce/Industry;5=Legislative/Judiciary",;//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					""})						//PYME

		aPHelpPor := {"Tipo de Pessoa da NFSE:				",;
					  "0=Outro;","1=SUS;","2=Executivo;","3=Bancos;","4=Comercio/Industria;","5=Legislativo/Judiciario.",}

		aPHelpEng := {"NFSE Person Type:					",;
					  "0=Other;","1=SUS;","2=Executive;","3=Banks;","4=Commerce/Industry;","5=Legislative/Judiciary.",}

		aPHelpSpa := {"Tipo de persona de la E-FACTS:		",;
					  "0=Otro;","1=SUS;","2=Ejecutivo;","3=Bancos;","4=Comercio/Industria;","5=Legislativo/Judiciario.",}

		PutHelp("PA1_TPNFSE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	Case "NFE11R137" $ cUpdate
		If (SA1->(FieldPos('BZ_TRIBMUN')) == 0)
			cOrdem:=RetornaOrdem("SBZ",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('BZ_TRIBMUN')
	    EndIf

		Aadd(aSX3,{	"SBZ",;						//Arquivo
					cOrdem,;					//Ordem
					"BZ_TRIBMUN",;				//Campo
					"C",;						//Tipo
					020,;						//Tamanho
					0,;					   		//Decimal
					"C. Trib. Mun",;	 		//Titulo
					"C. Trib. Mun",;			//Titulo SPA
					"CityTaxCode" ,;			//Titulo ENG
					"Cod. Trib. Municipal    ",;//Descricao
					"Código de Trib. Municipal",;//Descricao SPA
					"City Tax Code           ",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"U",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					""})						//PYME

		aPHelpPor := {"Informe o Codigo de Tributação         ",;
					"Municipal relacionado a este serviço.  ",;
					"Este campo será utilizado para geração ",;
					"da NFS-e Nota Fiscal de Serviço        ",;
					"Eletrônica.                            "}

		aPHelpEng :={"Enter code of Municipal Taxation used  ",;
					"to generate NFSe - Electronic Services  ",;
					"Invoice.                                "}

		aPHelpSpa := {"Informe el Codigo de Tributacion       ",;
					"Municipal relacionado utilizado para   ",;
					"generacion de la NFSe - Factura        ",;
					"Electronica de Servicios.              "}

		PutHelp("PBZ_TRIBMUN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		If (SA1->(FieldPos('BZ_CNAE')) == 0)
			cOrdem:=RetornaOrdem("SBZ",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('BZ_CNAE')
	    EndIf
		Aadd(aSX3,{	"SBZ",;						//Arquivo
					cOrdem,;					//Ordem
					"BZ_CNAE",;					//Campo
					"C",;						//Tipo
					009,;						//Tamanho
					0,;					   		//Decimal
					"CNAE        ",;	 		//Titulo
					"CNAE        ",;			//Titulo SPA
					"CNAE        ",;			//Titulo ENG
					"Cod. Atividade Produto  ",;//Descricao
					"Cod. Actividad Producto ",;//Descricao SPA
					"Code of Product Activity",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"U",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					""})						//PYME

		aPHelpPor :={"Informe o Codigo da Atividade Economica ",;
					"(CNAE) relacionado a este serviço. Este",;
					" campo será utilizado para geração de  ",;
					"diversos meios magnéticos de ISS, onde ",;
					"é necessária a informação de diferentes",;
					" CNAE's para diferentes serviços.      "}

		aPHelpEng :={"Enter the code of the National Economic",;
					" Activity (CNAE) related to this       ",;
					"service. This field is used to generate",;
					" several ISS magnetical means, where it",;
					" is required to enter the CNAE's code  ",;
					"for different services.                "}

		aPHelpSpa :={"Informe el Codigo de la Actividad      ",;
					"Economica (CNAE) relacionada a este     ",;
					"servicio. Este campo se utilizara para  ",;
					"generacion de diversos medios magneticos",;
					" de ISS, donde es necesaria la          ",;
					"informacion de diferentes CNAE's para   ",;
					"diversos servicios.                     "}

		PutHelp("PBZ_CNAE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R138" $ cUpdate

		//E2_FIMP - Flag de transmissão do titulo
		If ( SE2->(FieldPos('E2_FIMP') ) == 0 )
			cOrdem:=RetornaOrdem("SE2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('E2_FIMP')
	    EndIf
		Aadd(aSX3,{	"SE2",;						//Arquivo
					cOrdem,;					//Ordem
					"E2_FIMP",;					//Campo
					"C",;						//Tipo
					1,;							//Tamanho
					0,;					   		//Decimal
					"Flag Imp NFe",;	 		//Titulo
					"Flag Imp NFe",;			//Titulo SPA
					"e-InvPrintFL",;			//Titulo ENG
					"Flag de Impressão NFe   ",;//Descricao
					"Flag impression e-Fact  ",;//Descricao SPA
					"e-Invoice print flag    ",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					""})						//PYME


		aPHelpPor := {"Flag de impressão da nota fiscal        ",;
		              "eletrônica.                             "}

		aPHelpEng := {"Flag of electronic invoice printing.    "}

		aPHelpSpa := {"Flag de impresion de la factura         ",;
					  "electronica.                            "}

		PutHelp("PE2_FIMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		//E2_NFELETR - Numero da Nota Fiscal Eletrônica
		If (SE2->(FieldPos('E2_NFELETR')) == 0)
			cOrdem:=RetornaOrdem("SE2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('E2_NFELETR')
	    EndIf
		Aadd(aSX3,{	"SE2",;						//Arquivo
					cOrdem,;					//Ordem
					"E2_NFELETR",;				//Campo
					"C",;						//Tipo
					15,;						//Tamanho
					0,;					   		//Decimal
					"NF Eletr.",;		 		//Titulo
					"eFact",;					//Titulo SPA
					"Elect.Inv.",;				//Titulo ENG
					"Nota Fiscal Eletrônica  ",;//Descricao
					"Factura Electronica     ",;//Descricao SPA
					"Electron.Invoice        ",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Informar o número da Nota Fiscal        ",;
					  "Eletrônica emitida pela Prefeitura,     ",;
					  "referente a esse RPS (Recibo Provisório ",;
					  "de Serviços).                           "}

		aPHelpEng := {"Informar el numero de la Factura        ",;
					  "Electronica emitida por la Alcaldia,    ",;
					  "referente a este RPS (Recibo Provisional",;
					  " de Servicios).                         "}

		aPHelpSpa := {"Enter Electronic Invoice number issued  ",;
					  "by City Government, regarding this RPS  ",;
					  "(Service Temporary Receipt).            "}


		PutHelp("PE2_NFELETR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		//Somente Cria o campo na tabela FIM, se houver a tabela - Criada pelo U_UPDFIN.
		if SE2->( FieldPos("E2_CODISS") )> 0 .And. FIM->( FieldPos("FIM_CODISS") ) > 0
		 	//FIM_CDTRIB - Codigo de tributação do municipio.
			If (FIM->(FieldPos('FIM_CDTRIB')) == 0)
				cOrdem:=RetornaOrdem("FIM",@aOrdem)
		    Else
		    	cOrdem:=GetOrdem('FIM_CDTRIB')
		    EndIf
			Aadd(aSX3,{	"FIM",;						//Arquivo
						cOrdem,;					//Ordem
						"FIM_CDTRIB",;				//Campo
						"C",;						//Tipo
						20,;						//Tamanho
						0,;					   		//Decimal
						"C. Trib. Mun",;	 		//Titulo
						"C. Trib. Mun",;			//Titulo SPA
						"City Tax Cd",;			//Titulo ENG
						"Cod. Trib. Municipal     ",;//Descricao
						"Cod. Trib. Municipal     ",;//Descricao SPA
						"City Tax Code            ",;//Descricao ENG
						"@!",;						//Picture
						"",;						//VALID
						aPropCpos[4][2][1],;		//USADO
						"",;						//RELACAO
						"",;	   					//F3
						0,;		   					//NIVEL
						aPropCpos[4][2][2],;		//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"S",;						//PROPRI
						"N",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;						//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S"})						//PYME


			aPHelpPor := {"Informe o Codigo de Tributação Municipal",;
						  " relacionado a este serviço. Este campo ",;
						  "será utilizado para geração da NFS-e    ",;
						  "Nota Fiscal de Serviço Eletrônica.      "}


			aPHelpEng := {"Informe el Codigo de Tributacion        ",;
						  "Municipal relacionado con este servicio.",;
						  "Este campo sera utilizado para la       ",;
						  "generacion de la Fact-e Factura de      ",;
						  "Servicio Electronica.                   "}

			aPHelpSpa := {"Enter the code of the Municipal Taxation",;
	 					  "related to this service. This field is  ",;
	 					  "used for electronic invoice service     ",;
	 					  "generation.                             "}


			PutHelp("PFIM_CDTRIB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		endif

	Case "NFE11R141" $ cUpdate

		//C6_ITEMPC - Item do Pedido de Compra - tag nItemPed (I31)
		If ( SC6->(FieldPos('C6_ITEMPC') ) == 0 )
			cOrdem:=RetornaOrdem("SC6",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('C6_ITEMPC')
		EndIf
		Aadd(aSX3,{	"SC6",;						//Arquivo
					cOrdem,;					//Ordem
					"C6_ITEMPC",;				//Campo
					"C",;						//Tipo
					6,;							//Tamanho
					0,;					   		//Decimal
					"Item.Ped.Com",;	 		//Titulo
					"Item.Ped.Com",;			//Titulo SPA
					"Purch Orde It",;			//Titulo ENG
					"Item.Ped.Comp.",;			//Descricao
					"Item.Ped.Comp.",;			//Descricao SPA
					"Purchase Order Item",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Informe o Item do Pedido de Compra.",;
		              "Este campo será utilizado para NF-e - ",;
					  "Nota Fiscal Eletrônica, para controle do",;
					  "B2B - (tag nItemPed)"}

		aPHelpEng := {"Informe el Item del pedido de compra.",;
		              "Este campo se utiliza para e-Fact - ",;
		              "Factura electronica, para control del",;
		              "B2B - (tag nItemPed)"}

		aPHelpSpa := {"Enter the Purchase Order Item.",;
		 			  "This field is used for Electronic Invoice,",;
		 			  "for B2B control - (tag nItemPed)"}

		PutHelp("PC6_ITEMPC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		//C6_NUMPCOM - Numero do Pedido de Compra - tag xPed (I30)
		If ( SC6->(FieldPos('C6_NUMPCOM') ) == 0 )
			cOrdem:=RetornaOrdem("SC6",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('C6_NUMPCOM')
		EndIf
		Aadd(aSX3,{	"SC6",;						//Arquivo
					cOrdem,;					//Ordem
					"C6_NUMPCOM",;				//Campo
					"C",;						//Tipo
					15,;						//Tamanho
					0,;					   		//Decimal
					"Num.Ped.Comp",;	 		//Titulo
					"Num.Ped.Comp",;			//Titulo SPA
					"Purch Ord no",;			//Titulo ENG
					"Num.Ped.Comp.",;			//Descricao
					"Num.Ped.Comp.",;			//Descricao SPA
					"Purchase Order No.",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Informe o Número do Pedido de Compra.",;
		              "Este campo será utilizado para NF-e - ",;
					  "Nota Fiscal Eletrônica, para controle do",;
					  "B2B - (tag xPed)"}

		aPHelpEng := {"Informe el Numero del pedido de compra.",;
					  "Este campo se utiliza para e-Fact -",;
					  "Factura electronica, para control del",;
					  "B2B - (tag xPed)"}

		aPHelpSpa := {"Enter the Purchase Order Number.",;
		 			  "This field is used for Electronic Invoice,",;
		 			  "for B2B control -(tag xPed)"}

		PutHelp("PC6_NUMPCOM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	// Cria os campos do atendimento televendas que pode gerar um Pedido de Venda
	//UB_ITEMPC - Item do Atend Televendas - tag nItemPed (I31)
		If ( SUB->(FieldPos('UB_ITEMPC') ) == 0 )
			cOrdem:=RetornaOrdem("SUB",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('UB_ITEMPC')
		EndIf
		Aadd(aSX3,{	"SUB",;						//Arquivo
					cOrdem,;					//Ordem
					"UB_ITEMPC",;				//Campo
					"C",;						//Tipo
					6,;							//Tamanho
					0,;					   		//Decimal
					"Item.Ped.Com",;	 		//Titulo
					"Item.Ped.Com",;			//Titulo SPA
					"Purch Orde It",;			//Titulo ENG
					"Item.Ped.Comp.",;			//Descricao
					"Item.Ped.Comp.",;			//Descricao SPA
					"Purchase Order Item",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Informe o Item do Pedido de Compra.",;
		              "Este campo será utilizado para NF-e - ",;
					  "Nota Fiscal Eletrônica, para controle do",;
					  "B2B - (tag nItemPed)"}

		aPHelpEng := {"Informe el Item del pedido de compra.",;
		              "Este campo se utiliza para e-Fact - ",;
		              "Factura electronica, para control del",;
		              "B2B - (tag nItemPed)"}

		aPHelpSpa := {"Enter the Purchase Order Item.",;
		 			  "This field is used for Electronic Invoice,",;
		 			  "for B2B control - (tag nItemPed)"}

		PutHelp("PUB_ITEMPC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	//UB_NUMPCOM - Numero do Pedido de Compra - tag xPed (I30)
		If ( SUB->(FieldPos('UB_NUMPCOM') ) == 0 )
			cOrdem:=RetornaOrdem("SUB",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('UB_NUMPCOM')
		EndIf
		Aadd(aSX3,{	"SUB",;						//Arquivo
					cOrdem,;					//Ordem
					"UB_NUMPCOM",;				//Campo
					"C",;						//Tipo
					15,;						//Tamanho
					0,;					   		//Decimal
					"Num.Ped.Comp",;	 		//Titulo
					"Num.Ped.Comp",;			//Titulo SPA
					"Purch Ord no",;			//Titulo ENG
					"Num.Ped.Comp.",;			//Descricao
					"Num.Ped.Comp.",;			//Descricao SPA
					"Purchase Order No.",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Informe o Número do Pedido de Compra.",;
		              "Este campo será utilizado para NF-e - ",;
					  "Nota Fiscal Eletrônica, para controle do",;
					  "B2B - (tag xPed)"}

		aPHelpEng := {"Informe el Numero del pedido de compra.",;
					  "Este campo se utiliza para e-Fact -",;
					  "Factura electronica, para control del",;
					  "B2B - (tag xPed)"}

		aPHelpSpa := {"Enter the Purchase Order Number.",;
		 			  "This field is used for Electronic Invoice,",;
		 			  "for B2B control -(tag xPed)"}

		PutHelp("PUB_NUMPCOM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R143" $ cUpdate
		If (SA1->(FieldPos('A1_IENCONT')) == 0)
			cOrdem:=RetornaOrdem("SA1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('A1_IENCONT')
	    EndIf
		Aadd(aSX3,{	"SA1",;						//Arquivo
					cOrdem,;					//Ordem
					"A1_IENCONT",;				//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Destaca IE",; 	    		//Titulo
					"Destaca IE",;				//Titulo SPA
					"Highlight SR",;    		//Titulo ENG
					"Destaca IE não Contr.",;   //Descricao
					"Destaca IE no Contr.",; 	//Descricao SPA
					"Highlight SR non taxpayer",;//Descricao ENG
					"@!",;						//Picture
					'Pertence(" 12")',;			//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Sim;2=Não",;				//CBOX
					"1=Si;2=No",;	     		//CBOX SPA
					"1=Yes;2=No",;	   			//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Define se a IE do destinatário não contribuinte",;
		              "do ICMS será destacada no XML. Informe",;
		               "1=Sim / 2=Não."}


		aPHelpEng := {"Defines if SR of non payer of ICMS will be ",;
		              "highlighted in the XML. Enter 1=Yes / 2=No."}


		aPHelpSpa := {"Define si la IE del destinatario no contribuyente",;
		              "del ICMS se destacara en el XML. Informe ",;
		              "1=Si / 2=No.   "}


		PutHelp("PA1_IENCONT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R144" $ cUpdate
		If (SB5->(FieldPos('B5_PROTCON')) == 0)
			cOrdem:=RetornaOrdem("SB5",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('B5_PROTCON')
	    EndIf
		Aadd(aSX3,{	"SB5",;						//Arquivo
					cOrdem,;					//Ordem
					"B5_PROTCON",;				//Campo
					"C",;						//Tipo
					030,;						//Tamanho
					0,;					   		//Decimal
					"Prot/Conv",; 	    		//Titulo
					"Comp/Conv",;				//Titulo SPA
					"Prot/Agr.",;				//Titulo ENG
					"Prot/Convenio ICMS",;      //Descricao
					"Prot/Convenio ICMS",;		//Descricao SPA
					"ICMS Prot./Agreement",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;	        			//CBOX SPA
					"",;	        			//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Informar o número do Protocolo ICMS ou ",;
		              "do Convênio ICMS que o produto se ",;
		              "enquadra conforme RICMS - AM."}

		aPHelpEng := {"Enter the number of ICMS Protocol or ",;
		              "ICMS Agreement that fits the product ",;
		              "according to RICMS - AM."}

		aPHelpSpa := {"Informar el numero del Comprobante ICMS o ",;
		              "del Convenio ICMS en el cual se encuadra ",;
		              "el producto, de acuerdo con el RICMS - AM."}


		PutHelp("PB5_PROTCON",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


	Case "NFE11R153" $ cUpdate
		cOrdem:=RetornaOrdem("C0P",@aOrdem)
		IF (cOrdem == "01")
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_FILIAL')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_FILIAL",;				//Campo
					"C",;						//Tipo
					FWSizeFilial(),;			//Tamanho
					0,;					   		//Decimal
					"Filial",;			       	//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Filial do Sistema",;    	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or. (C0P->(FieldPos('C0P_TIPO')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_TIPO')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_TIPO",;				//Campo
					"C",;						//Tipo
					010,;						//Tamanho
					0,;					   		//Decimal
					"Tipo Arquivo",;  			//Titulo
					"",;						//Titulo SPA
					"",;				    	//Titulo ENG
					"Tipo do Arquivo",;  //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or.(C0P->(FieldPos('C0P_BLOCO')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_BLOCO')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_BLOCO",;				//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Bloco",;		            //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Bloco do RPS",;            //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or.(C0P->(FieldPos('C0P_SEQ')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_SEQ')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_SEQ",;				//Campo
					"C",;						//Tipo
					009,;						//Tamanho
					0,;					   		//Decimal
					"Sequencia",;		            //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Sequencia do RPS",;            //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or.(C0P->(FieldPos('C0P_RPS')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_RPS')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_RPS",;				//Campo
					"N",;						//Tipo
					010,;						//Tamanho
					0,;					   		//Decimal
					"RPS",;		            //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Numero do RPS",;            //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

		IF !lExist .or.(C0P->(FieldPos('C0P_CHAVE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_CHAVE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_CHAVE",;				//Campo
					"C",;						//Tipo
					015,;						//Tamanho
					0,;					   		//Decimal
					"Autorizacao",;    	//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"codigo de autorizacao",;           //Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME


		IF !lExist .or. (C0P->(FieldPos('C0P_ARQ')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_ARQ')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_ARQ",;				//Campo
					"C",;						//Tipo
					030,;						//Tamanho
					0,;					   		//Decimal
					"Arquivo",;		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Nome do arquivo",;		//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME
		IF !lExist .or. (C0P->(FieldPos('C0P_AUT')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('C0P_AUT')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"C0P",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"C0P_AUT",;				//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Status",;		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Status autorização",;		//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"N"})						//PYME

	Case "NFE11R157" $ cUpdate
		cOrdem:=RetornaOrdem("CC0",@aOrdem)
		IF (cOrdem == "01") .Or. (CC0->(FieldPos('CC0_FILIAL')) == 0)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_FILIAL')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CC0_FILIAL",;				//Campo
					"C",;						//Tipo
					FWSizeFilial(),;			//Tamanho
					0,;					   		//Decimal
					"Filial",;			       	//Titulo
					"Sucursal",;				//Titulo SPA
					"Branch",;					//Titulo ENG
					"Filial do Sistema",;    //Descricao
					"Sucursal del sistema",;	//Descricao SPA
					"System Branch",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Filial do Sistema	"}

		aPHelpEng := {"System Branch		"}

		aPHelpSpa := {"Sucursal del sistema		"}


		PutHelp("PCC0_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or.(CC0->(FieldPos('CC0_SERMDF')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_SERMDF')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CC0_SERMDF",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Serie",;		            //Titulo
					"Serie",;					//Titulo SPA
					"Series",;						//Titulo ENG
					"Serie do MDFe",;         //Descricao
					"Serie del MDFe",;		//Descricao SPA
					"MDFe Series",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Série do Manifesto Eletrônico de ",;
					   "Documentos Fiscais"}

		aPHelpEng := {"Series of Electronic Manifest Tax Documents"}

		aPHelpSpa := {"Serie del manifiesto electronico de ",;
					   "documentos fiscales"}


		PutHelp("PCC0_SERMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or.(CC0->(FieldPos('CC0_NUMMDF')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_NUMMDF')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CC0_NUMMDF",;				//Campo
					"C",;						//Tipo
					009,;						//Tamanho
					0,;					   		//Decimal
					"Numero",;		           	//Titulo
					"Numero",;						//Titulo SPA
					"Number",;						//Titulo ENG
					"Numero do MDFe",;        //Descricao
					"Numero del MDFe",;		//Descricao SPA
					"MDFe Number",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Número do Manifesto Eletrônico de ",;
					   "Documentos Fiscais"}

		aPHelpEng := {"Number of Electronic Manifest Tax Documents"}

		aPHelpSpa := {"Numero del manifiesto electronico de ",;
					   "documentos fiscales"}


		PutHelp("PCC0_NUMMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_CHVMDF')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_CHVMDF')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CC0_CHVMDF",;				//Campo
					"C",;						//Tipo
					044,;						//Tamanho
					0,;					   		//Decimal
					"Chave MDFe",;  			//Titulo
					"Clave MDFe",;			//Titulo SPA
					"MDFe Key",;				//Titulo ENG
					"Chave de Acesso do MDFe",;  //Descricao
					"Clave de Acceso del MDFe",;//Descricao SPA
					"MDFe Access Key",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Chave de Acesso do Manifesto Eletrônico",;
					   " de Documentos Fiscais composta por ",;
					   "44 digitos"}

		aPHelpEng := {"Access Key of Electronic Manifest Tax Documents ",;
						"consists of 44 digits"}

		aPHelpSpa := {"Clave de acceso del manifiesto electronico ",;
					   "de documentos fiscales ",;
					   "ompuesta por 44 digitos"}


		PutHelp("PCC0_CHVMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_STATUS')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_STATUS')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CC0_STATUS",;				//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Status",;					//Titulo
					"Estatus",;				//Titulo SPA
					"Status",;					//Titulo ENG
					"Status MDFe",;  			//Descricao
					"Estatus MDFe",;			//Descricao SPA
					"MDFe Status",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Transmitido;2=Não Transmitido;3=Autorizado;4=Não Autorizado;5=Cancelado;6=Encerrado",;//CBOX
					"1=Transmitido;2=No Transmitido;3=Autorizado;4=No Autorizado;5=Anulado;6=Finalizado ",;	//CBOX SPA
					"1=Transmitted;2=Not Transmitted;3=Authorized;4=Not Authorized;5=Canceled;6=Closed",;//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Status da Situação do Manifesto ",;
					   "Eletrônico de Documentos Fiscais: ",;
					   "1=Transmitido;2=Não Transmitido; ",;
					   "3=Autorizado; 4=Não Autorizado; ",;
					   "5=Cancelado; 6=Encerrado"}

		aPHelpEng := {"Status of the situation of the Electronic ",;
						"Manifest Tax Documents: 1=Transmitte; ",;
						"2=Not Transmitted;3=Authorized;4=Not Authorized",;
						"5=Canceled;6=Closed"}

		aPHelpSpa := {"Estatus de la situacion del manifiesto electronico ",;
					   "de documentos fiscales: 1=Transmitido; ",;
					   "2=No Transmitido; 3=Autorizado; 4=No Autorizado; ",;
					   "5=Anulado; 6=Finalizado"}


		PutHelp("PCC0_STATUS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_STATEV')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_STATEV')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CC0_STATEV",;				//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Status Event",;         //Titulo
					"Status Even",;			//Titulo SPA
					"Event Status",;			//Titulo ENG
					"Status do Evento",;     //Descricao
					"Estatus del evento",;	//Descricao SPA
					"Event Status",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Evento não realizado;2=Evento realizado;3=Evento vinculado;4=Evento não vinculado",;//CBOX
					"1=Evento no realizado;2=Evento realizado;3=Evento vinculado;4=Evento no vinculado",;//CBOX SPA
					"1=Event not held;2=Event held;3=Bound Event;4=Event not bound",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Status dos Eventos do Manifesto ",;
						"Eletrônico de Documentos Fiscais ",;
					   "(Cancelamento e Encerramento): ",;
					   "1=Evento não realizado; ",;
					   "2=Evento realizado; 3=Evento vinculado; ",;
					   "4=Evento não vinculado"}

		aPHelpEng := {"Status of the events of Electronic ",;
						"Manifest Tax Documents (Cancellation and ",;
						"Termination) :1=Event not held; ",;
						"2=Event held;3=Bound Event;4=Event not bound"}

		aPHelpSpa := {"Estatus de los eventos del manifiesto electronico ",;
					   "de documentos fiscales (Anulacion y ",;
					   "Finalizacion): 1=Evento no realizado; ",;
					   "2=Evento realizado; 3=Evento vinculado; ",;
					   "4=Evento no vinculado"}


		PutHelp("PCC0_STATEV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_CODRET')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_CODRET')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CC0_CODRET",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Cod.Retorno",;         	//Titulo
					"Cod.Retorno",;			//Titulo SPA
					"Return Code",;			//Titulo ENG
					"Codigo Retorno",;      	//Descricao
					"Codigo Retorno",;		//Descricao SPA
					"Return Code",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Código do retorno da Sefaz para o ",;
					   "Manifesto Eletrônico de Documentos Fiscais"}

		aPHelpEng := {"Return code Sefaz for Electronic Manifest ",;
			 			"Tax Documents"}

		aPHelpSpa := {"Codigo de retorno de la Sefaz para el ",;
					   "Manifiesto electronico de documentos fiscales"}


		PutHelp("PCC0_CODRET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_MSGRET')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_MSGRET')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CC0_MSGRET",;				//Campo
					"C",;						//Tipo
					150,;						//Tamanho
					0,;					   		//Decimal
					"Msg. Retorno",;          //Titulo
					"Msj. Retorno",;			//Titulo SPA
					"Return Msg",;			//Titulo ENG
					"Mensagem de Retorno",;  //Descricao
					"Mensaje de retorno",;	//Descricao SPA
					"Return Message",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Mensagem de retorno da Sefaz para o ",;
					   "Manifesto Eletrônico de Documentos Fiscais"}

		aPHelpEng := {"Return message Sefaz Manifesto for ",;
						"Electronic Tax Documents"}

		aPHelpSpa := {"Mensaje de retorno de la Sefaz para el ",;
					   "Manifiesto electronico de documentos fiscales"}


		PutHelp("PCC0_MSGRET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_PROTOC')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_PROTOC')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CC0_PROTOC",;				//Campo
					"C",;						//Tipo
					15,;						//Tamanho
					0,;					   		//Decimal
					"Protocolo",;             //Titulo
					"Comprobante",;			//Titulo SPA
					"Protocol",;						//Titulo ENG
					"Protocolo de Autorizacao",;  //Descricao
					"Comprobante de autorizaci",;	//Descricao SPA
					"Authorization Protocol",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Protocolo de autorização de uso do ",;
					   "Manifesto Eletrônico de Documentos Fiscais"}

		aPHelpEng := {"Authorizing the use of the Electronic ",;
						"Protocol Manifest Tax Documents"}

		aPHelpSpa := {"Comprobante de autorizacion de uso de ",;
					   "Manifiesto electronico de documentos fiscales"}


		PutHelp("PCC0_PROTOC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_DTEMIS')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_DTEMIS')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"CC0_DTEMIS",;				//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data Emissao",;		        //Titulo
					"Fecha Emisio",;			//Titulo SPA
					"Issue Date",;						//Titulo ENG
					"Data de Emissao MDFe",; //Descricao
					"Fecha de Emision MDFe",;//Descricao SPA
					"MDFe Issue Date",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Data de emissão do Manifesto ",;
					   "Eletrônico de Documentos Fiscais"}

		aPHelpEng := {"Date of issue of Electronic Manifest ",;
						"Tax Documents"}

		aPHelpSpa := {"Fecha de emision del manifiesto ",;
					   "electronico de documentos fiscales"}


		PutHelp("PCC0_DTEMIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_HREMIS')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_HREMIS')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"CC0_HREMIS",;				//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Hora Emissao",;		        //Titulo
					"Hora Emision",;						//Titulo SPA
					"Issue Time",;						//Titulo ENG
					"Hora de Emissao MDFe",; //Descricao
					"Hora de Emision MDFe",;	//Descricao SPA
					"MDFe Issue Time",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Hora de emissão do Manifesto ",;
					   "Eletrônico de Documentos Fiscais"}

		aPHelpEng := {"Time of issue of the Electronic Manifest ",;
			 			"Tax Documents"}

		aPHelpSpa := {"Hora de emision del manifiesto ",;
					   "electronico de documentos fiscales"}


		PutHelp("PCC0_HREMIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_UFINI')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_UFINI')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"CC0_UFINI",;				//Campo
					"C",;						//Tipo
					002,;						//Tamanho
					0,;					   		//Decimal
					"UF Carreg.",;		    //Titulo
					"EPR Carg.",;				//Titulo SPA
					"Load FU",;				//Titulo ENG
					"UF Carregamento",;      //Descricao
					"Est/Prov/Reg Carga",;	//Descricao SPA
					"Load FU",;				//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Sigla da UF do Carregamento"}

		aPHelpEng := {"Acronym FU loading"}

		aPHelpSpa := {"Sigla de Est/Prov/Reg del cargamento"}


		PutHelp("PCC0_UFINI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_UFFIM')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_UFFIM')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;							//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CC0_UFFIM",;					//Campo
					"C",;							//Tipo
					002,;							//Tamanho
					0,;					   			//Decimal
					"UF Descarreg.",;			    //Titulo
					"EPR Descarg",;				//Titulo SPA
					"Unload FU",;					//Titulo ENG
					"UF Descarregamento",;  	 //Descricao
					"Est/Prov/Reg Descarga",;//Descricao SPA
					"Unload FU",;				//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Sigla da UF do Descarregamento"}

		aPHelpEng := {"Acronym FU unloading"}

		aPHelpSpa := {"Sigla de Est/Prov/Reg del descargamiento"}


		PutHelp("PCC0_UFFIM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_XMLMDF')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_XMLMDF')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;					 //Arquivo
					IIf(lExist,cOrdem2,cOrdem),; //Ordem
					"CC0_XMLMDF",;			//Campo
					"M",;						//Tipo
					010,;						//Tamanho
					0,;					   		//Decimal
					"XML MDFe",;		    	//Titulo
					"XML MDFe",;				//Titulo SPA
					"MDFe XML",;						//Titulo ENG
					"XML do MDFe",;   		//Descricao
					"XML del MDFe",;			//Descricao SPA
					"MDFe XML",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Xml do Manifesto Eletrônico de ",;
						"Documentos Fiscais enviado a Sefaz"}

		aPHelpEng := {"XML Manifest Electronic Tax Documents"}

		aPHelpSpa := {"XML del manifiesto electronico de ",;
						"documentos fiscales enviado a la Sefaz"}


		PutHelp("PCC0_XMLMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_QTDNFE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_QTDNFE')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;					 //Arquivo
					IIf(lExist,cOrdem2,cOrdem),; //Ordem
					"CC0_QTDNFE",;			//Campo
					"N",;						//Tipo
					004,;						//Tamanho
					0,;					   		//Decimal
					"Quant. NFe",;			//Titulo
					"Cant Fact El",;			//Titulo SPA
					"NFe Qty",;				//Titulo ENG
					"Quantidade de NFe",;   	//Descricao
					"Cantidad de Factura Elect",;//Descricao SPA
					"NFe Quantity",;				//Descricao ENG
					"@E 9,999",;					//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Quantidade de Nota Fiscal Eletrônica ",;
						"vinculada ao Manifesto Eletrônico de ",;
						"Documentos Fiscais"}

		aPHelpEng := {"Amount of NFE bound of ",;
						"Manifest Electronic Tax Documents"}

		aPHelpSpa := {"Cantidad de factura electronica vinculada al ",;
						"manifiesto electronico de documentos fiscales"}


		PutHelp("PCC0_QTDNFE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_VTOTAL')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_VTOTAL')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;					 //Arquivo
					IIf(lExist,cOrdem2,cOrdem),; //Ordem
					"CC0_VTOTAL",;				//Campo
					"N",;						//Tipo
					014,;						//Tamanho
					2,;					   		//Decimal
					"Valor Total",;			//Titulo
					"Valor total",;			//Titulo SPA
					"Total value",;			//Titulo ENG
					"Valor Total da carga",;	//Descricao
					"Valor total de la carga",;//Descricao SPA
					"Load Total Value",;		//Descricao ENG
					"@E 999,999,999.99",;	//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Valor total da carga / mercadorias ",;
						"transportadas"}

		aPHelpEng := {"Total value of the cargo and goods ",;
						"transported"}

		aPHelpSpa := {"Valor total de la carga / mercaderias ",;
						"transportadas"}


		PutHelp("PCC0_VTOTAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_PESOB')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_PESOB')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;					 //Arquivo
					IIf(lExist,cOrdem2,cOrdem),; //Ordem
					"CC0_PESOB",;				//Campo
					"N",;						//Tipo
					014,;						//Tamanho
					2,;					   		//Decimal
					"Peso Bruto",;			//Titulo
					"Peso bruto",;			//Titulo SPA
					"Gross Weight",;			//Titulo ENG
					"Peso Bruto Total",;		//Descricao
					"Peso bruto total",;		//Descricao SPA
					"Total Gross Weight",;	//Descricao ENG
					"@E 999,999,999.99",;	//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Peso Bruto total da carga / mercadorias ",;
						"transportadas"}

		aPHelpEng := {"Total gross weight of cargo and goods ",;
						"transported"}

		aPHelpSpa := {"Peso bruto total de la carga / mercaderias ",;
						"transportadas"}


		PutHelp("PCC0_PESOB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CC0->(FieldPos('CC0_VEICUL')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_VEICUL')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CC0_VEICUL",;				//Campo
					"C",;						//Tipo
					TamSx3("DA3_COD")[1],;	//Tamanho
					0,;					   		//Decimal
					"Cod Veic.",;		        //Titulo
					"Cod. Vehic.",;			//Titulo SPA
					"Vehicle Code",;			//Titulo ENG
					"Codigo do Veiculo",; 	//Descricao
					"Codigo del Vehiculo",;	//Descricao SPA
					"Vehicle Code",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Código do veículo"}

		aPHelpEng := {"Vehicle Code"}

		aPHelpSpa := {"Codigo del vehiculo"}


		PutHelp("PCC0_VEICUL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


		IF !lExist .or. (CC0->(FieldPos('CC0_TPEVEN')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_TPEVEN')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CC0_TPEVEN",;				//Campo
					"C",;						//Tipo
					6,;							//Tamanho
					0,;					   		//Decimal
					"Tp Even",;			        //Titulo
					"Tp Even",;					//Titulo SPA
					"Tp Even",;	 				//Titulo ENG
					"Tipo de Evento",;		 	//Descricao
					"Tipo de Evento",;			//Descricao SPA
					"Tipo de Evento",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Tipo de evento de acordo com a Tabela SEFAZ"}
		aPHelpEng := {"Tipo de evento de acordo com a Tabela SEFAZ"}
		aPHelpSpa := {"Tipo de evento de acordo com a Tabela SEFAZ"}
		PutHelp("PCC0_VEICUL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


		IF !lExist .or. (CC0->(FieldPos('CC0_TPNF')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem('CC0_TPNF')
			lExist  := .T.
		EndIf
		Aadd(aSX3,{	"CC0",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CC0_TPNF",;				//Campo
					"C",;						//Tipo
					1,;							//Tamanho
					0,;					   		//Decimal
					"Tipo NF",;			        //Titulo
					"Tipo NF",;					//Titulo SPA
					"Tipo NF",;	 				//Titulo ENG
					"Tipo NF(Entrada/Saida)",; 	//Descricao
					"Tipo NF(Entrada/Saida)",;	//Descricao SPA
					"Tipo NF(Entrada/Saida)",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[3][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[3][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Entrada;2=Saida",;		//CBOX
					"1=Entrada;2=Saida",;		//CBOX SPA
					"1=Entrada;2=Saida",;		//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Tipo de Nota Fiscal utilizada para MDF-e (Entrada/Saida)"}
		aPHelpEng := {"Tipo de Nota Fiscal utilizada para MDF-e (Entrada/Saida)"}
		aPHelpSpa := {"Tipo de Nota Fiscal utilizada para MDF-e (Entrada/Saida)"}
		PutHelp("PCC0_VEICUL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)




		/*If (DA3->(FieldPos('DA3_TPROD')) == 0)
			cOrdem:=RetornaOrdem("DA3",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('DA3_TPROD')
	    EndIf
		Aadd(aSX3,{	"DA3",;						//Arquivo
					cOrdem,; //Ordem
					"DA3_TPROD",;				//Campo
					"C",;						//Tipo
					2,;							//Tamanho
					0,;					   		//Decimal
					"Tipo Rod",;				//Titulo
					"Tipo Rod",;				//Titulo SPA
					"Rotated Type",;			//Titulo ENG
					"Tipo Rodado",;			//Descricao
					"Tipo Rotada",;			//Descricao SPA
					"Rotated Type",;			//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"01=Truck;02=Toco;03=Cavalo Mecânico;04=VAN;05=Utilitário;06=Outros",;//CBOX
					"01=Camion;02=Munon;03=Caballo Mecânico;04=VAN;05=Utilitario;06=Otros",;//CBOX SPA
					"01=Truck;02=Stump;03=Tractive;04=VAN;05=Utilitarian;06=Other",;//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Tipo Rodado: 01=Truck;02=Toco;",;
						"03=Cavalo Mecânico;04=VAN;",;
						"05=Utilitario;06=Outros"}

		aPHelpEng := {"Rotated Type: 01=Truck;02=Stump;",;
						"03=Tractive;04=VAN;",;
						"05=Utilitarian;06=Other"}

		aPHelpSpa := {"Tipo Rotada: 01=Camion;02=Munon",;
						"03=Caballo Mecânico;04=VAN;",;
						"05=Utilitario;06=Otros"}


		PutHelp("PDA3_TPROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		If (DA3->(FieldPos('DA3_TPCAR')) == 0)
			cOrdem:=RetornaOrdem("DA3",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('DA3_TPCAR')
	    EndIf
		Aadd(aSX3,{	"DA3",;						//Arquivo
					cOrdem,; //Ordem
					"DA3_TPCAR",;				//Campo
					"C",;						//Tipo
					2,;							//Tamanho
					0,;					   		//Decimal
					"Carroceria",;			//Titulo
					"Cuerpo",;					//Titulo SPA
					"Body",;					//Titulo ENG
					"Tipo Carroceria",;		//Descricao
					"Tipo de Cuerpo",;		//Descricao SPA
					"Type Body",;				//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"00=Não aplicável;01=Aberta;02=Fechada/Baú;03=Granelera;04=Porta Container;05=Sider",;						//CBOX
					"00=No aplicable;01=Apertura;02=Cerrado/tronco;03=Granelera;04=Container;05=Sider",;						//CBOX SPA
					"00=Not applicable;01=Opening;02=Closed/trunk;03=Granelera;04=Container;05=Sider",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Tipo Carroceria: 00=Não aplicável;",;
						"01=Aberta;02=Fechada/Baú;03=Granelera;",;
						"04=Porta Container;05=Sider"}

		aPHelpEng := {"Type Body: 00=Not applicable;",;
						"01=Opening;02=Closed/trunk;03=Granelera;",;
						"04=Container;05=Sider"}

		aPHelpSpa := {"Tipo de Cuerpo: 00=No aplicable;01=Apertura",;
						"02=Cerrado/tronco;03=Granelera;",;
						"04=Container;05=Sider"}


		PutHelp("PDA3_TPCAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		*/
		If (SF2->(FieldPos('F2_SERMDF')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_SERMDF')
	    EndIf

		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,;//Ordem
					"F2_SERMDF",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Serie MDFe",;	       	//Titulo
					"Serie MDFe",;			//Titulo SPA
					"MDFe Series",;			//Titulo ENG
					"Serie do MDFe vinculado",;  	//Descricao
					"Serie del MDFe ligado",;//Descricao SPA
					"MDFe Series",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Série do Manifesto Eletrônico de ",;
					   "Documentos Fiscais vinculado a NFe"}

		aPHelpEng := {"SeriesManifesto Electronic Tax ",;
						"Documents bound the NFe"}

		aPHelpSpa := {"Serie del manifiesto electronico de ",;
					   "documentos fiscales ligado a NFe"}


		PutHelp("PF2_SERMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		If (SF2->(FieldPos('F2_NUMMDF')) == 0)
			cOrdem:=RetornaOrdem("SF2",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F2_NUMMDF')
	    EndIf
		Aadd(aSX3,{	"SF2",;						//Arquivo
					cOrdem,; //Ordem
					"F2_NUMMDF",;				//Campo
					"C",;						//Tipo
					009,;						//Tamanho
					0,;					   		//Decimal
					"Numero MDFe",;			//Titulo
					"Numero MDFe",;			//Titulo SPA
					"MDFe Number",;			//Titulo ENG
					"Numero do MDFe vinculado",;//Descricao
					"Numero del MDFe ligado",;//Descricao SPA
					"MDFe Number",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Número do Manifesto Eletrônico de ",;
					   "Documentos Fiscais vinculado a NFe"}

		aPHelpEng := {"Number Manifesto Electronic Tax ",;
						"Documents bound the NFe"}

		aPHelpSpa := {"Numero del manifiesto electronico de ",;
					   "documentos fiscales ligado a NFe"}


		PutHelp("PF2_NUMMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R158" $ cUpdate

		If ( SC5->(FieldPos('C5_NTEMPEN') ) == 0 )
			cOrdem:=RetornaOrdem("SC5",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('C5_NTEMPEN')
		EndIf
		Aadd(aSX3,{	"SC5",;						//Arquivo
					cOrdem,;					//Ordem
					"C5_NTEMPEN",;			//Campo
					"C",;						//Tipo
					22,;						//Tamanho
					0,;					   		//Decimal
					"Nt Empenho",; 		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Ident. Nota Empenho",;	//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Informar a identificação da Nota de ",;
		              "Empenho, quando se tratar de compras ",;
					  "Públicas. Este campo será utilizado",;
					  "para NFe (tag xNEmp)"}

		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("PC5_NTEMPEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R159" $ cUpdate

		If ( SC5->(FieldPos('C5_TIPOBRA') ) == 0 )
			cOrdem:=RetornaOrdem("SC5",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('C5_TIPOBRA')
		EndIf
		Aadd(aSX3,{	"SC5",;						//Arquivo
					cOrdem,;					//Ordem
					"C5_TIPOBRA",;				//Campo
					"C",;						//Tipo
					1,;							//Tamanho
					0,;					   		//Decimal
					"Tipo Obra",;		 		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Tipo da Obra",;			//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"1=Minha Casa Minha Vida;2=Regime Presumido;3=Regime Ordinário",;//CBOX
					"1=Minha Casa Minha Vida;2=Regime Presumido;3=Regime Ordinário",;//CBOX SPA
					"1=Minha Casa Minha Vida;2=Regime Presumido;3=Regime Ordinário",;//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Informar o Tipo de Obra",;
		              "para construcao civil. ",;
					  "Este campo será utilizado",;
					  "para NFSe (tag tipo_obra)"}

		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("PC5_TIPOBRA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	Case "NFE11R160" $ cUpdate

		If ( SC5->(FieldPos('C5_INDPRES') ) == 0 )
			cOrdem:=RetornaOrdem("SC5",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('C5_INDPRES')
		EndIf
		Aadd(aSX3,{	"SC5",;						//Arquivo
					cOrdem,;					//Ordem
					"C5_INDPRES",;				//Campo
					"C",;						//Tipo
					1,;							//Tamanho
					0,;					   		//Decimal
					"Presenca Com",;			//Titulo
					"Presenca Com",;			//Titulo SPA
					"Presenca Com",;			//Titulo ENG
					"Presenca Comprador",;	//Descricao
					"Presenca Comprador",;	//Descricao SPA
					"Presenca Comprador",;	//Descricao ENG
					"@!",;						//Picture
					'Pertence(" 0/1/2/3/9")',;//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"0=Não se Aplica;1=Op. presencial;2=Op. não presencial,Internet;3=Op. não presencial,Teleatendimento;9=Op. não presencial,outros",;//CBOX
					"0=Não se Aplica;1=Op. presencial;2=Op. não presencial,Internet;3=Op. não presencial,Teleatendimento;9=Op. não presencial,outros",;//CBOX SPA
					"0=Não se Aplica;1=Op. presencial;2=Op. não presencial,Internet;3=Op. não presencial,Teleatendimento;9=Op. não presencial,outros",;//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Indicador de presença do ",;
		              "comprador no estabelecimento ",;
					  "comercial no momento da operação. ",;
					  "Este campo será utilizado ",;
					  "para NFe a partir da versão 3.10",;
					  "(tag indPres)"}


		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("PC5_INDPRES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R163" $ cUpdate
		If (SF4->(FieldPos('F4_NATOPNF')) == 0)
			cOrdem:=RetornaOrdem("SF4",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F4_NATOPNF')
	    EndIf
		Aadd(aSX3,{	"SF4",;						//Arquivo
					cOrdem,;					//Ordem
					"F4_NATOPNF",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Nat.Op. NFSe",;			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Natureza Operacao NFS-e",;	//Descricao
					"Natureza Operacao NFS-e",;	//Descricao SPA
					"Natureza Operacao NFS-e",;	//Descricao ENG
					"@!",;						//Picture
					'Vazio() .Or. ExistCpo("SX5","ZK"+M->F4_NATOPNF)',;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"ZK",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Informar codigo da Natureza da ",;
		              "Operação conforme prefeitura ",;
					  "para envio de NFS-e."}
		aPHelpEng := {}
		aPHelpSpa := {}
		PutHelp("PF4_NATOPNF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	Case "NFE11R165" $ cUpdate

		If ( SF1->(FieldPos('F1_VEICUL1') ) == 0 )
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('F1_VEICUL1')
		EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_VEICUL1",;				//Campo
					"C",;						//Tipo
					8,;							//Tamanho
					0,;					   		//Decimal
					"Veiculo 1",;		 		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Codigo do Veiculo 1",;		//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"DA3",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;				  		//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Codigo do Veiculo 1",;
		              "para MDF-e. "}

		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("PF1_VEICUL1",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		If ( SF1->(FieldPos('F1_VEICUL2') ) == 0 )
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('F1_VEICUL2')
		EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_VEICUL2",;				//Campo
					"C",;						//Tipo
					8,;							//Tamanho
					0,;					   		//Decimal
					"Veiculo 2",;		 		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Codigo do Veiculo 2",;		//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"DA3",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;				  		//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Codigo do Veiculo 2",;
		              "para MDF-e. "}

		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("PF1_VEICUL2",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		If ( SF1->(FieldPos('F1_VEICUL3') ) == 0 )
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('F1_VEICUL3')
		EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_VEICUL3",;				//Campo
					"C",;						//Tipo
					8,;							//Tamanho
					0,;					   		//Decimal
					"Veiculo 3",;		 		//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Codigo do Veiculo 3",;		//Descricao
					"",;						//Descricao SPA
					"",;						//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"DA3",;	   					//F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;				  		//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


		aPHelpPor := {"Codigo do Veiculo 3",;
		              "para MDF-e. "}

		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("PF1_VEICUL3",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


		If ( SF1->(FieldPos('F1_SERMDF') ) == 0 )
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('F1_SERMDF')
		EndIf
		Aadd(aSX3,{	"SF1",;						//Arquivo
					cOrdem,;					//Ordem
					"F1_SERMDF",;				//Campo
					"C",;						//Tipo
					3,;							//Tamanho
					0,;					   		//Decimal
					"Serie MDFe",;	       		//Titulo
					"Serie MDFe",;		   		//Titulo SPA
					"MDFe Series",;				//Titulo ENG
					"Serie do MDFe vinculado",;	//Descricao
					"Serie del MDFe ligado",;	//Descricao SPA
					"MDFe Series",;				//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME

		aPHelpPor := {"Série do Manifesto Eletrônico de ",;
					   "Documentos Fiscais vinculado a NFe"}

		aPHelpEng := {"SeriesManifesto Electronic Tax ",;
						"Documents bound the NFe"}

		aPHelpSpa := {"Serie del manifiesto electronico de ",;
					   "documentos fiscales ligado a NFe"}


		PutHelp("PF1_SERMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		If (SF1->(FieldPos('F1_NUMMDF')) == 0)
			cOrdem:=RetornaOrdem("SF1",@aOrdem)
	    Else
	    	cOrdem:=GetOrdem('F1_NUMMDF')
	   EndIf
		Aadd(aSX3,{	"SF1",;							//Arquivo
					cOrdem,; 						//Ordem
					"F1_NUMMDF",;					//Campo
					"C",;							//Tipo
					9,;								//Tamanho
					0,;					   			//Decimal
					"Numero MDFe",;					//Titulo
					"Numero MDFe",;					//Titulo SPA
					"MDFe Number",;					//Titulo ENG
					"Numero do MDFe vinculado",;	//Descricao
					"Numero del MDFe ligado",;		//Descricao SPA
					"MDFe Number",;					//Descricao ENG
					"@!",;							//Picture
					"",;							//VALID
					aPropCpos[4][2][1],;			//USADO
					"",;				 			//RELACAO
					"",;	   						//F3
					1,;		   						//NIVEL
					aPropCpos[4][2][2],;			//RESERV
					"",;							//CHECK
					"",;							//TRIGGER
					"S",;							//PROPRI
					"S",;							//BROWSE
					"A",;							//VISUAL
					"R",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"",;							//CBOX
					"",;							//CBOX SPA
					"",;							//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"",;							//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME

		aPHelpPor := {"Número do Manifesto Eletrônico de ",;
					   "Documentos Fiscais vinculado a NFe"}

		aPHelpEng := {"Number Manifesto Electronic Tax ",;
						"Documents bound the NFe"}

		aPHelpSpa := {"Numero del manifiesto electronico de ",;
					   "documentos fiscales ligado a NFe"}


		PutHelp("PF1_NUMMDF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

       IF AliasIndic("CC0")
			IF !lExist .or. (CC0->(FieldPos('CC0_TPNF')) == 0)
				cOrdem := Soma1(cOrdem)
				lExist  := .F.
			Else
				cOrdem2 := GetOrdem('CC0_TPNF')
				lExist  := .T.
			EndIf
			Aadd(aSX3,{	"CC0",;						//Arquivo
						IIf(lExist,cOrdem2,cOrdem),;	//Ordem
						"CC0_TPNF",;				//Campo
						"C",;						//Tipo
						1,;							//Tamanho
						0,;					   		//Decimal
						"Tipo NF",;			        //Titulo
						"Tipo NF",;					//Titulo SPA
						"Tipo NF",;	 				//Titulo ENG
						"Tipo NF(Entrada/Saida)",; 	//Descricao
						"Tipo NF(Entrada/Saida)",;	//Descricao SPA
						"Tipo NF(Entrada/Saida)",;	//Descricao ENG
						"@!",;						//Picture
						"",;						//VALID
						aPropCpos[3][2][1],;		//USADO
						"",;						//RELACAO
						"",;	   					//F3
						1,;		   					//NIVEL
						aPropCpos[3][2][2],;		//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"S",;						//PROPRI
						"N",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"1=Entrada;2=Saida",;		//CBOX
						"1=Entrada;2=Saida",;		//CBOX SPA
						"1=Entrada;2=Saida",;		//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S"})						//PYME

			aPHelpPor := {"Tipo de Nota Fiscal utilizada para MDF-e (Entrada/Saida)"}
			aPHelpEng := {"Tipo de Nota Fiscal utilizada para MDF-e (Entrada/Saida)"}
			PHelpSpa := {"Tipo de Nota Fiscal utilizada para MDF-e (Entrada/Saida)"}
			PutHelp("PCC0_VEICUL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
    	EndIf

	Case "NFE11R170" $ cUpdate

		If ( DY3->(FieldPos('DY3_INFCPL') ) == 0 )
			cOrdem:=RetornaOrdem("DY3",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('DY3_INFCPL')
		EndIf
		Aadd(aSX3,{"DY3",;						//Arquivo
					cOrdem,;					//Ordem
					"DY3_INFCPL",;				//Campo
					"C",;						//Tipo
					1,;							//Tamanho
					0,;					   		//Decimal
					"Inf. Comp.",;		 	//Titulo
					"Inf. Comp.",;						//Titulo SPA
					"Inf. Comp.",;						//Titulo ENG
					"Informacao Comp. NFE",;	//Descricao
					"Informacao Comp. NFE",;						//Descricao SPA
					"Informacao Comp. NFE",;						//Descricao ENG
					"",;						//Picture
					"Pertence('SN')",;	   //VALID
					"€ €€€€€€€€€€€€€",;		//USADO
					"",;						//RELACAO
					"",;	   				   //F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"U",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"Pertence('SN')",;						//VLDUSER
					"S=Sim;N=Nao",;		    //CBOX
					"S=Sim;N=Nao",;			//CBOX SPA
					"S=Sim;N=Nao",;			//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


	   aPHelpPor := {"Verifica se utiliza a descrição como",;
		              "informações complementares da NFE.",;
		              "TAG  <infCpl>."}


		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("PDY3_INFCPL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	Case "NFE11R174" $ cUpdate

		If ( DY3->(FieldPos('C5_CLIINT') ) == 0 )
			cOrdem:=RetornaOrdem("SC5",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('C5_CLIINT')
		EndIf
		Aadd(aSX3,{"SC5",;					//Arquivo
					cOrdem,;					//Ordem
					"C5_CLIINT",;				//Campo
					"C",;						//Tipo
					40,;						//Tamanho
					0,;					   		//Decimal
					"Razao Int.",;		 	//Titulo
					"Razao Int.",;			//Titulo SPA
					"Razao Int.",;			//Titulo ENG
					"Razao Intermediario",;	//Descricao
					"Razao Intermediario",;	//Descricao SPA
					"Razao Intermediario",;	//Descricao ENG
					"@!",;						//Picture
					"",;	   					//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   				   //F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"U",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;		    			//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


	   aPHelpPor := {"Razao Social do Intermediário de Serviço"}

		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("C5_CLIINT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


		If ( DY3->(FieldPos('C5_CGCINT') ) == 0 )
			cOrdem:=RetornaOrdem("SC5",@aOrdem)
		Else
	    	cOrdem:=GetOrdem('C5_CGCINT')
		EndIf
		Aadd(aSX3,{"SC5",;					//Arquivo
					cOrdem,;					//Ordem
					"C5_CGCINT",;				//Campo
					"C",;						//Tipo
					14,;						//Tamanho
					0,;					   		//Decimal
					"CNPJ/CPF",;		 		//Titulo
					"CNPJ/CPF",;				//Titulo SPA
					"CNPJ/CPF",;				//Titulo ENG
					"CNPJ/CPF",;				//Descricao
					"CNPJ/CPF",;				//Descricao SPA
					"CNPJ/CPF",;				//Descricao ENG
					"",;						//Picture
					"",;	   					//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   				   //F3
					0,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"U",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;		    			//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME


	   aPHelpPor := {"Digite o CNPJ(Cadastro Nacional da Pessoa Jurídica) ",;
		              "ou CPF (Cadastro de Pessoa Física) do Intermediário ",;
		              "de Serviço"}


		aPHelpEng := {}

		aPHelpSpa := {}

		PutHelp("C5_CGCINT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		If ( DY3->(FieldPos('C5_IMINT') ) == 0 )
				cOrdem:=RetornaOrdem("SC5",@aOrdem)
			Else
		    	cOrdem:=GetOrdem('C5_IMINT')
			EndIf
			Aadd(aSX3,{"SC5",;					//Arquivo
						cOrdem,;					//Ordem
						"C5_IMINT",;				//Campo
						"C",;						//Tipo
						18,;						//Tamanho
						0,;					   		//Decimal
						"Insc.mun.",;		 		//Titulo
						"Insc.mun.",;				//Titulo SPA
						"Insc.mun.",;				//Titulo ENG
						"Inscricao municipal",;	//Descricao
						"Inscricao municipal",;	//Descricao SPA
						"Inscricao municipal",;	//Descricao ENG
						"@!",;						//Picture
						"",;	   					//VALID
						aPropCpos[4][2][1],;		//USADO
						"",;						//RELACAO
						"",;	   				   //F3
						0,;		   					//NIVEL
						aPropCpos[4][2][2],;		//RESERV
						"",;						//CHECK
						"",;						//TRIGGER
						"U",;						//PROPRI
						"S",;						//BROWSE
						"A",;						//VISUAL
						"R",;						//CONTEXT
						"",;						//OBRIGAT
						"",;						//VLDUSER
						"",;		    			//CBOX
						"",;						//CBOX SPA
						"",;						//CBOX ENG
						"",;						//PICTVAR
						"",;						//WHEN
						"",;						//INIBRW
						"",;						//SXG
						"",;						//FOLDER
						"S"})						//PYME


		   aPHelpPor := {"Número da inscrição municipal do ",;
			              "Intermediário de Serviço "}

			aPHelpEng := {}

			aPHelpSpa := {}

			PutHelp("C5_IMINT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)



	Case "NFE11R184" $ cUpdate
			aTemp	:= getRegSX3( "C00_IEEMI" )
			if !empty( aTemp )
				aTemp[5]	:= 18 // X3_TAMANHO
				aAdd( aSX3, aTemp )
			endif

	Case "NFE11R188" $ cUpdate
		aTemp	:= getRegSX3( "F1_NFELETR" )
		if !empty( aTemp )
			aTemp[5]	:= 15 // X3_TAMANHO
			aTemp[34]	:= "" //SXG
			aAdd( aSX3, aTemp )
		endif
		aTemp	:= getRegSX3( "F2_NFELETR" )
		if !empty( aTemp )
			aTemp[5]	:= 15 // X3_TAMANHO
			aTemp[34]	:= "" //SXG
			aAdd( aSX3, aTemp )
		endif
		aTemp	:= getRegSX3( "F3_NFELETR" )
		if !empty( aTemp )
			aTemp[5]	:= 15 // X3_TAMANHO
			aTemp[34]	:= "" //SXG
			aAdd( aSX3, aTemp )
		endif

EndCase

Return(aSX3)


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSX5
Retorna os dados para atualizacao do SX5 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX5		Array com dados para atualizacao do SX5
@obs
/*/
//----------------------------------------------------------------------
Static Function NFEAtuSX5(cUpdate)
Local aSX5    := {}

//Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case
	Case "NFE11R104" $ cUpdate
		SX5->(dbSetOrder(1))
		If SX5->(!DBSEEK(SPACE(Len(SX5->X5_FILIAL))+'78'))
			aadd(aSX5,{	'78',; //Tabela
							'01',; //Chave
							'000000001',; // Descricao
							'000000001',; // Espanhol
							'000000001'}) // Ingles
		EndIf
	Case "NFE11R163" $ cUpdate
		SX5->(dbSetOrder(1))
		If SX5->(!MsSeek(xFilial('SX5')+'ZK'))
			aadd(aSX5,{	'ZK',; //Tabela
							'1',; //Chave
							'Tributacao no Municipio',; // Descricao
							'Tributacao no Municipio',;
							'Tributacao no Municipio'})
			aadd(aSX5,{	'ZZ',; //Tabela
							'2',; //Chave
							'Tributacao fora do Municipio',; // Descricao
							'Tributacao fora do Municipio',;
							'Tributacao fora do Municipio'})
			aadd(aSX5,{	'ZK',; //Tabela
							'3',; //Chave
							'Isento',; // Descricao
							'Isento',;
							'Isento'})
			aadd(aSX5,{	'ZK',; //Tabela
							'4',; //Chave
							'Imune',; // Descricao
							'Imune',;
							'Imune'})
			aadd(aSX5,{	'ZK',; //Tabela
							'5',; //Chave
							'Exigibilidade suspensa por Decisao Judicial',; // Descricao
							'Exigibilidade suspensa por Decisao Judicial',;
							'Exigibilidade suspensa por Decisao Judicial'})
			aadd(aSX5,{	'ZK',; //Tabela
							'6',; //Chave
							'Exigibilidade suspensa por Procedimento',; // Descricao
							'Exigibilidade suspensa por Procedimento',;
							'Exigibilidade suspensa por Procedimento'})
			aadd(aSX5,{	'ZK',; //Tabela
							'7',; //Chave
							'Exigivel',; // Descricao
							'Exigivel',;
							'Exigivel'})
			aadd(aSX5,{	'ZK',; //Tabela
							'8',; //Chave
							'Nao Incidencia',; // Descricao
							'Nao Incidencia',;
							'Nao Incidencia'})
			aadd(aSX5,{	'ZK',; //Tabela
							'9',; //Chave
							'Exportacao',; // Descricao
							'Exportacao',;
							'Exportacao'})
			aadd(aSX5,{	'ZK',; //Tabela
							'107',; //Chave
							'Sem deducao',; // Descricao
							'Sem deducao',;
							'Sem deducao'})
			aadd(aSX5,{	'ZK',; //Tabela
							'108',; //Chave
							'Com deducao materiais',; // Descricao
							'Com deducao materiais',;
							'Com deducao materiais'})
			aadd(aSX5,{	'ZK',; //Tabela
							'109',; //Chave
							'Devolucao/Simples Remessa',; // Descricao
							'Devolucao/Simples Remessa',;
							'Devolucao/Simples Remessa'})
			aadd(aSX5,{	'ZK',; //Tabela
							'110',; //Chave
							'Intermediacao',; // Descricao
							'Intermediacao',;
							'Intermediacao'})
			aadd(aSX5,{	'ZK',; //Tabela
							'121',; //Chave
							'ISS fixo (Soc. Profissionais)',; // Descricao
							'ISS fixo (Soc. Profissionais)',;
							'ISS fixo (Soc. Profissionais)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'201',; //Chave
							'ISS retido pelo Tomador/Intermediario',; // Descricao
							'ISS retido pelo Tomador/Intermediario',;
							'ISS retido pelo Tomador/Intermediario'})
			aadd(aSX5,{	'ZK',; //Tabela
							'301',; //Chave
							'Operacao Imune,Isenta ou Nao Tributada',; // Descricao
							'Operacao Imune,Isenta ou Nao Tributada',;
							'Operacao Imune,Isenta ou Nao Tributada'})
			aadd(aSX5,{	'ZK',; //Tabela
							'541',; //Chave
							'MEI (Simples Nacional)',; // Descricao
							'MEI (Simples Nacional)',;
							'MEI (Simples Nacional)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'551',; //Chave
							'Escritorio Contabil (Simples Nacional)',; // Descricao
							'Escritorio Contabil (Simples Nacional)',;
							'Escritorio Contabil (Simples Nacional)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'601',; //Chave
							'ISS Retido pelo Tomador/Intermediario (Simples Nac.)',; // Descricao
							'ISS Retido pelo Tomador/Intermediario (Simples Nac.)',;
							'ISS Retido pelo Tomador/Intermediario (Simples Nac.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'701',; //Chave
							'Operacao Imune, Isenta ou Nao Tributada',; // Descricao
							'Operacao Imune, Isenta ou Nao Tributada',;
							'Operacao Imune, Isenta ou Nao Tributada'})
			aadd(aSX5,{	'ZK',; //Tabela
							'51',; //Chave
							'Imp.devido Munic. C/obrig.ret.(serv.prest.Munic.)',; // Descricao
							'Imp.devido Munic. C/obrig.ret.(serv.prest.Munic.)',;
							'Imp.devido Munic. C/obrig.ret.(serv.prest.Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'52',; //Chave
							'Imp.devido Munic. S/obrig.ret.(serv.prest.Munic.)',; // Descricao
							'Imp.devido Munic. S/obrig.ret.(serv.prest.Munic.)',;
							'Imp.devido Munic. S/obrig.ret.(serv.prest.Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'58',; //Chave
							'Nao tributavel (serv.prest.Munic.)',; // Descricao
							'Nao tributavel (serv.prest.Munic.)',;
							'Nao tributavel (serv.prest.Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'59',; //Chave
							'Imp.rec.regime unico arrecad S.N (serv.prest.Munic.)',; // Descricao
							'Imp.rec.regime unico arrecad S.N (serv.prest.Munic.)',;
							'Imp.rec.regime unico arrecad S.N (serv.prest.Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'61',; //Chave
							'Imp.dev.Munic. C/obrig.rt.fnt (serv.pr.fora Munic.)',; // Descricao
							'Imp.dev.Munic. C/obrig.rt.fnt (serv.pr.fora Munic.)',;
							'Imp.dev.Munic. C/obrig.rt.fnt (serv.pr.fora Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'62',; //Chave
							'Imp.dev.Munic. S/obrig.rt.fnt (serv.pr.fora Munic.)',; // Descricao
							'Imp.dev.Munic. S/obrig.rt.fnt (serv.pr.fora Munic.)',;
							'Imp.dev.Munic. S/obrig.rt.fnt (serv.pr.fora Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'63',; //Chave
							'Imp.dev.fora Munic. C/obrig.rt.fnt (srv.pr.fora Munic.)',; // Descricao
							'Imp.dev.fora Munic. C/obrig.rt.fnt (srv.pr.fora Munic.)',;
							'Imp.dev.fora Munic. C/obrig.rt.fnt (srv.pr.fora Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'64',; //Chave
							'Imp.dev.fora Munic. S/obrig.rt.fnt (srv.pr.fora Munic.)',; // Descricao
							'Imp.dev.fora Munic. S/obrig.rt.fnt (srv.pr.fora Munic.)',;
							'Imp.dev.fora Munic. S/obrig.rt.fnt (srv.pr.fora Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'68',; //Chave
							'Nao tributavel (serv.prest.fora Munic.)',; // Descricao
							'Nao tributavel (serv.prest.fora Munic.)',;
							'Nao tributavel (serv.prest.fora Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'69',; //Chave
							'Imp.rec.regime unico arrecad S.N (serv.prest.fora Munic.)',; // Descricao
							'Imp.rec.regime unico arrecad S.N (serv.prest.fora Munic.)',;
							'Imp.rec.regime unico arrecad S.N (serv.prest.fora Munic.)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'78',; //Chave
							'Nao tributavel (serv.prest.ext)',; // Descricao
							'Nao tributavel (serv.prest.ext)',;
							'Nao tributavel (serv.prest.ext)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'79',; //Chave
							'Imp.rec.regime unico arrecad S.N (serv.prest.ext)',; // Descricao
							'Imp.rec.regime unico arrecad S.N (serv.prest.ext)',;
							'Imp.rec.regime unico arrecad S.N (serv.prest.ext)'})
			aadd(aSX5,{	'ZK',; //Tabela
							'81',; //Chave
							'Imp.recolhido por guia sem escrituracao',; // Descricao
							'Imp.recolhido por guia sem escrituracao',;
							'Imp.recolhido por guia sem escrituracao'})


/*
			aadd(aSX5,{	'MN',; //Tabela
							'C010',;//Chave
							'A empresa comercial, <NOME_EMP>, com                   ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{ 'MN',; //Tabela
							'C020',;//Chave
							'sede na cidade de <NOME_CID>, Estado de <NOME_EST>, na ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; //Tabela
							'C021',;//Chave
							'<NOME_END>                                             ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; //Tabela
							'C030',;//Chave
							',<NOME_BAIR>,  inscrita sob o  CNPJ  sob o No          ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; //Tabela
							'C040',;//Chave
							'<NUM_CNPJ>, pela presente, autoriza os motoristas      ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; //Tabela
							'C041',;//Chave
							'abaixo  relacio-                                       ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; //Tabela
							'C050',;//Chave
							'nados a conduzir quaisquer veiculos de sua propriedade ',;// Descricao
							'.',; // Espanhol
							'.'})// Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'C051',; //Chave
							'e  /  ou   arrenda-                                    ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'C060',; // Chave
							'dos, tambem relacionados abaixo, nos termos do que     ',; // Descricao
							'.',;// Espanhol
							'.'})//Ingles

			aadd(aSX5,{	'MN',; // Tabeça
							'C061',; //Chave
							'dispoe  a  Lei  Comple-                                ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'C070',; // Chave
							'mentar No. 121 de 9 de fevereiro de 2006,  que cria o  ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'C071',; // Chave
							'Sistema Nacional  de                                   ',; //Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'C080',; // Chave
							'Prevencao, Fiscalizacao e Repressao ao Furto e Roubo   ',; // Descricao
							'.',; // Espanhol
							'.'}) //Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'C081',; // Chave
							'de Veiculos de Cargas.                                 ',; // Descricao
							'.',;//Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R010',; // Chave
							'Por se a expressao da verdade, firmamos a presente     ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R011',; // Chave
							'autorizacao para que                                   ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R020',; // Chave
							'surta seus juridicos e legais efeitos.                 ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R030',; // Chave
							'<NOME_CID>, <DIA_BASE> de <MES_BASE> de <ANO_BASE>     ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R040',;  //Chave
							'____________________________________________________   ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R050',; // Chave
							'Nome Supervisor - Matr. Supervisor                     ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R060',; // Chave
							'Este documento tem validade ate <VALIDADE> (150 dias ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R061',; // Chave
							'da data de emissao),                                 ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles

			aadd(aSX5,{	'MN',; // Tabela
							'R070',; // Chave
							'copia nao tem validade legal.                        ',; // Descricao
							'.',; //Espanhol
							'.'}) // Ingles
*/
		EndIf

EndCase

Return(aSX5)

//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSX6
Retorna os dados para atualizacao do SX6 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX6		Array com dados para atualizacao do SX6
@obs
/*/
//----------------------------------------------------------------------
Static Function NFEAtuSX6(cUpdate)
Local aSX6 := {}

Do Case
	Case "NFE11R101" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_IMPADIC",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se sera impresso as informacoes adicionais ",;	//--X6_DESCRIC
						"Define se sera impresso as informacoes adicionais ",;	//--X6_DSCSPA
						"Define se sera impresso as informacoes adicionais ",;	//--X6_DSCENG
						"do produto no DANFE.                              ",;  //--X6_DESC1
						"do produto no DANFE.                              ",;	//--X6_DSCSPA1
						"do produto no DANFE.                              ",;	//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R102" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;  									//--X6_FIL
						"MV_SPEDCOL",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar se utiliza TOTVS Colaboração             ",;	//--X6_DESCRIC
						"Informar se utiliza TOTVS Colaboração             ",;	//--X6_DSCSPA
						"Informar se utiliza TOTVS Colaboração             ",;	//--X6_DSCENG
						"S = SIM ou N = Não                                ",;  //--X6_DESC1
						"S = SIM ou N = Não                                ",;	//--X6_DSCSPA1
						"S = SIM ou N = Não                                ",;	//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						"N",;													//--X6_CONTEUD
						"N",;													//--X6_CONTSPA
						"N",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;  									//--X6_FIL
						"MV_USERCOL",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar o usuário TOTVS Colaboração              ",;	//--X6_DESCRIC
						"Informar o usuário TOTVS Colaboração              ",;	//--X6_DSCSPA
						"Informar o usuário TOTVS Colaboração              ",;	//--X6_DSCENG
						"",;  													//--X6_DESC1
						"",;													//--X6_DSCSPA1
						"",;													//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;       							//--X6_FIL
						"MV_PASSCOL",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar a senha TOTVS Colaboração                ",;	//--X6_DESCRIC
						"Informar a senha TOTVS Colaboração                ",;	//--X6_DSCSPA
						"Informar a senha TOTVS Colaboração                ",;	//--X6_DSCENG
						"",;  													//--X6_DESC1
						"",;													//--X6_DSCSPA1
						"",;													//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;       							//--X6_FIL
						"MV_CONFALL",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Habilita a confirmação de todos os                ",;	//--X6_DESCRIC
						"Habilita a confirmação de todos os                ",;	//--X6_DSCSPA
						"Habilita a confirmação de todos os                ",;	//--X6_DSCENG
						"documentos recebidos do TOTVS                     ",;	//--X6_DESC1
						"documentos recebidos do TOTVS                     ",;  //--X6_DSCSPA1
						"documentos recebidos do TOTVS                     ",;	//--X6_DSCENG1
						"Colaboração. S = Sim ou N = Não                   ",;	//--X6_DESC2
						"Colaboração. S = Sim ou N = Não                   ",;	//--X6_DSCSPA2
						"Colaboração. S = Sim ou N = Não                   ",;	//--X6_DSCENG2
						"N",;													//--X6_CONTEUD
						"N",;													//--X6_CONTSPA
						"N",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;	         						//--X6_FIL
						"MV_NRETCOL",;											//--X6_VAR
						"N",;													//--X6_TIPO
						"Informar a quantidade de registros que deseja     ",;	//--X6_DESCRIC
						"Informar a quantidade de registros que deseja     ",;	//--X6_DSCSPA
						"Informar a quantidade de registros que deseja     ",;	//--X6_DSCENG
						"retornar a cada solicitacao do TSS com a NeoGrid. ",;  //--X6_DESC1
						"retornar a cada solicitacao do TSS com a NeoGrid. ",;	//--X6_DSCSPA1
						"retornar a cada solicitacao do TSS com a NeoGrid. ",;	//--X6_DSCENG1
						"Valor Máximo 50.                                  ",;	//--X6_DESC2
						"Valor Máximo 50.                                  ",;	//--X6_DSCSPA2
						"Valor Máximo 50.                                  ",;	//--X6_DSCENG2
						"10",;													//--X6_CONTEUD
						"10",;													//--X6_CONTSPA
						"10",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R103" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;			        				//--X6_FIL
						"MV_INUTILI",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Informar se o botão de inutilização deve ser      ",;	//--X6_DESCRIC
						"Informar se o botão de inutilização deve ser      ",;	//--X6_DSCSPA
						"Informar se o botão de inutilização deve ser      ",;	//--X6_DSCENG
						"apresentado na rotina SPEDNFE.                    ",;  //--X6_DESC1
						"apresentado na rotina SPEDNFE.                    ",;	//--X6_DSCSPA1
						"apresentado na rotina SPEDNFE.                    ",;	//--X6_DSCENG1
						".T. = Sim; .F. = Não.                             ",;	//--X6_DESC2
						".T. = Sim; .F. = Não.                             ",;	//--X6_DSCSPA2
						".T. = Sim; .F. = Não.                             ",;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							        //--X6_FIL
						"MV_INUTCLI",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar o código do cliente que será utilizado   ",;	//--X6_DESCRIC
						"Informar o código do cliente que será utilizado   ",;	//--X6_DSCSPA
						"Informar o código do cliente que será utilizado   ",;	//--X6_DSCENG
						"na nota a user inutilizada.                       ",;  //--X6_DESC1
						"na nota a user inutilizada.                       ",;	//--X6_DSCSPA1
						"na nota a user inutilizada.                       ",;	//--X6_DSCENG1
						"                                                  ",;	//--X6_DESC2
						"                                                  ",;	//--X6_DSCSPA2
						"                                                  ",;	//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_INUTPRO",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar o código do produto que será utilizado   ",;	//--X6_DESCRIC
						"Informar o código do produto que será utilizado   ",;	//--X6_DSCSPA
						"Informar o código do produto que será utilizado   ",;	//--X6_DSCENG
						"na nota a user inutilizada.                       ",;  //--X6_DESC1
						"na nota a user inutilizada.                       ",;	//--X6_DSCSPA1
						"na nota a user inutilizada.                       ",;	//--X6_DSCENG1
						"                                                  ",;	//--X6_DESC2
						"                                                  ",;	//--X6_DSCSPA2
						"                                                  ",;	//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_INUTTES",;							 				//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar o código do TES que será utilizado       ",;	//--X6_DESCRIC
						"Informar o código do TES que será utilizado       ",;	//--X6_DSCSPA
						"Informar o código do TES que será utilizado       ",;	//--X6_DSCENG
						"na nota a user inutilizada.                       ",;  //--X6_DESC1
						"na nota a user inutilizada.                       ",;	//--X6_DSCSPA1
						"na nota a user inutilizada.                       ",;	//--X6_DSCENG1
						"                                                  ",;	//--X6_DESC2
						"                                                  ",;	//--X6_DSCSPA2
						"                                                  ",;	//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG
	
		AAdd( aSX6, {   Space(Len(cFilAnt)),;                                 //--X6_FIL
		              "MV_INUTLOJ",;                                          //--X6_VAR
		              "C",;                                                   //--X6_TIPO
		              "Informar o código da Loja que será utilizado      ",;  //--X6_DESCRIC
		              "Informar o código da Loja que será utilizado      ",;  //--X6_DSCSPA
		              "Informar o código da Loja que será utilizado      ",;  //--X6_DSCENG
		              "na nota a user inutilizada.                       ",;  //--X6_DESC1
		              "na nota a user inutilizada.                       ",;  //--X6_DSCSPA1
		              "na nota a user inutilizada.                       ",;  //--X6_DSCENG1
		              "                                                  ",;  //--X6_DESC2
		              "                                                  ",;  //--X6_DSCSPA2
		              "                                                  ",;  //--X6_DSCENG2
		              "",;                                                    //--X6_CONTEUD
		              "",;                                                    //--X6_CONTSPA
		              "",;                                                    //--X6_CONTENG
		              "S",;                                                   //--X6_PROPRI
		              "S",;                                                   //--X6_PYME
		              "",;                                                    //--X6_VALID
		              "",;                                                    //--X6_INIT
		              "",;                                                    //--X6_DEFPOR
		              "",;                                                    //--X6_DEFSPA
		              "" })                                                   //--X6_DEFENG	

	Case "NFE11R105" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;				   					//--X6_FIL
						"MV_AMBICOL",;											//--X6_VAR
						"N",;													//--X6_TIPO
						"Define qual ambiente da NeoGrid o TSS deve utilizar",;	//--X6_DESCRIC
						"Define qual ambiente da NeoGrid o TSS deve utilizar",;	//--X6_DSCSPA
						"Define qual ambiente da NeoGrid o TSS deve utilizar",;	//--X6_DSCENG
						"para a solução TOTVS Colaboração (1=Produção;",;  		//--X6_DESC1
						"para a solução TOTVS Colaboração (1=Produção.",;		//--X6_DSCSPA1
						"para a solução TOTVS Colaboração (1=Produção;",;		//--X6_DSCENG1
						"2=Homologação)para recebimento de NF-e.",;	   			//--X6_DESC2
						"2=Homologação)para recebimento de NF-e.",;				//--X6_DSCSPA2
						"2=Homologação)para recebimento de NF-e.",;				//--X6_DSCENG2
						"2",;													//--X6_CONTEUD
						"2",;													//--X6_CONTSPA
						"2",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						   			//--X6_FIL
						"MV_AMBCTEC",;											//--X6_VAR
						"N",;													//--X6_TIPO
						"Define qual ambiente da NeoGrid o TSS deve utilizar",;	//--X6_DESCRIC
						"Define qual ambiente da NeoGrid o TSS deve utilizar",;	//--X6_DSCSPA
						"Define qual ambiente da NeoGrid o TSS deve utilizar",;	//--X6_DSCENG
						"para a solução TOTVS Colaboração (1=Produção;",;  		//--X6_DESC1
						"para a solução TOTVS Colaboração (1=Produção;",;		//--X6_DSCSPA1
						"para a solução TOTVS Colaboração (1=Produção;",;		//--X6_DSCENG1
						"2=Homologação)para recebimento de CT-e.",;   			//--X6_DESC2
						"2=Homologação)para recebimento de CT-e.",; 			//--X6_DSCSPA2
						"2=Homologação)para recebimento de CT-e.",;				//--X6_DSCENG2
						"2",;													//--X6_CONTEUD
						"2",;													//--X6_CONTSPA
						"2",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_DOCSCOL",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Define os tipos de documentos que o TSS deve",;		//--X6_DESCRIC
						"Define os tipos de documentos que o TSS deve",;		//--X6_DSCSPA
						"Define os tipos de documentos que TSS deve",;			//--X6_DSCENG
						"transmitir para a solução TOTVS Colaboração ",;  		//--X6_DESC1
						"transmitir para a solução TOTVS Colaboração ",;		//--X6_DSCSPA1
						"transmitir para a solução TOTVS Colaboração ",;		//--X6_DSCENG1
						"(0=TODOS;1=NFe;2=CTe;3=NFSe)Exemplo = 2,3",;			//--X6_DESC2
						"(0=TODOS;1=NFe;2=CTe;3=NFSe)Exemplo = 2,3",;			//--X6_DSCSPA2
						"(0=TODOS;1=NFe;2=CTe;3=NFSe)Exemplo = 2,3",;			//--X6_DSCENG2
						"0",;													//--X6_CONTEUD
						"0",;													//--X6_CONTSPA
						"0",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R107" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_CHVNFE",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Informa se haverá consulta da chave de acesso da",;	//--X6_DESCRIC
						"Informa se haverá consulta da chave de acesso da",;	//--X6_DSCSPA
						"Informa se haverá consulta da chave de acesso da",;	//--X6_DSCENG
						"NFE/CTE no portal da SEFAZ 				     ",;	//--X6_DESC1
						"NFE/CTE no portal da SEFAZ					     ",;	//--X6_DSCSPA1
						"NFE/CTE no portal da SEFAZ					     ",;	//--X6_DSCENG1
						".T. = Sim; .F. = Não.                           ",;	//--X6_DESC2
						".T. = Sim; .F. = Não.                           ",;	//--X6_DSCSPA2
						".T. = Sim; .F. = Não.                           ",;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;			        				//--X6_FIL
						"MV_DCHVNFE",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Informa se deverá digitar a chave da Nfe/Cte    ",;    //--X6_DESCRIC
						"Informa se deverá digitar a chave da Nfe/Cte    ",;	//--X6_DSCSPA
						"Informa se deverá digitar a chave da Nfe/Cte    ",;	//--X6_DSCENG
						"caso a espécie seja SPED/CTE e Form.Próprio=NÃO ",;	//--X6_DESC1
						"caso a espécie seja SPED/CTE e Form.Próprio=NÃO ",;	//--X6_DSCSPA1
						"caso a espécie seja SPED/CTE e Form.Próprio=NÃO ",;	//--X6_DSCENG1
						".T. = Sim; .F. = Não.                           ",;	//--X6_DESC2
						".T. = Sim; .F. = Não.                           ",;	//--X6_DSCSPA2
						".T. = Sim; .F. = Não.                           ",;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R108" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_A3IDHEX",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Informar se o ID Hexadecimal para certificado     ",;	//--X6_DESCRIC
						"Informar se o ID Hexadecimal para certificado     ",;	//--X6_DSCSPA
						"Informar se o ID Hexadecimal para certificado     ",;	//--X6_DSCENG
						"modelo A3 TOKEN.                                  ",;  //--X6_DESC1
				   		"modelo A3 TOKEN.                                  ",;	//--X6_DSCSPA1
						"modelo A3 TOKEN.                                  ",;	//--X6_DSCENG1
						".T. = Sim; .F. = Não.                             ",;	//--X6_DESC2
						".T. = Sim; .F. = Não.                             ",;	//--X6_DSCSPA2
						".T. = Sim; .F. = Não.                             ",;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R110" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;				        			//--X6_FIL
						"MV_NFSEMOD",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Informar se será utilizado o novo modelo único de ",;	//--X6_DESCRIC
						"Informar se será utilizado o novo modelo único de ",;	//--X6_DSCSPA
						"Informar se será utilizado o novo modelo único de ",;	//--X6_DSCENG
						"XML a ser enviado ao TSS para NFS-e.              ",;  //--X6_DESC1
				   		"XML a ser enviado ao TSS para NFS-e.              ",;	//--X6_DSCSPA1
						"XML a ser enviado ao TSS para NFS-e.              ",;	//--X6_DSCENG1
						".T. = Sim; .F. = Não.                             ",;	//--X6_DESC2
						".T. = Sim; .F. = Não.                             ",;	//--X6_DSCSPA2
						".T. = Sim; .F. = Não.                             ",;	//--X6_DSCENG2
						".T.",;													//--X6_CONTEUD
						".T.",;													//--X6_CONTSPA
						".T.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R111" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_ART186",;								  			//--X6_VAR
						"L",;													//--X6_TIPO
						"Informa se utilizará o Art.186 da RICMS de        ",;  //--X6_DESCRIC
						"Informa se utilizará o Art.186 da RICMS de        ",;  //--X6_DSCSPA
						"Informa se utilizará o Art.186 da RICMS de        ",;  //--X6_DSCENG
						" São Paulo.                                       ",;  //--X6_DESC1
						" São Paulo.                                       ",;  //--X6_DSCSPA1
						" São Paulo.                                       ",;  //--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R112" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					         		//--X6_FIL
						"MV_EIPIDEV",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Para nota de entrada de devolucao de IPI:       ",;	//--X6_DESCRIC
						"Para nota de entrada de devolucao de IPI:       ",;	//--X6_DSCSPA
						"Para nota de entrada de devolucao de IPI:       ",;	//--X6_DSCENG
						".T.-IPI destacado no cabecalho e inf.compl danfe",;	//--X6_DESC1
						".T.-IPI destacado no cabecalho e inf.compl danfe",;	//--X6_DSCSPA1
						".T.-IPI destacado no cabecalho e inf.compl danfe",;	//--X6_DSCENG1
						".F.-IPI destacado somente na inf.compl do danfe ",;	//--X6_DESC2
						".F.-IPI destacado somente na inf.compl do danfe ",;	//--X6_DSCSPA2
						".F.-IPI destacado somente na inf.compl do danfe ",;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
				"" })

	Case "NFE11R115" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_NFTOMSE",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informa o código do município da Nota Fiscal      ",;  //--X6_DESCRIC
						"Informa o código do município da Nota Fiscal	   ",;  //--X6_DSCSPA
						"Informa o código do município da Nota Fiscal	   ",;  //--X6_DSCENG
						"do Tomador de Serviço                             ",;  //--X6_DESC1
						"do Tomador de Serviço                             ",;  //--X6_DSCSPA1
						"do Tomador de Serviço                             ",;  //--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG
	Case "NFE11R117" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					 				//--X6_FIL
						"MV_RELTLS",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se o envio de e-mails na                 ",;	//--X6_DESCRIC
						"Define se o envio de e-mails na                 ",;	//--X6_DSCSPA
						"Define se o envio de e-mails na                 ",;	//--X6_DSCENG
						"rotina SPED utilizará conexão segura (TLS).     ",;	//--X6_DESC1
						"rotina SPED utilizará conexão segura (TLS).     ",;	//--X6_DSCSPA1
						"rotina SPED utilizará conexão segura (TLS).     ",;	//--X6_DSCENG1
						"",; 													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",; 													//--X6_DSCENG2
						"F",;													//--X6_CONTEUD
						"F",;													//--X6_CONTSPA
						"F",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R118" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;	         						//--X6_FIL
						"MV_ENDPRES",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar os campos da Tabela SC5 que serão utilizados",;	//--X6_DESCRIC
						"Informar os campos da Tabela SC5 que serão utilizados",;	//--X6_DSCSPA
						"Informar os campos da Tabela SC5 que serão utilizados,",;	//--X6_DSCENG
						"para os dados da prestação do serviço:",;	//--X6_DESC1
						"para os dados da prestação do serviço:",; 					//--X6_DSCSPA1
						"para os dados da prestação do serviço:",; 					//--X6_DSCENG1
						"logradouro,número,complemento,bairro,cep,cod.pais",;								//--X6_DESC2
						"logradouro,número,complemento,bairro,cep,cod.pais",;								//--X6_DSCSPA2
						"logradouro,número,complemento,bairro,cep,cod.pais",;								//--X6_DSCENG2
						'{,,,,,}',;									//--X6_CONTEUD
						'{,,,,,}',;									//--X6_CONTSPA
						'{,,,,,}',;									//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R119" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					        		//--X6_FIL
						"MV_CODCANC",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Habilita a tela para selecionar o codigo de     ",;    //--X6_DESCRIC
						"Habilita a tela para selecionar o codigo de     ",;    //--X6_DSCSPA
						"Habilita a tela para selecionar o codigo de     ",;	//--X6_DSCENG
						"cancelamento da NFSe em determinados municipios ",;	//--X6_DESC1
						"cancelamento da NFSe em determinados municipios ",;   	//--X6_DSCSPA1
						"cancelamento da NFSe em determinados municipios ",;	//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG
	Case "NFE11R121" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							        //--X6_FIL
						"MV_IMPSIMP",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Habilita a impressão do DANFE com o Valor da Base",;   //--X6_DESCRIC
						"Habilita a impressão do DANFE com o Valor da Base",;   //--X6_DSCSPA
						"Habilita a impressão do DANFE com o Valor da Base",;	//--X6_DSCENG
						"de Calculo do Icms e o Valor do Icms quando"      ,;	//--X6_DESC1
						"de Calculo do Icms e o Valor do Icms quando"	   ,;	//--X6_DSCSPA1
						"de Calculo do Icms e o Valor do Icms quando"	   ,;	//--X6_DSCENG1
						"Optante pelo Simples Nacional"					   ,;   //--X6_DESC2
						"Optante pelo Simples Nacional"					   ,;	//--X6_DSCSPA2
						"Optante pelo Simples Nacional"					   ,;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R123" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					            	//--X6_FIL
						"MV_CFOPREM",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Define quais CFOP's de Remessa para entrega ",;		//--X6_DESCRIC
						"Define quais CFOP's de Remessa para entrega ",;   		//--X6_DSCSPA
						"Define quais CFOP's de Remessa para entrega ",;		//--X6_DSCENG
						"Futura terão tratamento para que o valor de IPI ",;	//--X6_DESC1
						"Futura terão tratamento para que o valor de IPI ",; 	//--X6_DSCSPA1
						"Futura terão tratamento para que o valor de IPI ",; 	//--X6_DSCENG1
						"seja considerado como Outras Despesas Acessórias",;	//--X6_DESC2
						"seja considerado como Outras Despesas Acessórias",;	//--X6_DSCSPA2
						"seja considerado como Outras Despesas Acessórias",;	//--X6_DSCENG2
						"",;		 											//--X6_CONTEUD
						"",;		  											//--X6_CONTSPA
						"",;			   										//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R126" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						            //--X6_FIL
						"MV_NFEDESC",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Indica se a descrição do serviço será composta ",;  	//--X6_DESCRIC
						"Indica se a descrição do serviço será composta ",; 	//--X6_DSCSPA
						"Indica se a descrição do serviço será composta ",; 	//--X6_DSCENG
						"pela tabela 60 e a discriminação do serviço será",;    //--X6_DESC1
						"pela tabela 60 e a discriminação do serviço será",;	//--X6_DSCSPA1
						"pela tabela 60 e a discriminação do serviço será",;	//--X6_DSCENG1
						"composta pelo pedido de vendas.",;                     //--X6_DESC2
						"composta pelo pedido de vendas.",;                     //--X6_DSCSPA2
						"composta pelo pedido de vendas.",;						//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R128" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						            //--X6_FIL
						"MV_IMPRET",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se serão destacados os valores dos impostos",;	//--X6_DESCRIC
						"Define se serão destacados os valores dos impostos",;	//--X6_DSCSPA
						"Define se serão destacados os valores dos impostos",;	//--X6_DSCENG
						"retidos(PIS/COFINS - CSLL - INSS - IR) no quadro ",;	//--X6_DESC1
						"retidos(PIS/COFINS - CSLL - INSS - IR) no quadro ",;	//--X6_DSCSPA1
						"retidos(PIS/COFINS - CSLL - INSS - IR) no quadro ",;	//--X6_DSCENG1
						"de informações complementares da NF. ",;           	//--X6_DESC2
						"de informações complementares da NF. ",; 				//--X6_DSCSPA2
						"de informações complementares da NF. ",;  				//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R129" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						            //--X6_FIL
						"MV_DPISCOF",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se serão impresso nas Informações 			",;	//--X6_DESCRIC
						"Define se serão impresso nas Informações 			",;	//--X6_DSCSPA
						"Define se serão impresso nas Informações 			",;	//--X6_DSCENG
						"Complementares do DANFE os Valores de Pis e Cofins ",;	//--X6_DESC1
						"Complementares do DANFE os Valores de Pis e Cofins ",;	//--X6_DSCSPA1
						"Complementares do DANFE os Valores de Pis e Cofins ",;	//--X6_DSCEN		G1
						"  ",;    												//--X6_DESC2
						"  ",;    												//--X6_DSCSPA2
						"  ",;    												//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	//-- Cancelamento da NF-e como Evento
	Case "NFE11R130" $ cUpdate

	    AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;   								//--X6_FIL
						"MV_NFECAEV",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Ativar o Cancelamento da NF-e como Evento			",;	//--X6_DESCRIC
						"Ativar o Cancelamento da NF-e como Evento			",;	//--X6_DSCSPA
						"Ativar o Cancelamento da NF-e como Evento			",;	//--X6_DSCENG
						"T = Sim ou F = Não									",;	//--X6_DESC1
						"T = Sim ou F = Não									",;	//--X6_DSCSPA1
						"T = Sim ou F = Não									",;	//--X6_DSCEN
						"  ",;    												//--X6_DESC2
						"  ",;    												//--X6_DSCSPA2
						"  ",;    												//--X6_DSCENG2
						"F",;													//--X6_CONTEUD
						"F",;													//--X6_CONTSPA
						"F",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG


	Case "NFE11R132" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					   				//--X6_FIL
						"MV_NFSEPCC",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Considerar valores de retenção de PIS, COF, CSLL",;	//--X6_DESCRIC
						"Considerar valores de retenção de PIS, COF, CSLL",;	//--X6_DSCSPA
						"Considerar valores de retenção de PIS, COF, CSLL",;	//--X6_DSCENG
						"do titulo principal, no XML da NFSe?		     ",;	//--X6_DESC1
						"do titulo principal, no XML da NFSe?		     ",;	//--X6_DSCSPA1
						"do titulo principal, no XML da NFSe?		     ",;	//--X6_DSCENG1
						".T. = Sim; .F. = Não.                           ",;	//--X6_DESC2
						".T. = Sim; .F. = Não.                           ",;	//--X6_DSCSPA2
						".T. = Sim; .F. = Não.                           ",;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R133" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					 				//--X6_FIL
						"MV_NFSOBRA",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Define quais os campos do documento de entrada ",;		//--X6_DESCRIC
						"Define quais os campos do documento de entrada  ",; 	//--X6_DSCSPA
						"Define quais os campos do documento de entrada  ",;	//--X6_DSCENG
						"serão informados o código de Obra e o código ",; 		//--X6_DESC1
						"serão informados o código de Obra e o código ",; 		//--X6_DSCSPA1
						"serão informados o código de Obra e o código ",; 		//--X6_DSCENG1
						"ART para NFTS.",; 										//--X6_DESC2
						"ART para NFTS.",;  									//--X6_DSCSPA2
						"ART para NFTS.",;  									//--X6_DSCENG2
						"",;		 											//--X6_CONTEUD
						"",;		  											//--X6_CONTSPA
						"",;			   										//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R135" $ cUpdate

	 AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_IPIBENE",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Para nota de saída de retorno do tipo Benef.:    ",;	//--X6_DESCRIC
						"Para fact.de salida de resp. de tipo Benef.:     ",;	//--X6_DSCSPA
						"For Benef.return outflow invoice.:	",;					//--X6_DSCENG
						".T.-IPI destacado na tag vOutro + inf.compl danfe",;	//--X6_DESC1
						".T.-IPI destac.en la tag vOutro + inf.compl.danfe",;	//--X6_DSCSPA1
						".T.-IPI highlighted in tag vOutro + danfe add.inf",;	//--X6_DSCENG1
						".F.-IPI destacado somente na tag vIPI ",;				//--X6_DESC2
						".F.-IPI destac.solo en la tag vIPI ",;					//--X6_DSCSPA2
						".F.-IPI highlighted in tag vIPI only ",;				//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R136" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;		   			   				//--X6_FIL
						"MV_VTRICOM",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se os valores das tags vUnCom e vUnTrib	  ",;	//--X6_DESCRIC
						"Define se los valores de las tags vUnCom y vUnTrib",;	//--X6_DSCSPA
						"Defines if values of the tags vUnCom and vUnTrib",;	//--X6_DSCENG
						"serão impressos nas inf.compl do danfe",;				//--X6_DESC1
						"se imprimiran en la inf.compl del danfe",;				//--X6_DSCSPA1
						"are printed in Danfe compl. inf.",;					//--X6_DSCENG1
						".T. = Sim; .F. = Não.",;								//--X6_DESC2
						".T. = Si; .F. = No.",;									//--X6_DSCSPA2
						".T. = Yes; .F. = No.",;								//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R138" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;		  							//--X6_FIL
					"MV_TITNFTS",;												//--X6_VAR
					"C",;														//--X6_TIPO
					"Define quais são os tipos de títulos do contas    ",;		//--X6_DESCRIC
					"Define quais são os tipos de títulos do contas    ",; 		//--X6_DSCSPA
					"Define quais são os tipos de títulos do contas    ",;		//--X6_DSCENG
					"à pagar que serão considerados na geração da      ",; 		//--X6_DESC1
					"à pagar que serão considerados na geração da      ",; 		//--X6_DSCSPA1
					"à pagar que serão considerados na geração da      ",; 		//--X6_DSCENG1
					"NFTS - Nota Fiscal de Tomador de Serviço.         ",;		//--X6_DESC2
					"NFTS - Nota Fiscal de Tomador de Serviço.         ",;		//--X6_DSCSPA2
					"NFTS - Nota Fiscal de Tomador de Serviço.         ",;		//--X6_DSCENG2
					'{{""},{""}}',;		 										//--X6_CONTEUD
					'{{""},{""}}',;	  											//--X6_CONTSPA
					'{{""},{""}}',;		   										//--X6_CONTENG
					"S",;														//--X6_PROPRI
					"S",;														//--X6_PYME
					"",;														//--X6_VALID
					"",;														//--X6_INIT
					"",;														//--X6_DEFPOR
					"",;														//--X6_DEFSPA
					"" })														//--X6_DEFENG

	Case "NFE11R139" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_CMPUSR",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informe o nome do campo de USUARIO da tabela SC5",;	//--X6_DESCRIC
						"Informe o nome do campo de USUARIO da tabela SC5",; 	//--X6_DSCSPA
						"Informe o nome do campo de USUARIO da tabela SC5",;	//--X6_DSCENG
						"que contempla a informação de Dados complementares",; 	//--X6_DESC1
						"que contempla a informação de Dados complementares",; 	//--X6_DSCSPA1
						"que contempla a informação de Dados complementares",; 	//--X6_DSCENG1
						"da NFSe, quando não utilizado C5_MENNOTA",;			//--X6_DESC2
						"da NFSe, quando não utilizado C5_MENNOTA",;	  		//--X6_DSCSPA2
						"da NFSe, quando não utilizado C5_MENNOTA",;	   		//--X6_DSCENG2
						'',;				 									//--X6_CONTEUD
						'',;		  											//--X6_CONTSPA
						'',;			   										//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R140" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					  				//--X6_FIL
						"MV_DIDANFE",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se os dados da DI-Declaracao de Importacao",;	//--X6_DESCRIC
						"Define si los datos de la DI-Declar.de Importacion",;	//--X6_DSCSPA
						"Defines whether DI(Import Declaration) data ",;		//--X6_DSCENG
						"serao impressos nas inf.compl do danfe",;				//--X6_DESC1
						"se imprimiran en las inf.compl del danfe",;			//--X6_DSCSPA1
						"are printed in Danfe complementary. inf.",;			//--X6_DSCENG1
						".T. = Sim; .F. = Nao.",;								//--X6_DESC2
						".T. = Si; .F. = No.",;									//--X6_DSCSPA2
						".T. = Yes; .F. = No.",;								//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R142" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					  				//--X6_FIL
						"MV_FCIDANF",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se os dados da FCI - Ficha de Conteudo de",;	//--X6_DESCRIC
						"Define si los datos de la FCI - Ficha de Contenido",;	//--X6_DSCSPA
						"Defines if data of FCI - Import Content",;				//--X6_DSCENG
						"Importacao serao impressos nas Inf.Compl. do Danfe",;	//--X6_DESC1
						"de Importac. se imprimiran en Inf.Compl.del Danfe",;	//--X6_DSCSPA1
						"Form will be printed in Add. Inf. of Danfe",;			//--X6_DSCENG1
						".T. = Sim; .F. = Nao.",;								//--X6_DESC2
						".T. = Si; .F. = No.",;									//--X6_DSCSPA2
						".T. = Yes; .F. = No.",;								//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R145" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					  				//--X6_FIL
						"MV_STMEDIA",;											//--X6_VAR
						"L",;															//--X6_TIPO
						"Define se irá calcular a média da Base e do ",;			//--X6_DESCRIC
						"Define si se calculara el promedio de la Base y del",;	//--X6_DSCSPA
						"Defines if it calculates the average of Base and",;		//--X6_DSCENG
						"ICMS substituído para destacar em Inf.",;				//--X6_DESC1
						"ICMS sustituido para que se detalle en las Inf.",;		//--X6_DSCSPA1
						"ICMS replaced to detail in Additional Inf.",;			//--X6_DSCENG1
						"Complementares do XML e Danfe.",;							//--X6_DESC2
						"Complementarias del XML y el Danfe.",;					//--X6_DSCSPA2
						"of XML and Danfe.",;	  									//--X6_DSCENG2
						".F.",;														//--X6_CONTEUD
						".F.",;														//--X6_CONTSPA
						".F.",;														//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

	Case "NFE11R146" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;					  				//--X6_FIL
						"MV_CANCEXT",;												//--X6_VAR
						"N",;															//--X6_TIPO
						"Define a quantidade de dias para transmissão do ",;		//--X6_DESCRIC
						"Define la cantidad de dias para transmision la ",;		//--X6_DSCSPA
						"Define the number of days for transmission of the",;	//--X6_DSCENG
						"Cancelamento Extemporâneo.",;								//--X6_DESC1
						"Anulacion extemporanea",;									//--X6_DSCSPA1
						"Extemporary Cancelation",;									//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;														  	//--X6_DSCENG2
						"30",;															//--X6_CONTEUD
						"30",;															//--X6_CONTSPA
						"30",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG


	Case "NFE11R147" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_FNTCTRB",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Informar fonte das cargas tributárias caso ",;		   	//--X6_DESCRIC
						"Informe la fuente de cargas tributarias en caso ",; 	//--X6_DSCSPA
						"Enter the source of tax loads in case",; 				//--X6_DSCENG
						"a fonte seja o próprio cliente.",;   					//--X6_DESC1
						"de la fuente sea el propio cliente.",;					//--X6_DSCSPA1
						"the source is the own client.",;  						//--X6_DSCENG1
						"",;		 											//--X6_DESC2
						"",;	  	  											//--X6_DSCSPA2
						"",;	   	  											//--X6_DSCENG2
						'',;				 									//--X6_CONTEUD
						'',;		  											//--X6_CONTSPA
						'',;			   										//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R148" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_MSGTRIB",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Define onde a mensagem referente aos tributos da",;	//--X6_DESCRIC
						"Define donde el mensaje referente a los tributos ",;   //--X6_DSCSPA
						"Define where the message making referece to taxes",; 	//--X6_DSCENG
						"Lei 12.741/12 será impresso no Danfe. Informe 1- ",;	//--X6_DESC1
						"de la Ley 12.741/12 se imprimira en la Danfe.Infor-",; //--X6_DSCSPA1
						"from Law 12,741/12 will print on Danfe. Enter 1-",; 	//--X6_DSCENG1
						"Inf. Compl. Nota, 2- Inf. Adic. Produto, 3- Ambos.",;	//--X6_DESC2
						"me 1-Inf. Compl. Fact.,2-Inf. Adic. Prod.,3-Ambos.",;//--X6_DSCSPA2
						"Compl. Inf. Invoice, 2-Adic. Product Info, 3-Both.",;	//--X6_DSCENG2
						'1',;				 									//--X6_CONTEUD
						'1',;		  											//--X6_CONTSPA
						'1',;			   										//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R149" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;								//--X6_FIL
						"MV_ENVCDGE",;											//--X6_VAR
						"L",;														//--X6_TIPO
						"Utilizar código do gestão de empresa para criar  ",;//--X6_DESCRIC
						"¿Utiliza codigo del gestion de empresa para crear",;//--X6_DSCSPA
						"Use de company management code to create         ",;//--X6_DSCENG
						"entidade no TOTVS Service SOA - TSS?             ",;//--X6_DESC1
						"ente en el TOTVS Service SOA - TSS?              ",; //--X6_DSCSPA1
						"to entity in the TOTVS Service SOA - TSS?        ",;//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						".F.",;				 								//--X6_CONTEUD
						".F.",;		  										//--X6_CONTSPA
						".F.",;			   									//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"N",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG
	Case "NFE11R150" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_CRGTRIB",;									   		//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se deverá ser apresentada a mensagem da    ",;	//--X6_DESCRIC
						"Define si debe presentarse el mensaje de la"	    ,;	//--X6_DSCSPA
						"Define if the Tax Load - NFSe Transparency Law"    ,;	//--X6_DSCENG
						"Carga Tributária - Lei da Transparência para NFSe.",;	//--X6_DESC1
						"Carga tributaria - Ley de transparencia para      ",;	//--X6_DSCSPA1
						"message will be shown."						    ,;	//--X6_DSCENG1
						"",;													//--X6_DESC2
						"e-Fac.",;												//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						".F.",;				 							   		//--X6_CONTEUD
						".F.",;		  									   		//--X6_CONTSPA
						".F.",;			   								   		//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R151" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_IMPFECP",;									   		//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se deverá ser apresentada a mensagem sobre  " ,;//--X6_DESCRIC
						"Define si se debera mostrar el mensaje sobre el FECP",;//--X6_DSCSPA
						"Defines whether message on FECP -				"     ,;//--X6_DSCENG
						"o FECP - Lei Complementar Nº 111/2001."			  ,;//--X6_DESC1
						" - Ley Complementaria Nº 111/2001."				  ,;//--X6_DSCSPA1
						"Complementary Law no. 111/2001 is displayed."	      ,;//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;	   												//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						".F.",;				 							   		//--X6_CONTEUD
						".F.",;		  									   		//--X6_CONTSPA
						".F.",;			   								   		//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG
	Case "NFE11R152" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    //--X6_FIL
						"MV_HVERAO",;										   	//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se o local físico do servidor está em ",;//--X6_DESCRIC
						"Define si el lugar fisico del servidor esta ",; //--X6_DSCSPA
						"Defines whether the physical location of the ",;//--X6_DSCENG
						"Horário de Verão.",;								//--X6_DESC1
						"con Horario de Verano.",;							//--X6_DSCSPA1
						"server is on Daylight Savings Time.",;				//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;	   												//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						".F.",;				 							   	//--X6_CONTEUD
						".F.",;		  									   	//--X6_CONTSPA
						".F.",;			   								   	//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R154" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    //--X6_FIL
						"MV_ICMDEVO",;									   	//--X6_VAR
						"L",;													//--X6_TIPO
						"Define se será gravado no XML o valor e base ",;//--X6_DESCRIC
						"Define si se grabrara em el XML el valor y la",;//--X6_DSCSPA
						"Defines whether the value and base of ICMS ",;	//--X6_DSCENG
						"de ICMS para nf de devolução. .T.= Leva .F.= ",;//--X6_DESC1
						"base de ICMS para fact. de devolucion. .T.= ",;	//--X6_DSCSPA1
						"are saved in XML for return invoice .T.=Saves",;//--X6_DSCENG1
						"Não Leva.",;											//--X6_DESC2
						"Graba .F. No graba",;								//--X6_DSCSPA2
						".F. = Does not Save",;								//--X6_DSCENG2
						".T.",;				 							   	//--X6_CONTEUD
						".T.",;		  									   	//--X6_CONTSPA
						".T.",;			   								   	//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

	Case "NFE11R156" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    //--X6_FIL
						"MV_CFOPTRA",;									   	//--X6_VAR
						"C",;													//--X6_TIPO
						"Define quais os CFOP´S que serão utilizados nas",;//--X6_DESCRIC
						"Define cuales son los CFOP´S que se utilizaran en",;//--X6_DSCSPA
						"Defines which CFOPs are used in",;					//--X6_DSCENG
						"notas de transferência de Crédito/Débito.",;			//--X6_DESC1
						"las facturas de transferencia a de Credito/Debito.",;	//--X6_DSCSPA1
						"Credit/Debit transference invoices",;					//--X6_DSCENG1
						"",;													//--X6_DESC2
						"",;													//--X6_DSCSPA2
						"",;													//--X6_DSCENG2
						"",;				 								   	//--X6_CONTEUD
						"",;		  										   	//--X6_CONTSPA
						"",;			   									   	//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG


	Case "NFE11R158" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    //--X6_FIL
						"MV_NFORGPU",;											//--X6_VAR
						"L",;														//--X6_TIPO
						"Habilita NFe de remessa nas operações de aquisição",;//--X6_DESCRIC
						"Habilitar Envío en operaciones de adquisición",;	  //--X6_DSCSPA
						"Enables the delivery of NFE acquisitions",;			  //--X6_DSCENG
						"de orgão público, com entrega em outro orgao",;			//--X6_DESC1
						"la agencia pública, entrega en otra agencia pública",;	//--X6_DSCSPA1
						"public organ, delivering in another public organ",;		//--X6_DSCENG1
						"público para o Estado de SP",;								//--X6_DESC2
						"Estado de SP",;												//--X6_DSCSPA2
						"to State SP",;												//--X6_DSCENG2
						".F.",;														//--X6_CONTEUD
						".F.",;														//--X6_CONTSPA
						".F.",;														//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R161" $ cUpdate
  		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_NFSECOM",;												//--X6_VAR
						"C",;															//--X6_TIPO
						"Informe o nome do campo com Data da Competencia ",;		//--X6_DESCRIC
						"Informe o nome do campo com Data da Competencia ",;		//--X6_DSCSPA
						"Informe o nome do campo com Data da Competencia ",;		//--X6_DSCENG
						"da nota na tabela SC5",; 									//--X6_DESC1
						"da nota na tabela SC5",; 									//--X6_DSCSPA1
						"da nota na tabela SC5",; 									//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;											  				//--X6_DSCSPA2
						"",;	   														//--X6_DSCENG2
						'',;				 											//--X6_CONTEUD
						'',;		  													//--X6_CONTSPA
						'',;			   												//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R162" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    		//--X6_FIL
						"MV_NFSEINC",;									   			//--X6_VAR
						"C",;															//--X6_TIPO
						"Informe o nome do campo com Código do município de",;	//--X6_DESCRIC
						"Informe o nome do campo com Código do município de",;	//--X6_DSCSPA
						"Informe o nome do campo com Código do município de",;	//--X6_DSCENG
						"Incidência na tabela SC5",;								//--X6_DESC1
						"Incidência na tabela SC5",;								//--X6_DSCSPA1
						"Incidência na tabela SC5",;								//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"",;				 								   			//--X6_CONTEUD
						"",;		  										   			//--X6_CONTSPA
						"",;			   									   			//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG
	   Case "NFE11R164" $ cUpdate

	   AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    		//--X6_FIL
						"MV_EMAILPT",;									   			//--X6_VAR
						"C",;															//--X6_TIPO
						"Endereço de e-mail do Prestador",;	                 //--X6_DESCRIC
						"Endereço de e-mail do Prestador",;	                 //--X6_DSCSPA
						"Endereço de e-mail do Prestador",;	                 //--X6_DSCENG
						"",;								                        //--X6_DESC1
						"",;								                        //--X6_DSCSPA1
						"",;								                        //--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"",;				 								   			//--X6_CONTEUD
						"",;		  										   			//--X6_CONTSPA
						"",;			   									   			//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R166" $ cUpdate

			   AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						   	//--X6_FIL
						"MV_DEVCFOP",;									   			//--X6_VAR
						"C",;															//--X6_TIPO
						"Para NF Devolução na versão 3.10,permitido informar",; //--X6_DESCRIC
						"Para NF Devolução na versão 3.10,permitido informar",; //--X6_DSCSPA
						"Para NF Devolução na versão 3.10,permitido informar",; //--X6_DSCENG
						"CFOP diferente do Anexo XI.01 da NT 2013.005.v1.03",;  //--X6_DESC1
						"CFOP diferente do Anexo XI.01 da NT 2013.005.v1.03",;  //--X6_DSCSPA1
						"CFOP diferente do Anexo XI.01 da NT 2013.005.v1.03",;  //--X6_DSCENG1
						"para ser gerada tag finnfe igual a 1 (normal).",;		//--X6_DESC2
						"para ser gerada tag finnfe igual a 1 (normal).",;		//--X6_DSCSPA2
						"para ser gerada tag finnfe igual a 1 (normal).",;		//--X6_DSCENG2
						"",;				 								   			//--X6_CONTEUD
						"",;		  										   			//--X6_CONTSPA
						"",;			   									   			//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG


	Case "NFE11R167" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    //--X6_FIL
						"MV_BCHVNFE",;											//--X6_VAR
						"L",;														//--X6_TIPO
						"Para consulta chave NF-e no documento de entrada",;//--X6_DESCRIC
						"Para consulta chave NF-e no documento de entrada",;	 //--X6_DSCSPA
						"Para consulta chave NF-e no documento de entrada",;		  //--X6_DSCENG
						"nao grava chave NF-e quando nao tiver conexao de ",;			//--X6_DESC1
						"nao grava chave NF-e quando nao tiver conexao de ",;	//--X6_DSCSPA1
						"nao grava chave NF-e quando nao tiver conexao de ",;		//--X6_DSCENG1
						"INTERNET(.T.= nao grava, .F.= grava chave)",;					//--X6_DESC2
						"INTERNET(.T.= nao grava, .F.= grava chave)",;					//--X6_DSCSPA2
						"INTERNET(.T.= nao grava, .F.= grava chave)",;					//--X6_DSCENG2
						".F.",;														//--X6_CONTEUD
						".F.",;														//--X6_CONTSPA
						".F.",;														//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

	Case "NFE11R168" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    		//--X6_FIL
						"MV_RETRPS",;													//--X6_VAR
						"L",;															//--X6_TIPO
						"Para utilizar o tamanho do campo da SF2->F2_NFELETR",;	//--X6_DESCRIC
						"Para utilizar o tamanho do campo da SF2->F2_NFELETR",;	//--X6_DSCSPA
						"Para utilizar o tamanho do campo da SF2->F2_NFELETR",;	//--X6_DSCENG
						"ou do SE1->E1_NFELETR. .F. pega da SF2 e .T. da SE1.",;//--X6_DESC1
						"ou do SE1->E1_NFELETR. .F. pega da SF2 e .T. da SE1.",;//--X6_DSCSPA1
						"ou do SE1->E1_NFELETR. .F. pega da SF2 e .T. da SE1.",;//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						".F.",;														//--X6_CONTEUD
						".F.",;														//--X6_CONTSPA
						".F.",;														//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R169" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_REFNFE",;													//--X6_VAR
						"C",;															//--X6_TIPO
						"Informar a lista de CFOP que deve ser utilizado		",;	//--X6_DESCRIC
						"Informar a lista de CFOP que deve ser utilizado 	",;	//--X6_DSCSPA
						"Informar a lista de CFOP que deve ser utilizado 	",;	//--X6_DSCENG
						"para referenciar um documento relacionado na NFE.	",;  //--X6_DESC1
						"para referenciar um documento relacionado na NFE.	",;	//--X6_DSCSPA1
						"para referenciar um documento relacionado na NFE.	",;	//--X6_DSCENG1
						"Informar o CFOP separado por vírgula.					",;	//--X6_DESC2
						"Informar o CFOP separado por vírgula.					",;	//--X6_DSCSPA2
						"Informar o CFOP separado por vírgula.					",;	//--X6_DSCENG2
						"",;															//--X6_CONTEUD
						"",;															//--X6_CONTSPA
						"",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG



		Case "NFE11R171" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_TSSFTPP",;												//--X6_VAR
						"N",;															//--X6_TIPO
						"Informar a porta FTP a ser considerada na		",;		//--X6_DESCRIC
						"Informar a porta FTP a ser considerada na		",;		//--X6_DSCSPA
						"Informar a porta FTP a ser considerada na		",;		//--X6_DSCENG
						"geração do arquivo txt/xml da NFSe.	",;					//--X6_DESC1
						"geração do arquivo txt/xml da NFSe.	",;					//--X6_DSCSPA1
						"geração do arquivo txt/xml da NFSe.	",;					//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"21",;															//--X6_CONTEUD
						"21",;															//--X6_CONTSPA
						"21",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R172" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_DTNFTS",;												//--X6_VAR
						"C",;															//--X6_TIPO
						"Informar '0' para realizar o filtro na transmissão	",;		//--X6_DESCRIC
						"Informar a porta FTP a ser considerada na		",;		//--X6_DSCSPA
						"Informar a porta FTP a ser considerada na		",;		//--X6_DSCENG
						"da NFTS por data de emissão (padrao) ou",;					//--X6_DESC1
						"geração do arquivo txt/xml da NFSe.	",;					//--X6_DSCSPA1
						"geração do arquivo txt/xml da NFSe.	",;					//--X6_DSCENG1
						"'1' por data de entrada.",;								//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"0",;															//--X6_CONTEUD
						"0",;															//--X6_CONTSPA
						"0",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R173" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_XMLOBRA",;													//--X6_VAR
						"C",;															//--X6_TIPO
						"Array que deve conter os nomes dos campos com os d",;			//--X6_DESCRIC
						"Array que deve conter os nomes dos campos com os d",;			//--X6_DSCSPA
						"Array que deve conter os nomes dos campos com os d",;			//--X6_DSCENG
						"ados de endereco da obra.                         ",;			//--X6_DESC1
						"ados de endereco da obra.                         ",;			//--X6_DSCSPA1
						"ados de endereco da obra.                         ",;			//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"{,,,,,,,,,,,,,,}",;												//--X6_CONTEUD
						"{,,,,,,,,,,,,,,}",;												//--X6_CONTSPA
						"{,,,,,,,,,,,,,,}",;												//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

		Case "NFE11R175" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_VEICDCL",;													//--X6_VAR
						"L",;															//--X6_TIPO
						"verifica se utiliza a tabela LBW do template de   ",;			//--X6_DESCRIC
						"verifica se utiliza a tabela LBW do template de   ",;			//--X6_DSCSPA
						"verifica se utiliza a tabela LBW do template de   ",;			//--X6_DSCENG
						"combustiveis.                                     ",;			//--X6_DESC1
						"combustiveis.                                     ",;			//--X6_DSCSPA1
						"combustiveis.                                     ",;			//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						".T.",;															//--X6_CONTEUD
						".T.",;															//--X6_CONTSPA
						".T.",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

	Case "NFE11R176" $ cUpdate

		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						    	    //--X6_FIL
						"MV_NFLEIZF",;											    //--X6_VAR
						"L",;														    //--X6_TIPO
						"Adequação a Portaria Suframa nº 275/2009. 	       ",; //--X6_DESCRIC
						"Adequação a Portaria Suframa nº 275/2009. 	       ",; //--X6_DSCSPA
						"Adequação a Portaria Suframa nº 275/2009. 	       ",; //--X6_DSCENG
						".F. não leva a alteração para o XML.               ",; //--X6_DESC1
						".F. não leva a alteração para o XML.               ",; //--X6_DSCSPA1
						".F. não leva a alteração para o XML.               ",; //--X6_DSCENG1
						".T. leva a alteração para o XML.                   ",; //--X6_DESC2
						".T. leva a alteração para o XML.                   ",;	//--X6_DSCSPA2
						".T. leva a alteração para o XML.                   ",;	//--X6_DSCENG2
						".F.",;														//--X6_CONTEUD
						".F.",;														//--X6_CONTSPA
						".F.",;														//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R177" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_RETNFTS",;													//--X6_VAR
						"L",;															//--X6_TIPO
						"Considerar titulo de retencao de ISS pagos no mes ",;			//--X6_DESCRIC
						"Considerar titulo de retencao de ISS pagos no mes ",;			//--X6_DSCSPA
						"Considerar titulo de retencao de ISS pagos no mes ",;			//--X6_DSCENG
						"da geracao do arquivo                             ",;			//--X6_DESC1
						"da geracao do arquivo                             ",;			//--X6_DSCSPA1
						"da geracao do arquivo                             ",;			//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						".T.",;															//--X6_CONTEUD
						".T.",;															//--X6_CONTSPA
						".T.",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

		Case "NFE11R178" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_NFSEIR",;													//--X6_VAR
						"L",;															//--X6_TIPO
						"Considerar retencao de IR das notas que ainda nao ",;			//--X6_DESCRIC
						"Considerar retencao de IR das notas que ainda nao ",;			//--X6_DSCSPA
						"Considerar retencao de IR das notas que ainda nao ",;			//--X6_DSCENG
						"foram gerados títulos, para não enviar o acumulado",;			//--X6_DESC1
						"foram gerados títulos, para não enviar o acumulado",;			//--X6_DSCSPA1
						"foram gerados títulos, para não enviar o acumulado",;			//--X6_DSCENG1
						"em apenas uma nota.                               ",;			//--X6_DESC2
						"em apenas uma nota.                               ",;			//--X6_DSCSPA2
						"em apenas uma nota.                               ",;			//--X6_DSCENG2
						".F.",;															//--X6_CONTEUD
						".F.",;															//--X6_CONTSPA
						".F.",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

		Case "NFE11R179" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_NFSUSER",;													//--X6_VAR
						"C",;															//--X6_TIPO
						"Define o usuário de acesso do site da prefeitura  ",;			//--X6_DESCRIC
						"Define o usuário de acesso do site da prefeitura  ",;			//--X6_DSCSPA
						"Define o usuário de acesso do site da prefeitura  ",;			//--X6_DSCENG
						"",;															//--X6_DESC1
						"",;															//--X6_DSCSPA1
						"",;															//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"",;															//--X6_CONTEUD
						"",;															//--X6_CONTSPA
						"",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_NFSPASS",;													//--X6_VAR
						"C",;															//--X6_TIPO
						"Define a senha de acesso do site da prefeitura  ",;			//--X6_DESCRIC
						"Define a senha de acesso do site da prefeitura  ",;			//--X6_DSCSPA
						"Define a senha de acesso do site da prefeitura  ",;			//--X6_DSCENG
						"",;															//--X6_DESC1
						"",;															//--X6_DSCSPA1
						"",;															//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"",;															//--X6_CONTEUD
						"",;															//--X6_CONTSPA
						"",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_CHVAUTE",;													//--X6_VAR
						"C",;															//--X6_TIPO
						"Define o codigo imobiliario da empresa          ",;			//--X6_DESCRIC
						"Define o codigo imobiliario da empresa          ",;			//--X6_DSCSPA
						"Define o codigo imobiliario da empresa          ",;			//--X6_DSCENG
						"",;															//--X6_DESC1
						"",;															//--X6_DSCSPA1
						"",;															//--X6_DSCENG1
						"",;															//--X6_DESC2
						"",;															//--X6_DSCSPA2
						"",;															//--X6_DSCENG2
						"",;															//--X6_CONTEUD
						"",;															//--X6_CONTSPA
						"",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

		Case "NFE11R180" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_NFPTER",;													//--X6_VAR
						"L",;															//--X6_TIPO
						"Quando a nota estiver sobre poder de terceiro 	   ",;	//--X6_DESCRIC
						"Quando a nota estiver sobre poder de terceiro 	   ",;	//--X6_DSCSPA
						"Quando a nota estiver sobre poder de terceiro 	   ",;	//--X6_DSCENG
						"coloque .F. para buscar as informações da SB1 e   ",;	//--X6_DESC1
						"coloque .F. para buscar as informações da SB1 e   ",;	//--X6_DSCSPA1
						"coloque .F. para buscar as informações da SB1 e   ",;	//--X6_DSCENG1
						".T. para buscar as informações das tabelas SA5/SA7",;	//--X6_DESC2
						".T. para buscar as informações das tabelas SA5/SA7",;	//--X6_DSCSPA2
						".T. para buscar as informações das tabelas SA5/SA7",;	//--X6_DSCENG2
						".T.",;														//--X6_CONTEUD
						".T.",;														//--X6_CONTSPA
						".T.",;														//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

		Case "NFE11R181" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;									//--X6_FIL
						"MV_MDFEMUN",;													//--X6_VAR
						"N",;															//--X6_TIPO
						"Parâmetro para definir se será carregado automatic",;			//--X6_DESCRIC
						"Parâmetro para definir se será carregado automatic",;			//--X6_DSCSPA
						"Parâmetro para definir se será carregado automatic",;			//--X6_DSCENG
						"amente o código do município: 0-Preench. Manual;  ",;			//--X6_DESC1
						"amente o código do município: 0-Preench. Manual;  ",;			//--X6_DSCSPA1
						"amente o código do município: 0-Preench. Manual;  ",;			//--X6_DSCENG1
						"1-Cliente; 2-Cliente de Entrega                   ",;			//--X6_DESC2
						"1-Cliente; 2-Cliente de Entrega                   ",;			//--X6_DSCSPA2
						"1-Cliente; 2-Cliente de Entrega                   ",;			//--X6_DSCENG2
						"0",;															//--X6_CONTEUD
						"0",;															//--X6_CONTSPA
						"0",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })

		Case "NFE11R183" $ cUpdate

				AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_AUTXML",;													//--X6_VAR
						"C",;															//--X6_TIPO
						"CPF/CNPJ do Escritório de Contabilidade.Será		",;	//--X6_DESCRIC
						"CPF/CNPJ do Escritório de Contabilidade.Será		",;	//--X6_DSCSPA
						"CPF/CNPJ do Escritório de Contabilidade.Será		",;	//--X6_DSCENG
						"considerado em todas as NFe transmitidas.Não		",;  //--X6_DESC1
						"considerado em todas as NFe transmitidas.Não		",;	//--X6_DSCSPA1
						"considerado em todas as NFe transmitidas.Não		",;	//--X6_DSCENG1
						"informar ponto ou barra.Utilizar separador ';'		",;	//--X6_DESC2
						"informar ponto ou barra.Utilizar separador ';'		",;	//--X6_DSCSPA2
						"informar ponto ou barra.Utilizar separador ';'		",;	//--X6_DSCENG2
						"",;															//--X6_CONTEUD
						"",;															//--X6_CONTSPA
						"",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })															//--X6_DEFENG

		Case "NFE11R186" $ cUpdate

	   		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_NFSEDED",;											//--X6_VAR
						"L",;														//--X6_TIPO
						"Será somado o valor do desconto no valor deducao",;	//--X6_DESCRIC
						"Será somado o valor do desconto no valor deducao",;	//--X6_DSCSPA
						"Será somado o valor do desconto no valor deducao",;	//--X6_DSCENG
						"",; 														//--X6_DESC1
						"",;														//--X6_DSCSPA1
						"",;														//--X6_DSCENG1
						"",;														//--X6_DESC2
						"",;														//--X6_DSCSPA2
						"",;														//--X6_DSCENG2
						".T.",;													//--X6_CONTEUD
						".T.",;													//--X6_CONTSPA
						".T.",;													//--X6_CONTENG
						"S",;														//--X6_PROPRI
						"S",;														//--X6_PYME
						"",;														//--X6_VALID
						"",;														//--X6_INIT
						"",;														//--X6_DEFPOR
						"",;														//--X6_DEFSPA
						"" })														//--X6_DEFENG

		Case "NFE11R187" $ cUpdate

			AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_NFSETOT",;											//--X6_VAR
						"L",;														//--X6_TIPO
						"Será somado o valor do desconto no valor total",;	//--X6_DESCRIC
						"Será somado o valor do desconto no valor total",;	//--X6_DSCSPA
						"Será somado o valor do desconto no valor total",;	//--X6_DSCENG
						"",;   													//--X6_DESC1
						"",;														//--X6_DSCSPA1
						"",;														//--X6_DSCENG1
						"",;														//--X6_DESC2
						"",;														//--X6_DSCSPA2
						"",;														//--X6_DSCENG2
						".T.",;													//--X6_CONTEUD
						".T.",;													//--X6_CONTSPA
						".T.",;													//--X6_CONTENG
						"S",;														//--X6_PROPRI
						"S",;														//--X6_PYME
						"",;														//--X6_VALID
						"",;														//--X6_INIT
						"",;														//--X6_DEFPOR
						"",;														//--X6_DEFSPA
						"" })														//--X6_DEFENG
		Case "NFE11R189" $ cUpdate

			AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						        	//--X6_FIL
						"MV_DUPLLIQ",;											//--X6_VAR
						"L",;													//--X6_TIPO
						"Se parametro .T. montará o xml das duplicatas ",;	//--X6_DESCRIC
						"Se parametro .T. montará o xml das duplicatas ",;	//--X6_DSCSPA
						"Se parametro .T. montará o xml das duplicatas ",;	//--X6_DSCENG
						"com o valor liquido da nota se parametro  .F. ",;	//--X6_DESC1
						"com o valor liquido da nota se parametro  .F. ",;	//--X6_DSCSPA1
						"com o valor liquido da nota se parametro  .F. ",;	//--X6_DSCENG1
						"valor total da nota                           ",;	//--X6_DESC2
						"valor total da nota                           ",;	//--X6_DSCSPA2
						"valor total da nota                           ",;	//--X6_DSCENG2
						".F.",;													//--X6_CONTEUD
						".F.",;													//--X6_CONTSPA
						".F.",;													//--X6_CONTENG
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG

		Case "NFE11R190" $ cUpdate

			AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;								//--X6_FIL
						"MV_AUTOEMI",;												//--X6_VAR
						"N",;															//--X6_TIPO
						"Informar o número de dias retroativos a ser consid",;	//--X6_DESCRIC
						"Informar o número de dias retroativos a ser consid",;	//--X6_DSCSPA
						"Informar o número de dias retroativos a ser consid",;	//--X6_DSCENG
						"erado a partir da data-base do sistema para emissã",; 	//--X6_DESC1
						"erado a partir da data-base do sistema para emissã",;	//--X6_DSCSPA1
						"erado a partir da data-base do sistema para emissã",;	//--X6_DSCENG1
						"o automática de notas.",;									//--X6_DESC2
						"o automática de notas.",;			 						//--X6_DSCSPA2
						"o automática de notas.",;									//--X6_DSCENG2
						"5",;															//--X6_CONTEUD
						"5",;															//--X6_CONTSPA
						"5",;															//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })
		Case "NFE11R191" $ cUpdate

			AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_NFEDEST",;												//--X6_VAR
						"L",;															//--X6_TIPO
						"Quando habilitado, considerar Cliente, Cli. Ent. e",;	//--X6_DESCRIC
						"Quando habilitado, considerar Cliente, Cli. Ent. e",;	//--X6_DSCSPA
						"Quando habilitado, considerar Cliente, Cli. Ent. e",;	//--X6_DSCENG
						"Cli. Ret. utilizados, para compor respectivamente",;	//--X6_DESC1
						"Cli. Ret. utilizados, para compor respectivamente",;	//--X6_DSCSPA1
						"Cli. Ret. utilizados, para compor respectivamente",;	//--X6_DSCENG1
						"as tags 'dest', 'entrega' e 'retirada' da NF-e.",;	//--X6_DESC2
						"as tags 'dest', 'entrega' e 'retirada' da NF-e.",;	//--X6_DSCSPA2
						"as tags 'dest', 'entrega' e 'retirada' da NF-e.",;	//--X6_DSCENG2
						".F.",;														//--X6_CONTEUD
						".F.",;														//--X6_CONTSPA
						".F.",;														//--X6_CONTENG
						"S",;															//--X6_PROPRI
						"S",;															//--X6_PYME
						"",;															//--X6_VALID
						"",;															//--X6_INIT
						"",;															//--X6_DEFPOR
						"",;															//--X6_DEFSPA
						"" })



   	EndCase

Return(aSX6)


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSX7
Retorna os dados para atualizacao do SX7 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX7		Array com dados para atualizacao do SX7
@obs
/*/
//----------------------------------------------------------------------
Static Function NFEAtuSX7(cUpdate)

Local aSX7    := {}

/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case
	Case "NFE11R101" $ cUpdate

		dbSelectArea("SX7")
		SX7->(DbSetOrder(1))
		If !SX7->(MsSeek("DA3_FILBAS"))
			aadd(aSX7,{	"DA3_FILBAS",; //Campo
						"001",;				//Sequencia
						"Posicione('SX6',1,M->DA3_FILBAS+'MV_CDRORI','X6_CONTEUD')",;		//Regra
						"DA3_FILBAS",;     	//Campo Dominio
						"P",;              	//Tipo
						"N",;  				//Posiciona?
						"",;				//Alias
						0,;					//Ordem do Indice
						"",;				//Chave
						"S",;				//Proprietario
						""})				//Condicao
		Endif
		If !SX7->(MsSeek("DA4_FILBAS"))
			aadd(aSX7,{	"DA4_FILBAS",; //Campo
						"001",;				//Sequencia
						"Posicione('SX6',1,M->DA4_FILBAS+'MV_CDRORI','X6_CONTEUD')",;		//Regra
						"DA4_FILBAS",;     	//Campo Dominio
						"P",;              	//Tipo
						"N",;  				//Posiciona?
						"",;				//Alias
						0,;					//Ordem do Indice
						"",;				//Chave
						"S",;				//Proprietario
						""})				//Condicao
		Endif
EndCase
*/

Return(aSX7)



//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSXA
Retorna os dados para atualizacao do SXA conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSXA		Array com dados para atualizacao do SXA
@obs
/*/
//----------------------------------------------------------------------
Static Function NFEAtuSXA(cUpdate)

Local aSXA    := {}

/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case
	Case "NFE11R101" $ cUpdate

		SXA->(dbSetOrder(1))

		//Pastas para Cadastro de Endereco de Cliente
		If SXA->(!dbSeek("DUL"+"1"))
			Aadd(aSXA,{"DUL",;		//Alias
				"1",;						//Ordem
				"Cadastrais",;			//Descricao Port.
				"",;						//Descricao Esp.
				"",;						//Descricao Eng.
				"S"})						//Propeitario
		EndIf

		//Pastas para Cadastro do Redespachante
		If SXA->(!dbSeek("DUL"+"2"))
			Aadd(aSXA,{"DUL",;		//Alias
				"2",;						//Ordem
				"Redespachante",;		//Descricao Port.
				"",;						//Descricao Esp.
				"",;						//Descricao Eng.
				"S"})						//Propeitario
		EndIf
EndCase
*/

Return(aSXA)


//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSXB
Retorna os dados para atualizacao do SXB conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSXB		Array com dados para atualizacao do SXB
@obs
/*/
//----------------------------------------------------------------------
Static Function NFEAtuSXB(cUpdate)

Local aSXB := {}

/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case
	Case "NFE11R101" $ cUpdate
		//------------------------------------------------
		// Consulta DD7
		//------------------------------------------------
		aAdd( aSXB, { ;
			'DD7'																	, ; // Alias
			'1'																	, ; // Tipo
			'01'																	, ; // Sequencia
			'RE'																	, ; // Coluna
			'Aeroportos x Regiao'											, ; // Descricao
			'Aeropuerto vs Region'											, ; // Descricao SPA
			'Airports x Region'											, ; // Descricao ENG
			'DD7'																	} ) // Contem

		aAdd( aSXB, { ;
			'DD7'																	, ; // Alias
			'2'																	, ; // Tipo
			'01'																	, ; // Sequencia
			'01'																	, ; // Coluna
			''																		, ; // Descricao
			''																		, ; // Descricao SPA
			''																		, ; // Descricao ENG
			'TmsA320DD7()'														} ) // Contem

		aAdd( aSXB, { ;
			'DD7'																	, ; // Alias
			'5'																	, ; // Tipo
			'01'																	, ; // Sequencia
			''																		, ; // Coluna
			''																		, ; // Descricao
			''																		, ; // Descricao SPA
			''																		, ; // Descricao ENG
			'DD7->DD7_CODAER'													} ) // Contem

*/

Return(aSXB)

//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuSX1
Retorna os dados para atualizacao do SX1 conforme update selecionado.

@author Douglas Parreja
@since 11/02/2014
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX1		Array com dados para atualizacao do SX1
@obs
/*/
//----------------------------------------------------------------------

Static Function NFEAtuSX1(cUpdate)

Local aSX1 := {}

Do Case
	Case "NFE11R155" $ cUpdate

		AAdd( aSX1,	{ "AUTONFE",;								//--X1_GRUPO
						"01",;										//--X1_ORDEM
						"Serie",;									//--X1_PERGUNT
						"",;										//--X1_PERSPA
						"",; 										//--X1_PERENG
						"mv_ch1",;									//--X1_VARIAVL
						"C",; 										//--X1_TIPO
						03,; 										//--X1_TAMANHO
						00,; 										//--X1_DECIMAL
						00,;										//--X1_PRESEL
						"G",;	  									//--X1_GSC
						"",;	   									//--X1_VALID
						"mv_par01",;								//--X1_VAR01
						"",;		  								//--X1_DEF01
						"",;			   							//--X1_DEFSPA
						"",;										//--X1_DEFENG1
						"",;										//--X1_CNT01
						"",;										//--X1_VAR02
						"",;										//--X1_DEF02
						"",;										//--X1_DEFSPA2
						"",;										//--X1_DEFENG2
						"",;										//--X1_CNT02
						"",;										//--X1_VAR03
						"",;										//--X1_DEF03
						"",;										//--X1_DEFSPA3
						"",;										//--X1_DEFENG3
						"",;										//--X1_CNT03
						"",;										//--X1_VAR04
						"",;										//--X1_DEF04
						"",;										//--X1_DEFSP4
						"",;										//--X1_DEFENG4
						"",;										//--X1_CNT04
						"",;										//--X1_VAR05
						"",;										//--X1_DEF05
						"",;										//--X1_DEFSPA5
						"",;										//--X1_DEFENG5
						"",;										//--X1_CNT05
						"",;										//--X1_F3
						"",;										//--X1_PYME
						"",;										//--X1_GRPSXG
						"",;										//--X1_HELP
						"",;										//--X1_PICTURE
						"" })										//--X1_IDFIL

EndCase


Return(aSX1)



//-----------------------------------------------------------------------
/*/{Protheus.doc} NFEAtuHlp
Retorna a atualizacao do Help de campo conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		.T.			Retorno logico padrao.
@obs
/*/
//----------------------------------------------------------------------

Static Function NFEAtuHlp(cUpdate)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do Case
	Case "NFE11R101" $ cUpdate
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ HELPS -> CAMPOS DA TABELA DEK ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PutHelp('',{'Descrever a Inf. Adicionais do Produto.','Este conteudo sera levado para a tag','<infAdprod> do XML da NF-e.'},{''},{''},.T.)
EndCase
*/

Return(.T.)

//-----------------------------------------------------------------------
/*/{Protheus.doc} NFE11R10Des
Retorna a Descricao de todos Updates

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0

@param		cUpdate		Nome do Update que deve ser executado.

@return		aRet		Array com as informaçoes dos UDATES.
@obs
/*/
//----------------------------------------------------------------------
Function NFE11R10Des()

Local aPropCpos	:= {}
Local aRet		:= {}

Local cTab		:= ""
Local cRaizCnpj	:= "56642960" //Tratamento referente a validacao pela raiz do CNPJ das Lojas CEM para que seja disponibilizada a opção NFE10R125 para a criação do campo F3_SERTXT.

Local lRaizCnpj := If(cRaizCnpj == Substr(SM0->M0_CGC,1,8),.T.,.F.)

Local nIndexSX3	:= 0
Local nRecnoSX3	:= 0

aPropCpos	:= getPropSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Numero sequencial conrforme implementado.             ³
//³ aRet[02] - (C) Nome da Function                                      ³
//³ aRet[03] - (C) Descritivo do Update                                  ³
//³ aRet[04] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[05] - (C) Numero do Chamado / Numero do BOPS       +             ³
//³ aRet[06] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA('SX6')

//UPDATE NFE11R101
AAdd( aRet, {"1",'NFE11R101', 'Implementação da Tag InfAdProd',SB5->(FieldPos('B5_DESCNFE')) > 0 , 'Informações adicionais do produto na NFE/DANFE'})

//UPDATE NFE11R102
AAdd( aRet, {"2",'NFE11R102', 'Implementação TOTVS Colaboração',TemSx6("MV_SPEDCOL"), 'Totvs Colaboração - Envio NF-e e NFs-e'})

//UPDATE NFE11R103
AAdd(aRet, {"3", 'NFE11R103', 'Implementação do botão de inutilização',TemSx6('MV_INUTILI'),;
                                                                        'Implementação do botão de inutilização'})

//UPDATE NFE11R104
SX5->(dbSetOrder(1))
AAdd(aRet, {"4", 'NFE11R104', 'Implementação da capa de lote eletrônica -CLe',(	SF2->(FieldPos('F2_CLEOK')) > 0 .And.;
																	SF2->(FieldPos('F2_CHVCLE'))	> 0 .And.;
																	SF2->(FieldPos('F2_IDCLE'))		> 0 .And.;
																	DA3->(FieldPos('DA3_TIPTRA'))	> 0 .And.;
																	SX5->(DBSEEK(SPACE(Len(SX5->X5_FILIAL))+'78'))),;
																	 'Capa de lote eletrônica'})
																	//SX5->(MsSeek(xFilial('SX5')+'78'))), 'Capa de lote eletrônica'})

//UPDATE NFE11R105
AAdd( aRet, {"5",'NFE11R105','Criação de novos parâmetros TOTVS Colaboração',TemSx6("MV_AMBICOL"), 'Totvs Colaboração - Envio NF-e e NFs-e'})

//UPDATE NFE11R106
AAdd(aRet, {"6", 'NFE11R106', 'Implementação da Carta Correção Eletrônica - CCe',(SF2->(FieldPos('F2_EVENFLG')) > 0 .And.;
																					SF2->(FieldPos('F2_IDCCE')) > 0 .And.;
																					SF1->(FieldPos('F1_EVENFLG')) > 0 .And.;
																					SF1->(FieldPos('F1_IDCCE')) > 0) , 'Carta de Correção Eletrônica - CC-e'})

//UPDATE NFE11R107
AAdd(aRet, {"7", 'NFE11R107', 'Criação do parâmetro para consultar a chave da NFE/CTE na Sefaz',TemSx6("MV_CHVNFE"),;
                                                                                            'Consulta chave da NFe na Sefaz'})

//UPDATE NFE11R108
AAdd(aRet, {"8", 'NFE11R108', 'Criação do parâmetro para indicar a utilização do Id Hexadecimal - TOKEN',TemSx6('MV_A3IDHEX'),;
                                                                                            			'Homologação Certificado A3 - TOKEN(PRONOVA)'})

//UPDATE NFE11R109
AAdd(aRet, {"9", 'NFE11R109', 'Criação do campo CC2_CDSIAF na tabela CC2', CC2->(FieldPos('CC2_CDSIAF') > 0), 'Criação do campo CC2_CDSIAF'})

//UPDATE NFE11R110
AAdd(aRet, {"10", 'NFE11R110', 'Criação do parâmetro para a utilização do XML único de NFS-e para o TSS.',TemSx6('MV_NFSEMOD'),;
																											 'XML único de NFS-e'})

//UPDATE NFE11R111
AAdd(aRet, {"11", 'NFE11R111', 'Criação do parametro Art 186 do RICMS de São Paulo ',TemSx6('MV_ART186'),;
                                                                                    'Art 186 do RICMS de São Paulo'})

//UPDATE NFE11R112
AAdd(aRet, {"12", 'NFE11R112', 'Criação do parâmetro para destacar ou não o IPI no Danfe em notas de entrada de devolução',TemSx6('MV_EIPIDEV'),;
                                                                                            'IPI - nota de entrada de devolução'})
//UPDATE NFE11R113
AAdd(aRet, {"13", 'NFE11R113', 'Implementação do Registro de saida Eletrônico',(	SF2->(FieldPos('F2_FLAGRGS'))	> 0 .And.;
																					SF2->(FieldPos('F2_IDRGS'	))	> 0 .And.;
																					SF2->(FieldPos('F2_CODRGS'	))	> 0 .And.;
																					SF1->(FieldPos('F1_FLAGRGS'	))	> 0 .And.;
																					SF1->(FieldPos('F1_IDRGS'	))	> 0 .And.;
																					SF1->(FieldPos('F1_CODRGS'	))	> 0) ,'Registro de saida Eletrônico -'})
//UPDATE NFE11R114
AAdd(aRet, {"14", 'NFE11R114', 'Criação de campos para gravar a data e hora de autorização da NFe',(SF2->(FieldPos('F2_DAUTNFE')) > 0 .And.;
																					SF2->(FieldPos('F2_HAUTNFE')) > 0 .And. SF1->(FieldPos('F1_HAUTNFE')) > 0 .And.;
																					SF1->(FieldPos('F1_DAUTNFE')) > 0) , 'Data e Hora de Autorização da NFe'})
//UPDATE NFE11R115
AAdd(aRet, {"15",'NFE11R115', 'Criação do parâmetro para cadastrar o município que enviará Nota Fiscal do Tomador de Serviço ',TemSx6('MV_NFTOMSE'),;
								                                                                                            'Envio de Nota Fiscal do Tomador de Serviço (NFTS)'})
//UPDATE NFE11R116
AAdd(aRet, {"16", 'NFE11R116', 'Criação de campo Código Art para Construçao Civil para Notas de Serviço',;
																					(AF8->(FieldPos('AF8_ART')) > 0), 'Criação do Campo Código Art'})

//UPDATE NFE11R117
AAdd(aRet, {"17", 'NFE11R117', 'Criação do parâmetro para definir se o envio de e-mails na rotina SPED utilizará conexão segura (TLS).',TemSx6('MV_RELTLS'),;
                                                                                    'Define se o envio de e-mails na rotina SPED utilizará conexão segura TLS'})

//UPDATE NFE11R118
AAdd(aRet, {"18",'NFE11R118', 'Informar os campos da Tabela SC5 que serão utilizados para os dados da prestação do serviço: logradouro,número,complemento,bairro,cep',TemSx6('MV_ENDPRES'),;
																								'TVGBVG_DT_NFSE_PARAMETRO_MV_ENDPRES'})

//UPDATE NFE11R119
AAdd(aRet, {"19",'NFE11R119', 'Habilita a tela para selecionar o codigo de cancelamento da NFSe em determinados municípios',TemSx6('MV_CODCANC'),;
                                                                                            'NFSe - Seleção do Código de Cancelamento'})
//UPDATE NFE11R120
AAdd(aRet, {"20", 'NFE11R120', 'Implementação do Job Nfse',(SF3->(FieldPos('F3_CODRET'))	> 0 .And.;
															SF3->(FieldPos('F3_DESCRET'	))	> 0) ,'NFSe - Campos de controle para transmissão automática dos RPS para o TSS'})

//UPDATE NFE11R121
AAdd(aRet, {"21",'NFE11R121', 'Habilita a impressão no DANFE com o Valor da Base de Calculo do Icms e o Valor do Icms quando Optante pelo Simples Nacional',TemSx6('MV_IMPSIMP'),;
                                                                                            'Danfe - Impressão do vBc e vIcms quando Optante do Simples Nacional'})

//UPDATE NFE11R122
cTab:= Posicione('SX2',1,'C00','X2_ARQUIVO')
AAdd(aRet, {"22",'NFE11R122', 'Criação da tabela C00 - Manifesto do Destinatário',Iif (!Empty(cTab),.T.,.F.),'Manifesto do Destinatário'})

//UPDATE NFE11R123
AAdd(aRet, {"23",'NFE11R123', 'Define quais CFOPs de Remessa para entrega Futura terão tratamento para que o valor de IPI seja considerado como Outras Despesas Acessórias.',TemSx6('MV_CFOPREM'),;
                                                                                          	'CFOPs de Remessa para entrega Futura que terão tratamento para que o valor de IPI seja considerado como Outras Despesas Acessórias'})
//UPDATE NFE11R124
AAdd(aRet, {"24", 'NFE11R124', 'Criação de Campo - A1_OUTRMUN na tabela SA1 para que seja informado o Cod. de município quando a prefeitura não utlizar a tabela do IBGE ou SIAFI. ',;
																							(SA1->(FieldPos('A1_OUTRMUN')) > 0), 'Criação do Campo Cod. Outros Municipios'})

//UPDATE NFE11R125
nIndexSX3	:= SX3->( indexOrd() )
nRecnoSX3	:= SX3->( recno() )
SX3->( dbSetOrder( 2 ) )
SX3->( dbSeek( "E1_NFELETR" ) )
aAdd( aRet, { "25", 'NFE11R125', 'Atualização do campo E1_NFELETR para o tamanho de 15 posições.', ( tamSx3( "E1_NFELETR" )[1] >= 9 .and. SX3->X3_RESERV == aPropCpos[4][2][2] ), 'Atualiza o campo E1_NFELETR para que seu tamanho seja de 9 caracteres.' } )
SX3->( dbSetOrder( nIndexSX3 ) )
SX3->( dbGoTo( nRecnoSX3 ) )

//UPDATE NFE11R126
AAdd(aRet, {"26", 'NFE11R126', 'Criação do parâmetro para definir se a descrição do serviço será composta pela tabela 60 e a discriminação do serviço será composta pelo pedido de vendas.',TemSx6('MV_NFEDESC'),;
                                                                                            'Define se a descrição do serviço será composta pela tabela 60 e a discriminação do serviço será composta pelo pedido de vendas.'})

//UPDATE NFE11R127
If lRaizCnpj
	AAdd(aRet, {"27", 'NFE11R127', 'Criação do Campo F3_SERTXT na tabela SF3 para que seja gravada a serie informada no TXT quando houver duplicidade de numeração.',(SF3->(FieldPos('F3_SERTXT'))	> 0) ,;
																								'Criação do Campo F3_SERTXT na tabela SF3 para que seja gravada a serie informada no TXT'})
EndIf

//UPDATE NFE11R128
AAdd(aRet, {"28", 'NFE11R128', 'Criação do parâmetro MV_IMPRET utilizado para informar se será destacado os valores dos impostos retidos(PIS/COFINS - CSLL - INSS - IR) no quadro de informações complementares da NF.',TemSx6('MV_IMPRET'),;
                                                                                            'Define se serão destacados os valores dos impostos retidos(PIS/COFINS - CSLL - INSS - IR) no quadro de informações complementares da NF. '})
//UPDATE NFE11R129
AAdd(aRet, {"29", 'NFE11R129', 'Criação do parâmetro MV_DPISCOF para informa os Valores de Pis e Cofins no Danfe',TemSx6('MV_DPISCOF'),;
                                                                                            'Define se serão impresso nas Informações complementares do DANFE os Valores de Pis e Cofins'})

//UPDATE NFE11R130
AAdd(aRet, {"30", 'NFE11R130', 'Criação do parâmetro MV_NFECAEV para ativar e/ou desativar o Cancelamento da NF-e como Evento',TemSx6('MV_NFECAEV'),;
                                                                                            'Cancelamento da NF-e como Evento'})

//UPDATE NFE11R131
AAdd(aRet, {"31", 'NFE11R131', 'Criação do campo F4_MSGLT na TES para que seja informada se a número do Lote e a mensagem referente a este lote informado no campo B5_DESCNFE serão apresentados ou não como informação complementar do produto.',(SF4->(FieldPos('F4_MSGLT'))	> 0) ,;
																								'Criação do campo F4_MSGLT na tabela SF4 para que seja possível informar o número do lote e mensagem deste lote como inf. adicionais do produto.'})


//UPDATE NFE11R132
AAdd(aRet, {"32", 'NFE11R132', 'Criação do parâmetro MV_NFSEPCC para considerar os valores de retenção de PCC do titulo principal na NFSE',TemSx6('MV_NFSEPCC'),;
                                                                                            	'NFSe - Considerar os valores de retenção de PCC do titulo principal'})

//UPDATE NFE11R133
AAdd(aRet, {"33", 'NFE11R133', 'Criação dos parâmetros MV_NFSOBRA utilizado para informar os campos do documento de entrada que será informado o Código de Obra e o Cód. Anotação de Responsabilidade Técnica para NFTS',TemSx6('MV_NFSOBRA'),;
                                                                                            	'NFTS - Tratamento para informar Cód. da Obra e Cód. ART'})

//UPDATE NFE11R134
	AAdd(aRet, {"34", 'NFE11R134', 'Criação do Campo A1_TPNFSE na tabela SA1 para que seja gravado o tipo de pessoa em que o cliente se enquadra.',(SA1->(FieldPos('A1_TPNFSE'))	> 0) ,;
																								'Criação do Campo A1_TPNFSE na tabela SA1 para que seja gravado o tipo de pessoa'})

//UPDATE NFE11R135
AAdd(aRet, {"35", 'NFE11R135', 'Criação do parâmetro para destacar o IPI na tag vOutro ou tag vIPI no Xml/Danfe em notas de saida de retorno do tipo Beneficiamento',TemSx6('MV_IPIBENE'),;
								                                                                                            'Destaque do IPI em NFe de saída de retorno do tipo Beneficiamento'})

//UPDATE NFE11R136
AAdd(aRet, {"36", 'NFE11R136', 'Criação do parâmetro para destacar o valor unitário comercial e valor unitário tributável nas informações complementares do Danfe',TemSx6('MV_VTRICOM'),;
								                                                                                            'Impressão do conteúdo das tags vUnCom e vUnTrib no Danfe'})

//UPDATE NFE11R137
AAdd(aRet, {"37", 'NFE11R137', 'Criação de campos na tabela SBZ para utilização de Cad. de Prod. compartilhado',;
																							(SBZ->(FieldPos('BZ_TRIBMUN')) > 0) .And. ;
																							(SBZ->(FieldPos('BZ_CNAE')) > 0), 'NFS-E - Utilizar SBZ para informações do Serviço'})

//UPDATE NFE11R138
AAdd(aRet, {"38", 'NFE11R138', 'Criação do parâmetro MV_TITNFTS e campos E2_FIMP, E2_NFELETR e FIM_CDTRIB para envio dos dados da NFTS sem Documento Fiscal - Recibos',;
																							(SE2->(FieldPos('E2_FIMP')) > 0) .And. (SE2->(FieldPos('E2_NFELETR')) > 0) .And. (FIM->(FieldPos('FIM_CDTRIB')) > 0) .And. ;
																							TemSx6('MV_TITNFTS'),;
																							'NFTS - Considerar recibos na geração do arquivo.'})

//UPDATE NFE11R139
AAdd(aRet, {"39", 'NFE11R139', 'Criação do parâmetro para campo de dados adicionais na NFSe superior a 250 caracteres',TemSx6("MV_CMPUSR"),;
								                                                                                            'Campo da SC5 com informações de dados complementares superior a 250 chars'})

//UPDATE NFE11R140
AAdd(aRet, {"40", 'NFE11R140', 'Criação do parâmetro MV_DIDANFE para destacar os dados da DI (Declaração de Importação) nas informações complementares do Danfe ',TemSx6('MV_DIDANFE'),;
								                                                                                            'Impressão dos dados da DI (Declaração de Importação) no Danfe'})


//UPDATE NFE11R141
AAdd(aRet, {"41", 'NFE11R141', 'Criação de campos para alimentar as tags xPed e nItemPed em notas de saída',(SC6->(FieldPos('C6_ITEMPC')) > 0) .And. (SC6->(FieldPos('C6_NUMPCOM')) > 0),'Tags xPed e nItemPed na NF-e de saída.'})



//UPDATE NFE11R142
AAdd(aRet, {"42", 'NFE11R142', 'Criação do parâmetro MV_FCIDANF para destacar os dados da FCI (Ficha de Conteúdo de Importação) nas informações complementares do Danfe ',TemSx6('MV_FCIDANF'),;
								                                                                                            'FCI na Nota Fiscal Eletrônica'})
//UPDATE NFE11R143
AAdd(aRet, {"43", 'NFE11R143', 'Criação do campo A1_IENCONT para que seja possível informar se a Inscrição do Destinatário não contribuinte do ICMS será destacada no XML. ',(SA1->(FieldPos('A1_IENCONT'))	> 0) ,;
																																	'NF-e - Destacar IE destinatário não Contribuinte do ICMS.'})

//UPDATE NFE11R144
AAdd(aRet, {"44", 'NFE11R144', 'Criação do campo B5_PROTCON para que seja possível informar o número do Protocolo ou Convênio do ICMS de acordo com o produto apresentado na Nota.',(SB5->(FieldPos('B5_PROTCON'))	> 0) ,;
																																	'NF-e - Informar número do Protocolo ou Convênio do ICMS a ser apresentado no Danfe.'})

//UPDATE NFE11R145
AAdd(aRet, {"45", 'NFE11R145', 'Criação do parâmetro MV_STMEDIA onde define se o cálculo do ICMS ST e da Base do ICMS ST cobrado anteriormente será realizado pela média.',TemSx6('MV_STMEDIA'),;
								                                                                                            'Calculo Média Base e do valor do ICMS Substituido.'})


//UPDATE NFE11R146
AAdd(aRet, {"46", 'NFE11R146', 'Criação do parâmetro MV_CANCEXT onde define a quantidade de dias para transmissão do Cancelamento Extemporâneo.',;
																							TemSx6('MV_CANCEXT'),;
								                                                            'Dias para transmissão de Cancelamento Extemporâneo.'})

//UPDATE NFE11R147
AAdd(aRet, {"47", 'NFE11R147', 'Criação do parâmetro MV_FNTCTRB onde deve-se informar a fonte das cargas tributárias, caso a fonte seja o próprio cliente.',;
																							TemSx6('MV_FNTCTRB'),;
								                                                            'Fonte das cargas tributárias.'})

//UPDATE NFE11R148
AAdd(aRet, {"48", 'NFE11R148', 'Criação do parâmetro MV_MSGTRIB que define onde a mensagem referente aos tributos da Lei 12.741/12 será impresso no Danfe.',;
																							TemSx6('MV_MSGTRIB'),;
								                                                            'Definição impressão da mensagem cargas tributárias.'})

//UPDATE NFE11R149
AAdd(aRet, {"49", 'NFE11R149', 'Criação do parâmetro MV_ENVCDGE que define se será utilizado o codigo do Gestão de Empresas para criação da entidade no TSS',;
																							TemSx6('MV_ENVCDGE'),;
								                                                            'Codigo Gestão de Empresas na entidade do TSS.'})

//UPDATE NFE11R150
AAdd(aRet, {"50", 'NFE11R150', 'Criação do parâmetro MV_CRGTRIB que define se deverá ser apresentada a mensagem da Carga Tributária - Lei da Transparência para NFSe.',;
																							TemSx6('MV_CRGTRIB'),;
								                                                            'Carga Tributária - NFS-e.'})

//UPDATE NFE11R151
AAdd(aRet, {"51", 'NFE11R151', 'Criação do parâmetro MV_IMPFECP que define se deverá ser apresentada a mensagem sobre o FECP - Lei Complementar Nº 111/2001.',;
																							TemSx6('MV_IMPFECP'),;
								                                                            'Informação sobre FECP no DANFE'})

//UPDATE NFE11R152
AAdd(aRet, {"52", 'NFE11R152', 'Criação do parâmetro MV_HVERAO que define se o local fisico do servidor está em Horário de Verão.',;
																							TemSx6('MV_HVERAO'),;
								                                                            'Local onde o servidor está fisicamente'})

//UPDATE NFE11R153
cTab:= Posicione('SX2',1,'C0P','X2_ARQUIVO')
AAdd(aRet, {"53",'NFE11R153', 'Criação da tabela C0P - tabela de AIDF para RPS',Iif (!Empty(cTab),.T.,.F.),'Implementação da Tabela AIDF',;
								                                                            'Local onde o servidor está fisicamente'})

//UPDATE NFE11R154
AAdd(aRet, {"54", 'NFE11R154', 'Criação do parâmetro MV_ICMDEVO que define se será gravado no XML o valor e base de ICMS para nf de devolução.',;
																							TemSx6('MV_ICMDEVO'),;
								                                                            'Informa se no XML será gravado Base de Calculo e Valor do ICMS'})


//UPDATE NFE11R155
AAdd(aRet, {"55", 'NFE11R155','Criação do pergunte "Série" a ser transmitido pelo AutoNfe (Via Schedule)' ,;
																						 If(SX1->(DBSEEK('AUTONFE')),.T.,.F.),;
																						 	'Série da NF-e a ser transmitida via Rotina Automática'})

//UPDATE NFE11R156
AAdd(aRet, {"56", 'NFE11R156', 'Criação do parâmetro MV_CFOPTRA, que define quais os CFOP´S que serão utilizados nas notas de transferência de Crédito/Débito.',;
																							TemSx6('MV_CFOPTRA'),;
								                                                            'Monta a Nota com o Tipo NFE de Ajuste de débito/crédito'})


//UPDATE NFE11R157
cTab:= Posicione('SX2',1,'CC0','X2_ARQUIVO')
AAdd(aRet, {"57",'NFE11R157', 'Criação da tabela CC0 - MDFe para NFe',Iif (!Empty(cTab),.T.,.F.),'Manifesto Eletrônico de Documentos Fiscais - MDFe'})

//UPDATE NFE11R158
AAdd(aRet, {"58", 'NFE11R158', 'Criação do campo na tabela SC5 para informar a Nota de Empenho e parâmetro para habilitar NFe de remessa nas operações de aquisição de orgão público para outro orgao público no Estado de SP',;
																	  (SC5->(FieldPos('C5_NTEMPEN')) > 0) .And. ;
																	  TemSx6('MV_NFORGPU'),;
																	  'NF-e - Venda para Orgão Público - RICMS/SP.'})

//UPDATE NFE11R159
nIndexSX3	:= SX3->( indexOrd() )
nRecnoSX3	:= SX3->( recno() )
SX3->( dbSetOrder( 2 ) )
AAdd(aRet, {"59", 'NFE11R159', 'Criação do campo C5_TIPOBRA para que seja possível informar o Tipo da Obra que será destacada no XML. ',SX3->( dbSeek( "C5_TIPOBRA" ) ) ,;
																												'NFS-e - Destacar Tipo de Obra destinatário.'})
SX3->( dbSetOrder( nIndexSX3 ) )
SX3->( dbGoTo( nRecnoSX3 ) )

//UPDATE NFE11R160
AAdd(aRet, {"60", 'NFE11R160', 'Implementações da NF-e versão 3.10',(SC5->(FieldPos('C5_INDPRES'))	> 0) ,'NF-e - Implementações da versão 3.10.'})

//UPDATE NFE11R161
AAdd( aRet, {"61",'NFE11R161', 'Criação do parâmetro MV_NFSECOM que aponta qual campo da SC5 contém a data de Competência da NFS-e.',;
																		TemSx6('MV_NFSECOM'),;
																		'Criação do Parametro MV_NFSECOM para a Tag de Competência '})

//UPDATE NFE11R162
AAdd( aRet, {"62",'NFE11R162', 'Criação do parâmetro MV_NFSEINC que aponta qual campo da SC5 que contém o Código do município de Incidência da NFS-e.',;
																		TemSx6('MV_NFSEINC'),;
																		'Criação do Parametro MV_NFSEINC para a Tag de Incidência '})

//UPDATE NFE11R163
AAdd( aRet, {"63",'NFE11R163', 'Criação do campo F4_NATOPNF para permitir informar a Natureza da Operação conforme legislação do município de Incidência da NFS-e.',(SF4->(FieldPos("F4_NATOPNF"))>0), 'NFS-e - Natureza da Operação'})


//UPDATE NFE11R164
AAdd( aRet, {"64",'NFE11R164', 'Criação do parâmetro MV_EMAILPT para informar o endereço de e-mail do Prestador.',;
																		TemSx6('MV_EMAILPT'),;
																		'Criação do parâmetro MV_EMAILPT para informar o endereço de e-mail do Prestador'})

//UPDATE NFE11R165

AAdd(aRet, {"65", 'NFE11R165', 'Update para utilização dos documentos de entrada na rotina de MDFE.',(	SF1->(FieldPos('F1_VEICUL1'))	> 0 .And.;
																					SF1->(FieldPos('F1_VEICUL2'	))	> 0 .And.;
																					SF1->(FieldPos('F1_VEICUL3'	))	> 0 .And.;
																					SF1->(FieldPos('F1_SERMDF'	))	> 0 .And.;
																					SF1->(FieldPos('F1_NUMMDF'	))	> 0 .And.;
																					IIf( AliasIndic("CC0"), CC0->(FieldPos('CC0_TPNF')) > 0, .T.)) ,'Update para utilização dos documentos de entrada na rotina de MDFE.'})
//UPDATE NFE11R166
AAdd( aRet, {"66",'NFE11R166', 'Criação do parâmetro MV_DEVCFOP para NF Devoluçao na versao 3.10, permitido informar CFOP diferente do Anexo XI.01 da NT 2013.005.v1.03 para ser gerada tag finnfe igual a 1 (normal).',;
																					TemSx6('MV_DEVCFOP'),;
																					'NF-e 3.10 - Nota de Devolução'})

//UPDATE NFE11R167
AAdd( aRet, {"67",'NFE11R167', 'Criação do parâmetro MV_BCHVNFE para não gravar chave de consulta NF-e no documento de entrada quando retornar erro devido a falta de conexão na INTERNET.',;
																					TemSx6('MV_BCHVNFE'),;
																					'Consulta chave NF-e documento de entrada'})

//UPDATE NFE11R168
AAdd(aRet, {"68", 'NFE11R168', 'Criação do parâmetro MV_RETRPS para gravar o número da NFS-e que a prefeitura retorna',TemSx6('MV_RETRPS'),;
                                                                          'Grava o número da NFS-e que foi gerado pela Prefeitura'})

//UPDATE NFE11R169                                                                         //UPDATE NFE11R168
AAdd(aRet, {"69", 'NFE11R169', 'Criação do parâmetro MV_REFNFE para gravar a lista de CFOP utilizado para referenciar um documento relacionado na NFE.',TemSx6('MV_REFNFE'),;
                                                                          'NF-e - Parâmetro para nota referenciada'})


//UPDATE NFE11R170
nIndexSX3	:= SX3->( indexOrd() )
nRecnoSX3	:= SX3->( recno() )
SX3->( dbSetOrder( 2 ) )
AAdd(aRet, {"70", 'NFE11R170', 'Criação do campo DY3_INFCPL para verificar se utiliza a descrição como informações complementares da NFE. TAG <infCpl>.',SX3->( dbSeek( "DY3_INFCPL" ) ) ,;
                                                                          'Utiliza a descrição como informações complementares da NFE. TAG <infCpl>'})
SX3->( dbSetOrder( nIndexSX3 ) )
SX3->( dbGoTo( nRecnoSX3 ) )

//UPDATE NFE11R171
AAdd(aRet, {"71", 'NFE11R171', 'Criação do parâmetro MV_TSSFTPP para informar a porta FTP a ser considerada na geração do arquivo txt/xml da NFSe.',TemSx6('MV_TSSFTPP'),;
                                                                          'NFS-e - Porta FTP para geração de txt/xml'})


//UPDATE NFE11R172
AAdd(aRet, {"72", 'NFE11R172', 'Criação do parâmetro MV_DTNFTS para informar se o filtro da transmissão da NFTS será por data de emissão ou data de entrada.',TemSx6('MV_DTNFTS'),;
                                                                          'NFTS - Parâmetro para realizar o filtro por Data de Emissão ou Entrada'})

//UPDATE NFE11R173
AAdd(aRet, {"73", 'NFE11R173', 'Criação do parâmetro MV_XMLOBRA para informar os campos customizados que serão utilizados para informar os dados da obra.',TemSx6('MV_XMLOBRA'),;
                                                                          'Utilizado para informar os campos para os dados da obra'})
//UPDATE NFE11R174
AAdd(aRet, {"74", 'NFE11R174', 'Update para utilização dos dados do intermediário da nota de serviço.',(	SC5->(FieldPos('C5_CLIINT'))> 0 .And.;
	 																				SC5->(FieldPos('C5_CGCINT'	))	> 0 .And.;
	 																				SC5->(FieldPos('C5_IMINT'	))	> 0 ) ,;
	 																				'Update para utilização dos dados do intermediário da nota de serviço.'})
//UPDATE NFE11R175
AAdd(aRet, {"75", 'NFE11R175', 'Criação do parâmetro MV_VEICDCL para informar se utiliza a tabela LBW(Veículos) para clientes que utilizam template de combustíveis.',TemSx6('MV_VEICDCL'),;
                                                                          'Utilizado para informar se utiliza a tabela LBW para template de combustiveis'})

//UPDATE NFE11R176
AAdd(aRet, {"76", 'NFE11R176', 'Criação do parâmetro MV_NFLEIZF adequação a Portaria Suframa nº 275/2009 para Pis e Cofins',TemSx6('MV_NFLEIZF'),;
                                                                          'Adequação a portaria suframa nº 275/2009 para Pis e Cofins'})

//UPDATE NFE11R177
AAdd(aRet, {"77", 'NFE11R177', 'Criação do parâmetro MV_RETNFTS para informar se considerar titulo de retencao de ISS pagos no mes da geracao do arquivo.',TemSx6('MV_RETNFTS'),;
                                                                          'Utilizado para informar se considerar titulo de retencao de ISS pagos no mes da geracao do arquivo.'})

//UPDATE NFE11R178
AAdd(aRet, {"78", 'NFE11R178', 'Criação do parâmetro MV_NFSEIR para considerar retencao de IR das notas que ainda nao foram gerados títulos, para não enviar o acumulado em apenas uma nota.',TemSx6('MV_NFSEIR'),;
                                                                          'Utilizado para considerar retencao de IR das notas que ainda nao foram gerados títulos, para não enviar o acumulado em apenas uma nota.'})

//UPDATE NFE11R179
AAdd(aRet, {"79", 'NFE11R179', 'Criação do parâmetro MV_NFSUSER, MV_NFSPASS, MV_CHVAUTE que definem os dados de acesso ao site da prefeitura.',;
																			TemSx6('MV_NFSUSER').AND.;
																			TemSx6('MV_NFSPASS').AND.;
																			TemSx6('MV_CHVAUTE'),;
                                                                          'Definem os dados de acesso ao siste da prefeitura.'})

//UPDATE NFE11R180
AAdd(aRet, {"80", 'NFE11R180', 'Criação do parâmetro MV_NFPTER para informar qual cadastro de produto utilizar quando a nota estiver em poder de terceiros.',TemSx6('MV_NFPTER'),;
                                                                          'TSCTH4_DT_Criação_parâmetro_MV_NFPTER.'})

//UPDATE NFE11R181
AAdd(aRet, {"81", 'NFE11R181', 'Criação do parâmetro MV_MDFEMUN para trazer o código de município do cliente/cliente de entrega já preenchidos.',TemSx6('MV_MDFEMUN'),;
                                                                          'Utilizado para informar se trará o código do município do cliente/cliente de entrega já preenchidos'})

//UPDATE NFE11R182
AAdd( aRet, {"82",'NFE11R182', 'Criação do campo A2_CONTRIB para adequar o sistema a Nota Técnica 2015/003',(SA2->(FieldPos("A2_CONTRIB"))>0), 'TDYBQG_DT_NFE_Campos_D2_CONTRIB_NT_2015_003'})

//UPDATE NFE11R183
AAdd(aRet, {"83", 'NFE11R183', 'Criação do parâmetro MV_AUTXML para informar o CPF/CNPJ do Escritório de Contabilidade em todas as NFe transmitidas',TemSx6('MV_AUTXML'),;
                                                                          'TTXZLW_DT_NFe_PARAMETRO_MV_AUTXML_CPF_CNPJ_TAG_AUTXML'})
//UPDATE NFE11R184
nIndexSX3	:= SX3->( indexOrd() )
nRecnoSX3	:= SX3->( recno() )
SX3->( dbSetOrder( 2 ) )
SX3->( dbSeek( "C00_IEEMIT" ) )
aAdd( aRet, { "84", 'NFE11R184', 'Atualização do campo C00_IEEMIT para o tamanho de 18 posições.',iif ( SX3->(dbSeek("C00_IEEMIT")),tamSx3("C00_IEEMIT")[1]>= 18, .F. ), 'Atualiza o campo C00_IEEMIT para que seu tamanho seja de 18 caracteres.' } )
SX3->( dbSetOrder( nIndexSX3 ) )
SX3->( dbGoTo( nRecnoSX3 ) )

//UPDATE NFE11R185
AAdd( aRet, {"85",'NFE11R185', 'Criação dos campos para identificação do cliente de Retirada no Pedido de Venda e Nota fiscal de Saida',( SC5->(FieldPos( "C5_CLIRET"  ))>0  .And.;
																																		   SC5->(FieldPos( "C5_LOJARET" ))>0 .And.;
																																		   SF2->(FieldPos( "F2_CLIRET"  ))>0  .And.;
																																		   SF2->(FieldPos( "F2_LOJARET" ))>0  ), 'TUID30_DT_NFE_Cliente_de_Retirada'})

//UPDATE NFE11R186
AAdd(aRet, {"86", 'NFE11R186', 'Criação do parâmetro MV_NFSEDED para informar se o desconto soma no valor de dedução',TemSx6('MV_NFSEDED'),;
                                                                          'TVRLDL_DT_Criação_parâmetro_MV_NFSEDED'})
//UPDATE NFE11R187
AAdd(aRet, {"87", 'NFE11R187', 'Criação do parâmetro MV_NFSETOT para informar se o desconto soma no valor total',TemSx6('MV_NFSETOT'),;
                                                                          'TVRYIH_DT_Criação_parâmetro_MV_NFSETOT'})

//UPDATE NFE11R188
nIndexSX3	:= SX3->( indexOrd() )
nRecnoSX3	:= SX3->( recno() )
SX3->( dbSetOrder( 2 ) )
SX3->( dbSeek( "F3_NFELETR" ) )
aAdd( aRet, { "88", 'NFE11R188', 'Atualização do campo F1_NFELETR,F2_NFELETR,F3_NFELETR para o tamanho de 15 posições.', ( tamSx3( "F1_NFELETR" )[1] >= 15) .And.;
																																		  ( tamSx3( "F2_NFELETR" )[1] >= 15) .And.;
																																		  ( tamSx3( "F3_NFELETR" )[1] >= 15) , 'Atualiza o campo F1_NFELETR,F2_NFELETR,F3_NFELETR para que seu tamanho seja de 15 caracteres.' } )
SX3->( dbSetOrder( nIndexSX3 ) )
SX3->( dbGoTo( nRecnoSX3 ) )

SX6->(DbSetOrder(1))
//UPDATE NFE11R189
AAdd(aRet, {"89", 'NFE11R189', 'Criação do parâmetro MV_DUPLLIQ para montar o xml da(s) duplicata(s) com o valor liquido da nota',TemSx6("MV_DUPLLIQ")/* T = Executado/F = Pendente */,;
                                                                          'Parâmetro_MV_DUPLLIQ_para_montar_o_xml_da(s)_duplicata(s)_com_o_valor_liquido_da_nota'})

//UPDATE NFE11R190
AAdd(aRet, {"90", 'NFE11R190', 'Criação do parâmetro MV_AUTOEMI para informar o número de dias retroativos a ser considerado',IIf(SX6->(DBSEEK(SPACE(LEN(CFILANT))+'MV_AUTOEMI')),.T.,;
                                                                          If(SX6->(DBSEEK(CFILANT+'MV_AUTOEMI')),.T.,.F.)),;
                                                                          'MSERV-5969_DT_Criação_parâmetro_MV_AUTOEMI'})
//UPDATE NFE11R191
AAdd(aRet, {"91", 'NFE11R191', 'Criação do parâmetro MV_NFEDEST para considerar o Cliente, Cli. Entrega e Cli. Retirada utilizados, para compor as tags "dest", "entrega" e "retirada" no XML da NF-e',IIf(SX6->(DBSEEK(SPACE(LEN(CFILANT))+'MV_NFEDEST')),.T.,;
                                                                          If(SX6->(DBSEEK(CFILANT+'MV_NFEDEST')),.T.,.F.)),;
                                                                          'MSERV-12522_DT_NFE_CRIACAO_PARAMETRO_MV_NFEDEST'})

/*OBSERVAÇÃO - Quando o parâmetro for do tipo C (Criado com conteúdo vazio) ou do tipo L -
utilizar o modelo que verifica o parâmetro na SX6, desta forma o Status mudará para 'Executado'
Ex: NFE11R107*/

Return( aRet )

Static Function RetornaOrdem(cTabela, aOrdem)

Local aAreaSX3 := SX3->(GetArea())
Local nX:= aScan(aOrdem,{ |x| x[1] == cTabela})

If nX > 0
	cProxOrdem:= Soma1(aOrdem[nX][2])
	aOrdem[nX][2]:= cProxOrdem
Else
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
			cOrdem := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf

	cProxOrdem := Soma1(cOrdem)
	aadd(aOrdem,{cTabela,cProxOrdem})
EndIf

SX3->(RestArea(aAreaSX3))

Return cProxOrdem
//-----------------------------------------------------------------------
/*/{Protheus.doc} GetOrdem
Retorna a ordem do campo na SX3

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param		cCampo		Nome do campo a ser pesquisado

@return		cOrdem		Ordem do campo (X3_ORDEM)
/*/
//-----------------------------------------------------------------------
Static Function GetOrdem(cCampo)

Local cOrdem := ""
Local aAreaSX3 := SX3->(GetArea())

	dbSelectArea("SX3")
	dbSetOrder(2)
	If MsSeek(cCampo)
		cOrdem := SX3->X3_ORDEM
	EndIf

	SX3->(RestArea(aAreaSX3))

Return cOrdem

//-----------------------------------------------------------------------
/*/{Protheus.doc} getRegSX3
Retorna um registro da SX3 no padrão de array para inclusão/atualização
deste compatibilizador.

@param	cCampo	Nome do campo a ser pesquisado

@return	aCampo	Informações do campo

@author		Marcos Taranta
@since		17/08/2012
@version	1.00
/*/
//-----------------------------------------------------------------------
static function getRegSX3( cCampo )

	local	aCampo		:= {}

	local	nIndexSX3	:= 0
	local	nRecnoSX3	:= 0

	nRecnoSX3	:= SX3->( recno() )
	nIndexSX3	:= SX3->( indexOrd() )

	SX3->( dbSetOrder( 2 ) )
	if !SX3->( dbSeek( cCampo ) )
		SX3->( dbSetOrder( nIndexSX3 ) )
		SX3->( dbGoTo( nRecnoSX3 ) )
		return aCampo
	endif

	aCampo	:= {;
		SX3->X3_ARQUIVO,;
		SX3->X3_ORDEM,;
		SX3->X3_CAMPO,;
		SX3->X3_TIPO,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_TITULO,;
		SX3->X3_TITSPA,;
		SX3->X3_TITENG,;
		SX3->X3_DESCRIC,;
		SX3->X3_DESCSPA,;
		SX3->X3_DESCENG,;
		SX3->X3_PICTURE,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_RELACAO,;
		SX3->X3_F3,;
		SX3->X3_NIVEL,;
		SX3->X3_RESERV,;
		SX3->X3_CHECK,;
		SX3->X3_TRIGGER,;
		SX3->X3_PROPRI,;
		SX3->X3_BROWSE,;
		SX3->X3_VISUAL,;
		SX3->X3_CONTEXT,;
		SX3->X3_OBRIGAT,;
		SX3->X3_VLDUSER,;
		SX3->X3_CBOX,;
		SX3->X3_CBOXSPA,;
		SX3->X3_CBOXENG,;
		SX3->X3_PICTVAR,;
		SX3->X3_WHEN,;
		SX3->X3_INIBRW,;
		SX3->X3_GRPSXG,;
		SX3->X3_FOLDER,;
		SX3->X3_PYME,;
	}

	SX3->( dbSetOrder( nIndexSX3 ) )
	SX3->( dbGoTo( nRecnoSX3 ) )

return aCampo

//-----------------------------------------------------------------------
/*/{Protheus.doc} getPropSX3
Retorna um array com as propriedades de campos para o SX3 (X3_USO e X3_RESERV).

@return	aPropCpos	Array com as propriedades da campo.

@author		Marcos Taranta
@since		20/08/2012
@version	1.00
/*/
//-----------------------------------------------------------------------
static function getPropSX3()

	local	aPropCpos	:= {}

	local	nIndexSX3	:= 0
	local	nRecnoSX3	:= 0

	nIndexSX3	:= SX3->( indexOrd() )
	nRecnoSX3	:= SX3->( recno() )

	SX3->( dbSetOrder( 2 ) )

	AAdd( aPropCpos, {'FILIAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
	AAdd( aPropCpos, {'VIRTUAL'} )
	AAdd( aPropCpos, {'NORMAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
	If SX3->( MsSeek( "A1_FILIAL" ) )
		AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
	If SX3->( MsSeek( "F4_TEXTO" ) )
		AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
	If SX3->( MsSeek( "D7_OBS" ) )
		AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
	If SX3->( MsSeek( "B1_PICMRET" ) )
		AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
	If SX3->( MsSeek( "A1_EST" ) )
		AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf

	SX3->( dbSetOrder( nIndexSX3 ) )
	SX3->( dbGoTo( nRecnoSX3 ) )

return aPropCpos

//-----------------------------------------------------------------------
/*/{Protheus.doc} TemSx6
Retorna se o parametro a ser criado existe na SX6

@author Cleiton Genuino
@since 23.01.2017
@version 1.0

@param		cParam		Nome do parametro a ser encontrado

@return	lExist		Retorna true existe false não existe
@obs
/*/
//----------------------------------------------------------------------
Static Function TemSx6(cParam)
local lExist	 	:= .F.
local aArea 		:= GetArea()
local aAreaSF6	:= SX6->(GetArea())
Default cParam := ""
SX6->(DbSetOrder(1))

lExist := IIF(SX6->(DBSEEK(SPACE(Len(SX6->X6_FIL))+ cParam)) .Or. SX6->(DBSEEK(PadR(CFILANT,Len(SX6->X6_FIL))+ cParam )),.T.,.F.)

RestArea( aAreaSF6 )
RestArea( aArea )

Return lExist /* T = Executado/F = Pendente */
