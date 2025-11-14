#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R159º Autor ³ TOTVS Protheus     º Data ³  01/11/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ MDF-e no romaneio para o serie 3, criacao da tabela DJ1,   ³±±
±±º          ³ para a o percuso do MDFe        			                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R159  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R159()

Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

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
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := TMS159SX2()    
aRet[2] := TMS159SIX()
aRet[3] := TMS159SX3()

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R159Des Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R159  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R159Des()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Projeto Lógico                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R159")
aAdd( aRet, "MDF-e no romaneio para o serie 3")
aAdd( aRet, (AliasIndic('DJ1') ))
AAdd( aRet, 'TQAPM1')
AAdd( aRet, '' )     

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS159SX3 ³ Autor ³Fabio Sampaio          ³Data  ³ 21.08.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Retorna os dados para atualizacao do SX3                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS159SX3()

Local aSX3      := {}                                             
Local aPropCpos := {}
Local cOrdem    := ""
Local cOrdemOld := "" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

AAdd( aPropCpos, {'FILIAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
AAdd( aPropCpos, {'VIRTUAL'} )
AAdd( aPropCpos, {'NORMAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
If SX3->( MsSeek( "DT6_FILIAL" ) )
	AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
If SX3->( MsSeek( "DTC_LOTNFC" ) )
	AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
If SX3->( MsSeek( "DTY_NOMFOR" ) )
	AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
If SX3->( MsSeek( "DT3_ATALHO" ) )
	AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
If SX3->( MsSeek( "DT3_DESCRI" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
       
If SX3->(!DbSeek("DTX_NUMROM"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DTX"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTX"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DTX",;					//Arquivo
				cOrdem,;						//Ordem
				"DTX_NUMROM",;				//Campo
				"C",;							//Tipo
				TamSx3("DYB_NUMROM")[1],;	//Tamanho
				0,;					   			//Decimal
				"Numero Romaneio.",;			//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Numero Romaneio",;			//Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;					  		//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"",;   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"S",;							//BROWSE
				"V",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME                                                          
EndIf

If SX3->(!DbSeek("DYN_NUMROM"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DYN"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYN"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DYN",;					//Arquivo
				cOrdem,;						//Ordem
				"DYN_NUMROM",;				//Campo
				"C",;							//Tipo
				TamSx3("DYB_NUMROM")[1],;	//Tamanho
				0,;					   			//Decimal
				"Numero Romaneio.",;			//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Numero Romaneio",;			//Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;					  		//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;	  						//RELACAO
				"",;   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME                                                          
EndIf

If SX3->(!DbSeek("DJ1_FILIAL"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DJ1"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DJ1"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DJ1",;							//Arquivo
				cOrdem,;						//Ordem
				"DJ1_FILIAL",;					//Campo
				"C",;							//Tipo
				TamSx3("DYB_FILIAL")[1],;		//Tamanho
				0,;					   			//Decimal
				"Filial.",;						//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Filial",;						//Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"",;					  		//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;	  						//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"033",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME                                                          
EndIf

If SX3->(!DbSeek("DJ1_NUMROM"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DJ1"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DJ1"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DJ1",;							//Arquivo
				cOrdem,;						//Ordem
				"DJ1_NUMROM",;					//Campo
				"C",;							//Tipo
				TamSx3("DYB_NUMROM")[1],;		//Tamanho
				0,;					   			//Decimal
				"Numero Romaneio.",;			//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Numero Romaneio",;				//Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;					  		//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;	  						//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME                                                          
EndIf

If SX3->(!DbSeek("DJ1_SEQUEN"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DJ1"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DJ1"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DJ1",;							//Arquivo
				cOrdem,;						//Ordem
				"DJ1_SEQUEN",;					//Campo
				"N",;							//Tipo
				2, ;	  						//Tamanho
				0,;					   			//Decimal
				"Sequencia",;		   			//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Sequencia",;					//Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;					  		//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;	  						//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME                                                          
EndIf

If SX3->(!DbSeek("DJ1_EST"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DJ1"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DJ1"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DJ1",;							//Arquivo
				cOrdem,;						//Ordem
				"DJ1_EST",;						//Campo
				"C",;							//Tipo
				2, ;	  						//Tamanho
				0,;					   			//Decimal
				"Estado",;			   			//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Estado",;						//Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;					  		//Picture
				"ExistCpo('SX5','12'+M->DJ1_EST)",;	//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;	  						//RELACAO
				"12",;   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME                                                          
EndIf

Return(aSX3)
             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS159SX2 ³ Autor ³Fabio Sampaio          ³Data  ³ 21.08.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Retorna os dados para atualizacao do SX2                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMS159SX2()
Local aSX2   := {}
Local cPath  := Posicione('SX2',1,'DT6','X2_PATH')
Local cNome  := SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)

SX2->(DbSetOrder(1))	  
If !SX2->(DbSeek("DJ1"))

	AAdd(aSX2,{ "DJ1",;                     	//Chave
					cPath,;                 	//Path
					"DJ1"+cNome,;           	//Nome do Arquivo
					"Percurso MDFe Serie 3",;	//Nome Port
					"Trayecto MDFe Serie 3",;  	//Nome Esp
					"Path MDFe Series 3",;  	//Nome Ing
					0,;                     	//Delete
					"E",;                   	//Modo - (C)Compartilhado ou (E)Exclusivo
					"",;                    	//TTS
					"",;                    	//Rotina
					"S",;                   	//Pyme
					"DJ1_FILIAL+DJ1_NUMROM+DJ1_SEQUEN",;	//X2_UNICO
					"E",;						//X2_MODOEMP
					"E",;						//X2_MODOUN
					43})						//X2_MODULO
EndIf


Return(aSX2) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS159SIX ³ Autor ³Fabio M Sampaio	    ³ Data ³ 24.Set.14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SIX                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS159SIX()
Local aSIX := {}

aadd(aSIX,{"DJ1",;																									//Indice
				"1",;																								//Ordem
				"DJ1_FILIAL+DJ1_NUMROM",;																			//Chave
				"Filial Num Romaneio",;																				//Descicao Port.
				"",;																								//Descicao Spa.
				"",;																								//Descicao Eng.
				"S",;																								//Proprietario
				"",;																								//F3
				"",;																								//NickName
				"S"})																								//ShowPesq


Return(aSIX)
                                                                                                                                     