#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OMS11R101 ³Autor  ³ Leandro Paulino       ³Data  ³ 27.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera Propriedades dos campos no OMS para integrar com GFE³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³																				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function OMS11R101()     

Local aRet       := {{},{},{},{},{},{},{}}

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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     

OMS11R101Des()

aRet[3] := OMS111SX3()
aRet[4] := OMS111SX5()
aRet[5] := OMS111SX7()
aRet[7] := OMS111SXB()

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OMS111SX3 ³ Autor ³Leandro Paulino        ³ Data ³ 27.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OMS111SX3()

Local aSX3      := {}                                             
Local aPropCpos := {}                                    
Local cOrdem    := ""
Local cOrdemOld := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//³CAMPO DA TABELA SA1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(MsSeek("SA1"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA1"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AAdd( aPropCpos, {'USADO-NAO OBRIGATORIO' 		})
AAdd( aPropCpos, {'USADO-TODOS OS MODULOS'		})
AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL' 		})
AAdd( aPropCpos, {'NÃO USADO - TODOS OS MODULOS'})

//--Pesquisa um campo usado e não obrigatório
If SX3->( MsSeek( "D1_VALICM" ) )
	AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf                                                  
//--Pesquisa um campo usado em todos os módulos, não obrigatório
If SX3->( MsSeek( "D1_ITEM" ) )
	AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf  
//--Pesquisa campo usado obrigatório, usado em todos os módulos e alterável 
If SX3->( MsSeek( "A1_EST" ) )
	AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )		
EndIf

