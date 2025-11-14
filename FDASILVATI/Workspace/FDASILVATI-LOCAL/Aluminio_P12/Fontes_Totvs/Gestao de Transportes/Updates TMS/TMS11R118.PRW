#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ                                                          
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R118 ³Autor  ³ Katia                 ³ Data ³ 12.Jul.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de campos no EDI - Notas Fiscais                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 									                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMS11R118()     

Local aRet       := {{},{},{},{},{},{},{},{},{}}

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
//³ aRet[08] - Funcao especifica para ser executada durante o Update     ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     

TMS11R118Des()

aRet[3] := TMS118SX3()    

Return( aRet )          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS118SX3 ³ Autor ³Katia                  ³ Data ³12.Jul.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS118SX3()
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

// ULTIMO DO DE5                                            
SX3->(DbSetOrder(1))
SX3->(MsSeek("DE5"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DE5"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem     := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DE5_EMINFE"))
	If SX3->(MsSeek(PADR("DTC_EMINFE",Len(SX3->X3_CAMPO))))
		Aadd(aSX3,{	"DE5",;									//Arquivo
				cOrdem,;								//Ordem
				"DE5_EMINFE",;							//Campo
				SX3->X3_TIPO,;				  			//Tipo
				SX3->X3_TAMANHO,;						//Tamanho
				SX3->X3_DECIMAL,;						//Decimal
				SX3->X3_TITULO,;				      	//Titulo
				SX3->X3_TITSPA,;						//Titulo SPA
				SX3->X3_TITENG,;			  	    	//Titulo ENG
				SX3->X3_DESCRIC,;						//Descricao
				SX3->X3_DESCSPA,;						//Descricao SPA
				SX3->X3_DESCENG,;						//Descricao ENG
				"",;							  		//Picture
				SX3->X3_VALID,;							//Valid
				SX3->X3_USADO,;							//Usado
				SX3->X3_RELACAO,;						//Relacao
				SX3->X3_F3,;							//F3
				SX3->X3_NIVEL,;							//Nivel
				SX3->X3_RESERV,;						//Reserv
				SX3->X3_CHECK,;							//Check    
				SX3->X3_TRIGGER,;						//Trigger
				SX3->X3_PROPRI,;						//Propri
				SX3->X3_BROWSE,;						//Browse
				SX3->X3_VISUAL,;						//Visual
				SX3->X3_CONTEXT,;						//Context
				SX3->X3_OBRIGAT,;				  		//Obrigat
				SX3->X3_VLDUSERT,;				  		//VldUser
				SX3->X3_CBOX,;						 	//Cbox
				SX3->X3_CBOXSPA,;			  			//CboxSpa
				SX3->X3_CBOXENG,;			  			//CBoxEng
				SX3->X3_PICTVAR,;						//PictVar
				SX3->X3_WHEN,;							//When
				SX3->X3_INIBRW,;				  		//IniBrw
				SX3->X3_GRPSXG,;					  	//GrpSxg
				SX3->X3_FOLDER,;					  	//Folder
				SX3->X3_PYME})							//Pyme
				
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem
	EndIf
EndIf

