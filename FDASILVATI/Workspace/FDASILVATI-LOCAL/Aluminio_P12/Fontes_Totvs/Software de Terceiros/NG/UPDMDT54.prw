#Include "Protheus.ch"
#Include "UPDMDTCH.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT54
Update para criar os campos TL6_MMVNG, TL6_VANTAG, TL6_MMEFTO, TL6_EFEITO, TL6_MMRCMC e TL6_RECOME

@author Felipe Helio dos Santos
@since 19/12/2012
@return Nil
/*/
//---------------------------------------------------------------------

User Function UPDMDT54()
	//Modulo responsável pela atualizacao -- Obrigatório
	Local cModulo := "MDT"
	
	//Bloco de Codigo executado no inicio do update (por empresas).
	//Utilizado para carregar arrays de atualizacao -- Obrigatório
	Local bPrepar := {|| UPDMDTINI() } 

	//Versao do update -- Pode ser nulo
	Local nVersao := 1
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return 
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTINI
Funcao que carrega variáveis para alteração do dicionário.

@author Felipe Helio dos Santos
@since 19/12/2012
/*/
//---------------------------------------------------------------------

Static Function UPDMDTINI()

	//-------------------------------------------
	//Variáveis PRIVATE utilizadas pelo NGCRIUPD
	//-------------------------------------------
	aHelp:= {} //-> Array contendo Helps para Inclusao/Alteracao
	aSIX := {} //-> Array contendo Indices para Inclusao/Alteracao
	aSX2 := {} //-> Array contendo Tabelas para Inclusao/Alteracao	
	aSX3 := {} //-> Array contendo Campos para Inclusao/Alteracao
	aSX6 := {} //-> Array contendo Parametros para inclusao
	aSX7 := {} //-> Array contendo Gatilhos para inclusao
	aSX9 := {} //-> Array contendo relacionamento entre tabelas
	aSXA := {} //-> Array contendo Identificacao do Folder SXA
	aSXB := {} //-> Array contendo Consultas para inclusao
	
	aSx3Alter := {} //-> Array contendo Campos para Alteracao
	aSx7Alter := {} //-> Array contendo Campos para Alteracao
	

	//--------------------------
	//Cria ou altera tabela SX2
	//--------------------------
	aAdd(aSX2,{"TL6"})
	
	//--------------------------------------------------------
	//Incluir Campo TL6_MMVNG
	//--------------------------------------------------------
		
	aAdd(aSX3,{	'TL6','','TL6_MMVNG','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0750,STR0750,STR0750,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Vantagens"###"Vantagens"###"Vantagens"
				STR0750,STR0750,STR0750,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Vantagens"###"Vantagens"###"Vantagens"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
 	//--------------------------------------------------------
	//Incluir Campo TL6_VANTAG
	//--------------------------------------------------------				
        aAdd(aSX3,{	'TL6','','TL6_VANTAG','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0750,STR0750,STR0750,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Vantagens"###"Vantagens"###"Vantagens"
				STR0751,STR0751,STR0751,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição das Vantagens"###"Descrição das Vantagens"###"Descrição das Vantagens"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TL6->TL6_MMVNG,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
	//--------------------------------------------------------
	//Incluir Campo TL6_MMEFTO
	//--------------------------------------------------------
		
	aAdd(aSX3,{	'TL6','','TL6_MMEFTO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0752,STR0752,STR0752,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Efeitos"###"Efeitos"###"Efeitos"
				STR0752,STR0752,STR0752,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Efeitos"###"Efeitos"###"Efeitos"
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
 	//--------------------------------------------------------
	//Incluir Campo TL6_EFEITO
	//--------------------------------------------------------				
        aAdd(aSX3,{	'TL6','','TL6_EFEITO','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0752,STR0752,STR0752,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Efeitos"###"Efeitos"###"Efeitos"
				STR0753,STR0753,STR0753,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição dos Efeitos"###"Descrição dos Efeitos"###"Descrição dos Efeitos"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TL6->TL6_MMEFTO,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
	//--------------------------------------------------------
	//Incluir Campo TL6_MMRCMC
	//--------------------------------------------------------
		
	aAdd(aSX3,{	'TL6','','TL6_MMRCMC','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0754,STR0754,STR0754,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Recom. Imp."###"Recom. Imp."###"Recom. Imp."
				STR0754,STR0754,STR0754,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Recom. Imp."###"Recom. Imp."###"Recom. Imp."
				'@!',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
								
 	//--------------------------------------------------------
	//Incluir Campo TL6_RECOME
	//--------------------------------------------------------				
        aAdd(aSX3,{	'TL6','','TL6_RECOME','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0754,STR0754,STR0754,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Recom. Imp."###"Recom. Imp."###"Recom. Imp."
				STR0755,STR0755,STR0755,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Recomendacoes Importantes"###"Recomendacoes Importantes"###"Recomendacoes Importantes"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TL6->TL6_MMRCMC,80))',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr			
			
    //--------------------------------------------------------
	//Incluir Helps
	//--------------------------------------------------------	
		
		aAdd(aHelp,{"TL6_MMVNG" ,STR0809,,," "}) //"Indica o código de relacionamento do campo memo de Vantagens com a tabela 'SYP'."
		aAdd(aHelp,{"TL6_VANTAG",STR0756,,," "}) //"Descrição das vantagens da vacina."	
		aAdd(aHelp,{"TL6_MMEFTO",STR0810,,," "}) //"Indica o código de relacionamento do campo memo de Efeitos com a tabela 'SYP'."
		aAdd(aHelp,{"TL6_EFEITO",STR0757,,," "}) //"Descrição dos efeitos da vacina."	
		aAdd(aHelp,{"TL6_MMRCMC",STR0811,,," "}) //"Indica o código de relacionamento do campo memo de Recom. Imp. com a tabela 'SYP'."
		aAdd(aHelp,{"TL6_RECOME",STR0758,,," "}) //"Descrição das recomendações da vacina."				
						 				
							
Return 