AAdd( aPropCpos[4], 	{"€€€€€€€€€€€€€€€",'šA' } )		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS USADOS - NÃO OBRIGATORIOS - NÃO EDITAVEIS   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SX3->(DbSeek(Padr("D1_FORNECE",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;  		//SX3->X3_RESERV
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; 			
					'V',;						//SX3->X3_VISUAL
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_LOJA",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; 			
					'V',;							//SX3->X3_VISUAL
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
					SX3->X3_PYME})
EndIf
         

If SX3->(DbSeek(Padr("D1_DOC",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;	//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;	//SX3->X3_RESERV
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; 			
					'V',;					//SX3->X3_VISUAL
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
					SX3->X3_PYME})
EndIf


If SX3->(DbSeek(Padr("D1_SERIE",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; 			
					'V',;							//SX3->X3_VISUAL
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("E2_ORIGEM",10)))	
	Aadd(aSX3,{"SE2",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;   //SX3->X3_RESERV
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; 			
					'V',;							//SX3->X3_VISUAL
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D2_CLASFIS",10)))	
	Aadd(aSX3,{"SD2",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;   //SX3->X3_RESERV
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; 			
					'V',;							//SX3->X3_VISUAL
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
					SX3->X3_PYME})
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS USADOS - NÃO OBRIGATORIOS 					   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SX3->(DbSeek(Padr("D1_ICMSRET",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_ALIQISS",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_VALISS",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_BASEISS",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_BASEICM",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_PICM",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_ALQPIS",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf
            
If SX3->(DbSeek(Padr("D1_VALPIS",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf                         

If SX3->(DbSeek(Padr("D1_BASEPIS",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_VALCOF",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D1_ALQCOF",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf
                                
If SX3->(DbSeek(Padr("D1_BASECOF",10)))	
	Aadd(aSX3,{"SD1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS USADOS - TODOS OS MODULOS  - NÃO OBRIGATÓRIOS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SX3->(DbSeek(Padr("F1_FORMUL",10)))	
	Aadd(aSX3,{"SF1",;						//Arquivo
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
					aPropCpos[2][2][1],;		//SX3->X3_USADO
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
					SX3->X3_PYME})
EndIf       


If SX3->(DbSeek(Padr("B5_ALTURA",10)))	
	Aadd(aSX3,{"SB5",;						//Arquivo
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
					aPropCpos[2][2][1],;		//SX3->X3_USADO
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("D2_SERIE",10)))	
	Aadd(aSX3,{"SD2",;						//Arquivo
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
					SX3->X3_VALID	,;
					aPropCpos[2][2][1],;			//SX3->X3_USADO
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
					SX3->X3_PYME})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS USADOS TODOS OS MODULOS  - NÃO OBRIGATÓRIOS  - ALTERAVEL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SX3->(DbSeek(Padr("DA4_RG",10)))	
	Aadd(aSX3,{"DA4",;						//Arquivo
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
					aPropCpos[3][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf
     
If SX3->(DbSeek(Padr("DA4_RGORG",10)))	
	Aadd(aSX3,{"DA4",;						//Arquivo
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
					aPropCpos[3][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf       

If SX3->(DbSeek(Padr("DA4_NREDUZ",10)))	
	Aadd(aSX3,{"DA4",;						//Arquivo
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
					aPropCpos[3][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf       

If SX3->(DbSeek(Padr("DA4_BLQMOT",10)))	
	Aadd(aSX3,{"DA4",;						//Arquivo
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
					aPropCpos[3][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS A1_CODMUNE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(!DbSeek(Padr("A1_CODMUNE",10)))	
	If SX3->(DbSeek(Padr("A1_COD_MUN",10)))	 
		Aadd(aSX3,{"SA1",;						//Arquivo
					cOrdem,;					//SX3->X3_ORDEM
					"A1_CODMUNE",;				//SX3->X3_CAMPO
					SX3->X3_TIPO,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					"Cd.Mun.Entre",;
					"Cd.Mun.Entre",;
					"Mun.Cd.Deliv",;
					"Cod. Municipio de Entrega",;
					"Cod. Munic. de la Entrega",;
					"Municipal Cod Of Delivery",;
					SX3->X3_PICTURE,;			
					"ExistCpo('CC2',M->A1_ESTE+M->A1_CODMUNE)",; 			
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;								
					"CC2ENT",;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;		//SX3->X3_RESERV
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
					'3',;
					SX3->X3_PYME})		
	EndIf					
EndIf	                    

If SX3->(DbSeek(Padr("A1_ESTE",10)))	
	Aadd(aSX3,{"SA1",;						//Arquivo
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
					"ExistCpo('SX5','12'+M->A1_ESTE) .And. IE(M->A1_INSCR,M->A1_ESTE)" ,;	//SX3->X3_VALID
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					"12",;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;   //SX3->X3_RESERV
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; 			
					'A',;							//SX3->X3_VISUAL
					SX3->X3_CONTEXT,;
					SX3->X3_OBRIGAT,;
					SX3->X3_VLDUSER,;
					SX3->X3_CBOX,; 
					SX3->X3_CBOXSPA,;
					SX3->X3_CBOXENG,;
					SX3->X3_PICTVAR,;
					SX3->X3_WHEN,;
					SX3->X3_INIBRW,;
					"010",;
					SX3->X3_FOLDER,;
					SX3->X3_PYME})
EndIf           

If SX3->(DbSeek(Padr("A1_MUNE",10)))	
	Aadd(aSX3,{"SA1",;						//Arquivo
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
					aPropCpos[1][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[1][2][2],;   //SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf         

//--Pesquisa campo usado apenas no: MNT,OMS e TMS
If SX3->(DbSeek(Padr("DA3_ALTEXT",10)))	
	Aadd(aSX3,{"DA3",;						//Arquivo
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
					aPropCpos[3][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;   		//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf  

If SX3->(DbSeek(Padr("DA3_COMEXT",10)))	
	Aadd(aSX3,{"DA3",;						//Arquivo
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
					aPropCpos[3][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;   //SX3->X3_RESERV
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
					SX3->X3_PYME})									
EndIf                        

If SX3->(DbSeek(Padr("DA3_LAREXT",10)))	
	Aadd(aSX3,{"DA3",;						//Arquivo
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
					aPropCpos[3][2][1],;		//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;   //SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obrigatório e editável ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
If SX3->(DbSeek(Padr("DA4_CGC",10)))	
	Aadd(aSX3,{"DA4",;						//Arquivo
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
					aPropCpos[3][2][1],;	//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[3][2][2],;   	//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ñão USADO - TODOS OS MODULOS - Não Visual - Carregado no Model de TOdos os módulos		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ



If SX3->(DbSeek(Padr("F1_VALCOFI",10)))	
	Aadd(aSX3,{"SF1",;						//Arquivo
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
					aPropCpos[2][2][1],;  	//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[2][2][2],;   	//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("F1_BASCOFI",10)))	
	Aadd(aSX3,{"SF1",;						//Arquivo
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
					aPropCpos[2][2][1],;  	//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[2][2][2],;   	//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf

If SX3->(DbSeek(Padr("F1_BASPIS",10)))	
	Aadd(aSX3,{"SF1",;						//Arquivo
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
					aPropCpos[2][2][1],;  	//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[2][2][2],;   	//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf
If SX3->(DbSeek(Padr("F1_VALPIS",10)))	
	Aadd(aSX3,{"SF1",;						//Arquivo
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
					aPropCpos[2][2][1],;  	//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					aPropCpos[2][2][2],;   	//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf  

If SX3->(DbSeek(Padr("D2_VALBRUT",10)))	
	Aadd(aSX3,{"SD2",;						//Arquivo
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
					"€€€€€€€€€€€€€€€",;  	//SX3->X3_USADO
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					"šA",;   	//SX3->X3_RESERV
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
					SX3->X3_PYME})
EndIf                 


//NÃO USADO E PERMITE ALTEAR USO

Return(aSX3)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OMS111SX5 ³ Autor ³Leandro Paulino        ³ Data ³22.03.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OMS                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OMS111SX5()
Local aSX5    := {}

SX5->(dbSetOrder(1))

If SX5->(!MsSeek(xFilial("SX5")+"DJ"))
	Aadd(aSX5,{"00",;							//Arquivo
	"DJ",;										// Chave
	"TES POR TIPO MOVIMENTACAO GFE",;//Portugues
	"TES POR TIPO MOVIMENTACAO GFE",;// Espanhol
	"TES POR TIPO MOVIMENTACAO GFE"})// Ingles
EndIf                                           

//--------------------------------------------	
//Campos da tabela.
//--------------------------------------------

If SX5->(!MsSeek(xFilial("SX5")+"DJ"+"T1"))
	Aadd(aSX5,{'DJ',;				// Tabela
	'T1',;							// Chave
	'ICMS NORMAL',;				// Portugues
	'ICMS NORMAL',;				// Espanhol
	'ICMS NORMAL'})				// Ingles

	Aadd(aSX5,{'DJ',;				// Tabela
	'T2',;							// Chave
	'ISENTO',;						// Portugues
	'ISENTO',;						// Espanhol
	'ISENTO'})	 					// Ingles
	
	Aadd(aSX5,{	'DJ',; 			// Tabela
	'T3',;							// Chave
	'SUBSTITUICAO TRIBUTARIA',;// Portugues
	'MUÑON',; 						// Espanhol
	'STUMP'}) 						// Ingles
	
	Aadd(aSX5,{	'DJ',;	 		// Tabela
	'T4',;							// Chave
	'ISS',;							// Portugues
	'ISS',; 							// Espanhol
	'ISS'}) 							// Ingles
EndIf
If	 SX5->(!MsSeek(xFilial("SX5")+"DJ"+"T5"))
	Aadd(aSX5,{	'DJ',;	 		// Tabela
	'T5',;							// Chave
	'ICMS DIFERIDO',;				// Portugues
	'ICMS DIFERIDO',;				// Espanhol
	'DEFERRED ICMS'})				// Ingles
	
	Aadd(aSX5,{	'DJ',;	 		// Tabela
	'T6',;							// Chave
	'ICMS OUTROS',;				// Portugues
	'ICMS OTROS',;					// Espanhol
	'ICMS OTHERS'})				// Ingles

	Aadd(aSX5,{	'DJ',;						 						// Tabela
	'T7',;																// Chave
	'ICMS NORMAL – RATEIO DE CUSTO',;							// Portugues
	'ICMS NORMAL - REPARTO DE LOS COSTES',;					// Espanhol
	'ICMS NORMAL - APPORTIONMENT OF COST'})					// Ingles

	Aadd(aSX5,{	'DJ',;	 	 										// Tabela
	'T8',;						  										// Chave
	'ISENTO – RATEIO DE CUSTO',;		 							// Portugues
	'GRATIS - REPARTO DE LOS COSTES',;							// Espanhol
	'FREE - APPORTIONMENT OF COST'})								// Ingles

	Aadd(aSX5,{	'DJ',;	 											// Tabela
	'T9',;						  										// Chave
	'SUBSTITUICAO TRIBUTARIA - RATEIO DE CUSTO',;			// Portugues
	'SUSTITUCION DE IMPUESTOS - REPARTO DE LOS COSTES',;	// Espanhol
	'TAX REPLACEMENT - APPORTIONMENT OF COST'})					// Ingles

	Aadd(aSX5,{	'DJ',;	 											// Tabela
	'TA',;						  										// Chave
	'ICMS DIFERIDO - RATEIO DE CUSTO',;							// Portugues
	'ICMS DIFERIDO - REPARTO DE LOS COSTES',;					// Espanhol
	'DEFERRED ICMS - APPORTIONMENT OF COST'})				// Ingles
	
	Aadd(aSX5,{	'DJ',;	 											// Tabela
	'TB',;						  										// Chave
	'ICMS OUTROS - RATEIO DE CUSTO',;							// Portugues
	'ICMS OTROS  - REPARTO DE LOS COSTES',;					// Espanhol
	'ICMS OTHERS - APPORTIONMENT OF COST'})					// Ingles

EndIf	                           

Return(aSX5)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OMS111SX7 ³ Autor ³Leandro Paulino       	³ Data ³ 03.04.11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX7                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OMS111SX7()

Local aSX7    := {}

SX7->(DbSetOrder(1))
If SX7->(!dbSeek("A1_CODMUNE"))
	Aadd(aSX7,{	"A1_CODMUNE",; //Campo
				"001",;				//Sequencia
				"CC2->CC2_MUN",;		//Regra
				"A1_MUNE",;   	//Campo Dominio
				"P",;             //Tipo
				"S",;  				//Posiciona?
				"CC2",;					//Alias
				1,;						//Ordem do Indice
				"xFilial('CC2')+ M->A1_ESTE+M->A1_CODMUNE",;//Chave
				"S",;					//Proprietario
				""})//Condicao
EndIf

Return ( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OMS111SXB ³ Autor ³Jefferson Tomaz        ³ Data ³ 27.06.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OMS111SXB()
Local aSXB := {}    
                            
If AliasIndic("CC2")
	SXB->(dbSetOrder(1))
	If !SXB->(MsSeek('CC2ENT'))
	
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'1',;								// Tipo
						"01",;							// Sequencia
						"DB",;							// Coluna
						"Municipios Clientes",;		// Descricao	
						"Municipios Clientes",;		// Descricao - Espanhol
						"Customer City",;				// Descricao - Ingles
						"CC2",;					     	// Conteudo
						"" } )			      		// WContem
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'1',;								// Tipo
						"02",;							// Sequencia
						"DB",;							// Coluna
						"Municipios Clientes",;		// Descricao	
						"Municipios Clientes",;		// Descricao - Espanhol
						"Customer City",;				// Descricao - Ingles
						"CC2",;					     	// Conteudo
						"" } )		      			// WContem
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'2',;								// Tipo
						"01",;							// Sequencia
						"01",;							// Coluna
						"Estado+Cod.IBGE",;			// Descricao	
						"Estado+Cod.IBGE",;			// Descricao - Espanhol
						"State+IBGE Code",;			// Descricao - Ingles
						"",;						     	// Conteudo
						"" } )		      			// WContem
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'2',;								// Tipo
						"02",;							// Sequencia
						"02",;							// Coluna
						"Municipio",;	  				// Descricao	
						"Municipio",;	 				// Descricao - Espanhol
						"City",;							// Descricao - Ingles
						"",;						     	// Conteudo
						"" } )		   	   		// WContem
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"01",;							// Sequencia
						"01",;							// Coluna
						"Estado",;	 					// Descricao	
						"Estado",;						// Descricao - Espanhol
						"State",;	 					// Descricao - Ingles
						"CC2_EST",;				     	// Conteudo
						"" } ) 				     		// WContem
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"01",;							// Sequencia
						"02",;							// Coluna
						"Cod.IBGE",; 					// Descricao	
						"Cod.IBGE",;  					// Descricao - Espanhol
						"IBGE Code",;					// Descricao - Ingles
						"CC2_CODMUN",;			     	// Conteudo
						"" } )	  			   		// WContem
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"01",;							// Sequencia
						"03",;							// Coluna
						"Municipio",;	  				// Descricao	
						"Municipio",;					// Descricao - Espanhol
						"City",;							// Descricao - Ingles
						"CC2_MUN",;				     	// Conteudo
						"" } ) 				      	// WContem
						
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"02",;							// Sequencia
						"01",;							// Coluna
						"Estado",; 						// Descricao	
						"Estado",;						// Descricao - Espanhol
						"State",;						// Descricao - Ingles
						"CC2_EST",;				     	// Conteudo
						"" } )				      	// WContem
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"02",;							// Sequencia
						"02",;							// Coluna
						"Cod.IBGE",;	 				// Descricao	
						"Cod.IBGE",;					// Descricao - Espanhol
						"IBGE Code",;					// Descricao - Ingles
						"CC2_CODMUN",;			     	// Conteudo
						"" } )		   			   // WContem				
						
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"02",;							// Sequencia
						"03",;							// Coluna
						"Municipio",;	 				// Descricao	
						"Municipio",;					// Descricao - Espanhol
						"City",;							// Descricao - Ingles
						"CC2_MUN",;				     	// Conteudo
						"" } )	   		   		// WContem				
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"02",;							// Sequencia
						"04",;							// Coluna
						"Estado",; 						// Descricao	
						"Estado",;						// Descricao - Espanhol
						"State",;						// Descricao - Ingles
						"CC2_EST",;				     	// Conteudo
						"" } )				      	// WContem					
		
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"02",;							// Sequencia
						"05",;							// Coluna
						"Cod.IBGE",;	  				// Descricao	
						"Cod.IBGE",;					// Descricao - Espanhol
						"IBGE Code",;					// Descricao - Ingles
						"CC2_CODMUN",;			     	// Conteudo
						"" } )	  				   	// WContem	
						
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'4',;								// Tipo
						"02",;							// Sequencia
						"06",;							// Coluna
						"Municipio",;					// Descricao	
						"Municipio",;					// Descricao - Espanhol
						"City",;							// Descricao - Ingles
						"CC2_MUN",;				     	// Conteudo
						"" } )		   		   	// WContem	
						
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'5',;								// Tipo
						"01",;							// Sequencia
						"",;								// Coluna
						"",;	 							// Descricao	
						"",;								// Descricao - Espanhol
						"",;								// Descricao - Ingles
						"CC2->CC2_CODMUN",;		  	// Conteudo
						"" } )							// WContem		  
						
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'6',;								// Tipo
						"01",;							// Sequencia
						"",;								// Coluna
						"",;	  							// Descricao	
						"",;								// Descricao - Espanhol
						"",;								// Descricao - Ingles
						"CC2->CC2_EST==M->A1_ESTE",; 	// Conteudo
						"" } )							// WContem					
									
		Aadd(aSXB,{"CC2ENT",;						// Alias
						'6',;								// Tipo
						"02",;							// Sequencia
						"",;				 				// Coluna
						"",;								// Descricao	
						"",;								// Descricao - Espanhol
						"",;								// Descricao - Ingles
						"CC2->CC2_EST==M->A1_ESTE",; 	// Conteudo
						"" } )							// WContem	
		
	EndIf
EndIf					
Return(aSXB) 

/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OMS11R101Des³Autor  ³Leandro Paulino       ³ Data ³ 28.04.11³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                 
Function OMS11R101Des()			
Local aRet 	:= {}                                                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³                                              
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AAdd( aRet, 'OMS11R101')
AAdd( aRet, 'Integração ERP x GFE')
AAdd( aRet, SX5->(dbSeek(xFilial("SX5")+"DJ"+"TB")) ) 
AAdd( aRet, 'SDQMKR / 00000013464/2011')
AAdd( aRet, '' )           

Return( aRet )	