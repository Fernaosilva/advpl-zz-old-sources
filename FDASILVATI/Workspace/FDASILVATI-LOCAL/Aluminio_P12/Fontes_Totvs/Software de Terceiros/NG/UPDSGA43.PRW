#INCLUDE "UPDSGACH1.CH"
#Include "Protheus.ch"
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA44	
UPDATE para adequacao do SIGASGA para a Planta Gráfica.

@return Nil

@sample
U_UPDSGA44()

@author Gabriel Augusto Werlich	
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDSGA43()
	Local cModulo := "SGA" 
	Local bPrepar := {|| fSGA43INI() }
	Local bFinish := {|| fSGA43FIN() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA43INI
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fMDTINIA3()

@author Gabriel Augusto Werlich	
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fSGA43INI()

	aSix := {}
	aSX2 := {}
	aSX3 := {}
	aSX9 := {}
	aHelp:= {}
	
	
	aAdd(aSX2,{	'TDB' } )
	aAdd(aSX2,{	'TAF' } )
		
	aAdd(aSX2,{	'TAV',Nil,Nil,Nil,Nil,Nil,'TAV_FILIAL+TAV_CODRES+TAV_CODEST+TAV_CODNIV+TAV_SEQUEN'})
	aAdd(aSX2,{	'TAG',Nil,Nil,Nil,Nil,Nil,'TAG_FILIAL+TAG_CODASP+TAG_CODEST+TAG_CODNIV+TAG_SEQUEN'})

	aAdd(aSix,{	'TAV',"1",	'TAV_FILIAL+TAV_CODRES+TAV_CODEST+TAV_CODNIV+TAV_SEQUEN',;
									STR0325 + ' + ' + STR0327+ ' + ' + STR0328+ ' + ' + STR0295,; //'Residuo + Cod. Estrut. + Cod. Nivel  +  Sequencia',
									STR0325 + ' + ' + STR0327+ ' + ' + STR0328+ ' + ' + STR0295,; //'Residuo + Cod. Estrut. + Cod. Nivel  +  Sequencia',
									STR0325 + ' + ' + STR0327+ ' + ' + STR0328+ ' + ' + STR0295,"S","S"}) //'Residuo + Cod. Estrut. + Cod. Nivel  +  Sequencia',	
	
	aAdd(aSix,{	'TAG',"1",	'TAG_FILIAL+TAG_CODASP+TAG_CODEST+TAG_CODNIV+TAG_SEQUEN',;
									STR0326 + ' + ' + STR0327+ ' + ' + STR0328+ ' + ' + STR0295,; //'Aspecto + Cod. Estrut. + Cod. Nivel  +  Sequencia',
									STR0326 + ' + ' + STR0327+ ' + ' + STR0328+ ' + ' + STR0295,; //'Aspecto + Cod. Estrut. + Cod. Nivel  +  Sequencia',
									STR0326 + ' + ' + STR0327+ ' + ' + STR0328+ ' + ' + STR0295,"S","S"}) //'Aspecto + Cod. Estrut. + Cod. Nivel  +  Sequencia',
	
	// Residuos
	
	
	aAdd(aSX3,{	'TAV',Nil,'TAV_SEQUEN','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0295,STR0295,STR0295,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Sequencia
					STR0295,STR0295,STR0295,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Sequencia
					'999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TAV',Nil,'TAV_PLANTA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0296,STR0296,STR0296,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Planta Gráf.
					STR0297,STR0297,STR0297,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Planta Gráfica
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,"2",M->TAV_PLANTA)',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAV',Nil,'TAV_TIPIMG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0298,STR0298,STR0298,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Tipo Imagem 
					STR0299,STR0299,STR0299,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Tipo de Imagem
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Compilada;2=Diretório','1=Compilada;2=Diretório','1=Compilada;2=Diretório',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAV',Nil,'TAV_IMAGEM','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0300,STR0300,STR0300,; //Tit. Port.,Tit.Esp.,Tit.Ing. 	//Imagem
					STR0300,STR0300,STR0300,;//Desc. Port.,Desc.Esp.,Desc.Ing. 	//Imagem
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAV',Nil,'TAV_POSX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0301,STR0301,STR0301,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Posicao em X
					STR0301,STR0301,STR0301,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Posicao em X
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAV',Nil,'TAV_POSY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0302,STR0302,STR0302,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Posicao em Y
					STR0302,STR0302,STR0302,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Posicao em Y
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAV',Nil,'TAV_TAMX','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0303,STR0303,STR0303,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Largura
					STR0304,STR0304,STR0304,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Largura da Imagem
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAV',Nil,'TAV_TAMY','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0305,STR0305,STR0305,; //Tit. Port.,Tit.Esp.,Tit.Ing.	// Altura 
					STR0306,STR0306,STR0306,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Altura da Imagem
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAV',Nil,'TAV_MOVBLO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0307,STR0307,STR0307,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Movim. Bloq.
					STR0308,STR0308,STR0308,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Movimentação Bloqueada
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAV',Nil,'TAV_ALERTX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0309,STR0309,STR0309,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Alerta em X
					STR0309,STR0309,STR0309,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Alerta em X
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAV',Nil,'TAV_ALERTY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0310,STR0310,STR0310,; //Tit. Port.,Tit.Esp.,Tit.Ing. 	//Alerta em Y
					STR0310,STR0310,STR0310,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Alerta em Y
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Bo	x Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	
	// Aspectos ------------------------------
	
	
	aAdd(aSX3,{	'TAG',Nil,'TAG_SEQUEN','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0295,STR0295,STR0295,; //Tit. Port.,Tit.Esp.,Tit.Ing. 	//Sequencia
					STR0295,STR0295,STR0295,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Sequencia
					'999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TAG',Nil,'TAG_PLANTA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0296,STR0296,STR0296,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Planta Gráf.
					STR0297,STR0297,STR0297,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Planta Gráfica
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,"2",M->TAG_PLANTA)',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAG',Nil,'TAG_TIPIMG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0298,STR0298,STR0298,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Tipo Imagem
					STR0299,STR0299,STR0299,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Tipo de Imagem
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Compilada;2=Diretório','1=Compilada;2=Diretório','1=Compilada;2=Diretório',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAG',Nil,'TAG_IMAGEM','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0300,STR0300,STR0300,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Imagem
					STR0300,STR0300,STR0300,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Imagem
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAG',Nil,'TAG_POSX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0301,STR0301,STR0301,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Posicao em X
					STR0301,STR0301,STR0301,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Posicao em X
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAG',Nil,'TAG_POSY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0302,STR0302,STR0302,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Posicao em Y
					STR0302,STR0302,STR0302,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Posicao em Y
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAG',Nil,'TAG_TAMX','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0303,STR0303,STR0303,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Largura
					STR0304,STR0304,STR0304,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Largura da Imagem
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAG',Nil,'TAG_TAMY','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0305,STR0305,STR0305,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Altura
					STR0306,STR0306,STR0306,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Altura da Imagem
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAG',Nil,'TAG_MOVBLO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0307,STR0307,STR0307,; //Tit. Port.,Tit.Esp.,Tit.Ing. 	//Movim. Bloq.
					STR0308,STR0308,STR0308,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Movimentação Bloqueada
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TAG',Nil,'TAG_ALERTX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0309,STR0309,STR0309,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Alerta em X
					STR0309,STR0309,STR0309,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Alerta em X
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TAG',Nil,'TAG_ALERTY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0310,STR0310,STR0310,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Alerta em Y
					STR0310,STR0310,STR0310,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Alerta em Y
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Bo	x Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	
	// Pontos de Coleta
		
	aAdd(aSX3,{	'TDB',Nil,'TDB_PLANTA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0296,STR0296,STR0296,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Planta Gráf.
					STR0297,STR0297,STR0297,;//Desc. Port.,Desc.Esp.,Desc.Ing. 	//Planta Gráfica
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,"2",M->TDB_PLANTA)',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_TIPIMG','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0298,STR0298,STR0298,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Tipo Imagem
					STR0299,STR0299,STR0299,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Tipo de Imagem
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Compilada;2=Diretório','1=Compilada;2=Diretório','1=Compilada;2=Diretório',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_IMAGEM','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0300,STR0300,STR0300,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Imagem
					STR0300,STR0300,STR0300,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Imagem
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_POSX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0301,STR0301,STR0301,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Posicao em X
					STR0301,STR0301,STR0301,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Posicao em X
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDB',Nil,'TDB_POSY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0302,STR0302,STR0302,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Posicao em Y
					STR0302,STR0302,STR0302,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Posicao em Y
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_TAMX','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0303,STR0303,STR0303,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Largura
					STR0304,STR0304,STR0304,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Largura da Imagem
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDB',Nil,'TDB_TAMY','N',7,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0305,STR0305,STR0305,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Altura
					STR0306,STR0306,STR0306,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Altura da Imagem
					'@E 9999.99',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDB',Nil,'TDB_MOVBLO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0307,STR0307,STR0307,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Movim. Bloq.
					STR0308,STR0308,STR0308,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Movimentação Bloqueada
					'',;//Picture
					'Pertence("12")',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'1=Sim;2=Não','1=Si;2=No','1=Yes;2=No',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_ALERTX','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0309,STR0309,STR0309,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Alerta em X
					STR0309,STR0309,STR0309,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Alerta em X
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDB',Nil,'TDB_ALERTY','N',4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0310,STR0310,STR0310,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//Alerta em Y
					STR0310,STR0310,STR0310,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//Alerta em Y
					'9999',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Bo	x Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	// Evento
							
	aAdd(aSX3,{"TAF",Nil,"TAF_EVESGA","C",250,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0311,STR0311,STR0311,; //Tit. Port.,Tit.Esp.,Tit.Ing.	//"Eventos PG" 
				STR0312,STR0312,STR0312,;//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Eventos da Planta Gráfica"
				'',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	//Relacionamentos
	aADD(aSX9, {"TAF","","TAG","TAF_CODEST+TAF_CODNIV","TAG_CODEST+TAG_CODNIV" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TDC","","TDB","TDC_CODPNT","TDB_CODIGO" ,"S","1","N"," ","S","S"})
	
												
	aAdd(aHelp,{"TAF_EVESGA",STR0313})	//"Conjunto de caracteres informando os eventos executados pela Planta Gráfica. Para o Módulo de Gestão Ambiental (SIGASGA)." 
					
	aAdd(aHelp,{'TAV_TIPIMG',STR0314}) //Tipo de imagem.
	aAdd(aHelp,{'TAV_IMAGEM',STR0315}) //Nome e extensão da imagem.
	aAdd(aHelp,{'TAG_POSX',STR0316}) 	//Posição em X da imagem na planta.
	aAdd(aHelp,{'TAV_POSY',STR0317})	// Posição em Y da imagem na planta.
	aAdd(aHelp,{'TAV_TAMX',STR0318}) 	//Largura da imagem.
	aAdd(aHelp,{'TAV_TAMY',STR0319}) 	//Altura da imagem.
	aAdd(aHelp,{'TAV_MOVBLO',STR0320}) //Indica se a imagem poderá ser movimentada em Modo de Edição. 1=Sim ; 2=Não
	aAdd(aHelp,{'TAV_PLANTA',STR0321})	//Indica se esta localização é uma Planta Gráfica. 1=Sim ; 2=Não
	aAdd(aHelp,{'TAV_ALERTX',STR0322}) //Posição em X do alerta sobre a imagem.
	aAdd(aHelp,{'TAV_ALERTY',STR0323}) //Posição em Y do alerta sobre a imagem.
	aAdd(aHelp,{'TAV_SEQUEN',STR0324}) //Campo sequencial da tabela.
	
	
	aAdd(aHelp,{'TAG_TIPIMG',STR0314}) //Tipo de imagem.
	aAdd(aHelp,{'TAG_IMAGEM',STR0315}) //Nome e extensão da imagem.
	aAdd(aHelp,{'TAG_POSX',STR0316}) 	//Posição em X da imagem na planta.
	aAdd(aHelp,{'TAG_POSY',STR0317}) 	//Posição em Y da imagem na planta.
	aAdd(aHelp,{'TAG_TAMX',STR0318})	//Largura da imagem.
	aAdd(aHelp,{'TAG_TAMY',STR0319}) 	//Altura da imagem.
	aAdd(aHelp,{'TAG_MOVBLO',STR0320}) //Indica se a imagem poderá ser movimentada em Modo de Edição. 1=Sim ; 2=Não
	aAdd(aHelp,{'TAG_PLANTA',STR0321}) //Indica se esta localização é uma Planta Gráfica. 1=Sim ; 2=Não
	aAdd(aHelp,{'TAG_ALERTX',STR0322}) //Posição em X do alerta sobre a imagem.
	aAdd(aHelp,{'TAG_ALERTY',STR0323}) //Posição em Y do alerta sobre a imagem.
	aAdd(aHelp,{'TAG_SEQUEN',STR0324}) //Campo sequencial da tabela
	
	
	aAdd(aHelp,{'TDB_TIPIMG',STR0314}) //Tipo de imagem.
	aAdd(aHelp,{'TDB_IMAGEM',STR0315}) //Nome e extensão da imagem.
	aAdd(aHelp,{'TDB_POSX',STR0316}) 	//Posição em X da imagem na planta.
	aAdd(aHelp,{'TDB_POSY',STR0317}) 	//Posição em Y da imagem na planta.
	aAdd(aHelp,{'TDB_TAMX',STR0318})	//Largura da imagem.
	aAdd(aHelp,{'TDB_TAMY',STR0319}) 	//Altura da imagem.
	aAdd(aHelp,{'TDB_MOVBLO',STR0320}) //Indica se a imagem poderá ser movimentada em Modo de Edição. 1=Sim ; 2=Não
	aAdd(aHelp,{'TDB_PLANTA',STR0321}) //Indica se esta localização é uma Planta Gráfica. 1=Sim ; 2=Não
	aAdd(aHelp,{'TDB_ALERTX',STR0322}) //Posição em X do alerta sobre a imagem.
	aAdd(aHelp,{'TDB_ALERTY',STR0323}) //Posição em Y do alerta sobre a imagem.
	
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA43FIN
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fSGA43FIN()

@author Gabriel Augusto Werlich	
@since 07/08/2014
@version MP11	
/*/
//---------------------------------------------------------------------
Static Function fSGA43FIN()
	
	dbSelectArea("TAF")
	dbSetOrder(2)
		
	dbSelectArea("TAV")
	dbSetOrder(1)
	dbGoTop()
	While !TAV->(Eof()) 
		If Empty(TAV->TAV_SEQUEN)
			RecLock("TAV",.F.)
			TAV->TAV_SEQUEN := "001"
			TAV->(MsUnLock())
		EndIf
		dbSkip()
	EndDo
	
	dbSelectArea("TAG")
	dbSetOrder(1)
	dbGoTop()
	While !TAG->(Eof()) 
		If Empty(TAG->TAG_SEQUEN)
			RecLock("TAG",.F.)
			TAG->TAG_SEQUEN := "001"
			TAG->(MsUnLock())
		EndIf
		dbSkip()
	EndDo
	
	dbSelectArea("TAF")
	dbSetOrder(1)
	dbGoTop()
	While !Eof() 
		If 	!Empty(TAF->TAF_MODSGA) .And. ;
				Empty(TAF->TAF_MODMNT)	.And. ;
				Empty(TAF->TAF_MODMDT)	.And. ;
				TAF->TAF_INDCON == "2"	.And. ;
				Empty(TAF->TAF_PLANTA)
				
			RecLock("TAF",.F.)
			TAF->TAF_PLANTA := "1"
			TAF->(MsUnLock())
		EndIf
		dbSkip()
	End
	
Return