If SX3->(!MsSeek("DE5_CODNFE"))
	If SX3->(MsSeek(PADR("DTC_CODNFE",Len(SX3->X3_CAMPO))))
		Aadd(aSX3,{	"DE5",;									//Arquivo
				cOrdem,;								//Ordem
				"DE5_CODNFE",;							//Campo
				SX3->X3_TIPO,;				  			//Tipo
				SX3->X3_TAMANHO,;						//Tamanho
				SX3->X3_DECIMAL,;						//Decimal
				SX3->X3_TITULO,;				      	//Titulo
				SX3->X3_TITSPA,;						//Titulo SPA
				SX3->X3_TITENG,;			  	    	//Titulo ENG
				SX3->X3_DESCRIC,;						//Descricao
				SX3->X3_DESCSPA,;						//Descricao SPA
				SX3->X3_DESCENG,;						//Descricao ENG
				SX3->X3_PICTURE,;				  		//Picture
				SX3->X3_VALID,;							//Valid
				SX3->X3_USADO,;							//Usado
				SX3->X3_RELACAO,;						//Relacao
				SX3->X3_F3,;							//F3
				SX3->X3_NIVEL,;							//Nivel
				SX3->X3_RESERV,;						//Reserv
				SX3->X3_CHECK,;							//Check    
				SX3->X3_TRIGGER,;						//Trigger
				SX3->X3_PROPRI,;						//Propri
				SX3->X3_BROWSE,;						//Browse
				SX3->X3_VISUAL,;						//Visual
				SX3->X3_CONTEXT,;						//Context
				SX3->X3_OBRIGAT,;				  		//Obrigat
				SX3->X3_VLDUSERT,;				  		//VldUser
				SX3->X3_CBOX,;						 	//Cbox
				SX3->X3_CBOXSPA,;			  			//CboxSpa
				SX3->X3_CBOXENG,;			  			//CBoxEng
				SX3->X3_PICTVAR,;						//PictVar
				SX3->X3_WHEN,;							//When
				SX3->X3_INIBRW,;				  		//IniBrw
				SX3->X3_GRPSXG,;					  	//GrpSxg
				SX3->X3_FOLDER,;					  	//Folder
				SX3->X3_PYME})							//Pyme     
				
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem
	EndIf
EndIf

If SX3->(!MsSeek("DE5_NFELET"))
	If SX3->(MsSeek(PADR("DTC_NFELET",Len(SX3->X3_CAMPO))))
		Aadd(aSX3,{	"DE5",;									//Arquivo
				cOrdem,;								//Ordem
				"DE5_NFELET",;							//Campo
				SX3->X3_TIPO,;				  		 	//Tipo
				SX3->X3_TAMANHO,;					   	//Tamanho
				SX3->X3_DECIMAL,;						//Decimal
				SX3->X3_TITULO,;				    	//Titulo
				SX3->X3_TITSPA,;						//Titulo SPA
				SX3->X3_TITENG,;			  	    	//Titulo ENG
				SX3->X3_DESCRIC,;						//Descricao
				SX3->X3_DESCSPA,;						//Descricao SPA
				SX3->X3_DESCENG,;						//Descricao ENG
				SX3->X3_PICTURE,;				  		//Picture
				SX3->X3_VALID,;							//Valid
				SX3->X3_USADO,;							//Usado
				SX3->X3_RELACAO,;						//Relacao
				SX3->X3_F3,;							//F3
				SX3->X3_NIVEL,;							//Nivel
				SX3->X3_RESERV,;						//Reserv
				SX3->X3_CHECK,;							//Check    
				SX3->X3_TRIGGER,;						//Trigger
				SX3->X3_PROPRI,;						//Propri
				SX3->X3_BROWSE,;						//Browse
				SX3->X3_VISUAL,;						//Visual
				SX3->X3_CONTEXT,;						//Context
				SX3->X3_OBRIGAT,;				  		//Obrigat
				SX3->X3_VLDUSERT,;				  		//VldUser
				SX3->X3_CBOX,;							//Cbox
				SX3->X3_CBOXSPA,;			  			//CboxSpa
				SX3->X3_CBOXENG,;			  			//CBoxEng
				SX3->X3_PICTVAR,;					 	//PictVar
				SX3->X3_WHEN,;							//When
				SX3->X3_INIBRW,;				  		//IniBrw
				SX3->X3_GRPSXG,;						//GrpSxg
				SX3->X3_FOLDER,;						//Folder
				SX3->X3_PYME})							//Pyme   
	EndIf				
EndIf

Return(aSX3)

/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R118Des³Autor  ³Katia                 ³ Data ³12.Jul.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                 

Function TMS11R118Des()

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

AAdd( aRet, 'TMS11R118')
AAdd( aRet, 'Criacao de campos no EDI - Notas Fiscais')
AAdd( aRet, AliasInDic('DE5') .And. DE5->(FieldPos('DE5_EMINFE')) > 0)
AAdd( aRet, 'TFDGHF/00000015144/2012' )
AAdd( aRet, '' )  

Return( aRet )          
