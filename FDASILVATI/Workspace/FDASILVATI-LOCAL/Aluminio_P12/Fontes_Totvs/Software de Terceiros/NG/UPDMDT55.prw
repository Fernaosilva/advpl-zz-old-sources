#Include "Protheus.ch"
#Include "UPDMDTCH.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT55
Update para a tabela TNE

@author Felipe Helio dos Santos
@since 26/12/2012
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT55()
	//Modulo responsável pela atualizacao -- Obrigatório
	Local cModulo := "MDT"
	
	//Bloco de Codigo executado no inicio do update (por empresas). 
	//Utilizado para carregar arrays de atualizacao -- Obrigatório
	Local bPrepar := {|| UDMDT55INI() } 

	//Versao do update -- Pode ser nulo
	Local nVersao := 1
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return 
//---------------------------------------------------------------------
/*/{Protheus.doc} UDMDT55INI
Funcao que carrega variáveis para alteração do dicionário.

@author Felipe Helio dos Santos
@since 26/12/2012
/*/
//---------------------------------------------------------------------

Static Function UDMDT55INI()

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
	aAdd(aSX2,{"TNE"})
	
	//--------------------------------------------------------
	//Incluir Campo TNE_TETO
	//--------------------------------------------------------
		
	aAdd(aSX3,{	'TNE',Nil,'TNE_TETO','N',5,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0759,STR0759,STR0759,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Teto"###"Teto"###"Teto"
				STR0760,STR0760,STR0760,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Altura do pé direito em metros"###"Altura do pé direito em metros"###"Altura do pé direito em metros"
				'99.99',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
	//--------------------------------------------------------
	//Incluir Campo TNE_PAREDE
	//--------------------------------------------------------				
        aAdd(aSX3,{	'TNE',Nil,'TNE_PAREDE','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0814,STR0814,STR0814,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Paredes"###"Paredes"###"Paredes"
				STR0815,STR0815,STR0815,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipos de Paredes"###"Tipos de Paredes"###"Tipos de Paredes"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0763,'','',;//Box Port.,Box Esp.,Box Ing. //"1=Alvenaria;2=Madeira;3=Vidro;4=Ferro;5=Gesso;6=Papelão;9=Outros"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr			
				
				
 	//--------------------------------------------------------
	//Incluir Campo TNE_PORTAS
	//--------------------------------------------------------				
        aAdd(aSX3,{	'TNE',Nil,'TNE_PORTAS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0761,STR0761,STR0761,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Portas"###"Portas"###"Portas"
				STR0762,STR0762,STR0762,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipos Portas"###"Tipos Portas"###"Tipos Portas"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0763,'','',;//Box Port.,Box Esp.,Box Ing. //"1=Alvenaria;2=Madeira;3=Vidro;4=Ferro;5=Gesso;6=Papelão;9=Outros"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
	//--------------------------------------------------------
	//Incluir Campo TNE_JANELA
	//--------------------------------------------------------
		
	aAdd(aSX3,{	'TNE',Nil,'TNE_JANELA','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0764,STR0764,STR0764,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Janelas"###"Janelas"###"Janelas"
				STR0765,STR0765,STR0765,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipos de Janelas"###"Tipos de Janelas"###"Tipos de Janelas"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0766,'','',;//Box Port.,Box Esp.,Box Ing. //"1=Vidro;2=Metal;3=Madeira;4=Acrílico;5=Plástico;6=Outros;"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
	//--------------------------------------------------------
	//Incluir Campo TNE_ILUMIN
	//--------------------------------------------------------
		
	aAdd(aSX3,{	'TNE',Nil,'TNE_ILUMIN','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0816,STR0816,STR0816,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Iluminação"###"Iluminação"###"Iluminação"
				STR0817,STR0817,STR0817,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipos de Iluminação"###"Tipos de Iluminação"###"Tipos de Iluminação"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0818,'','',;//Box Port.,Box Esp.,Box Ing. //"1=Luzes Fluorescentes;2=Luzes Incandescentes;3=Mistas;4=Outras"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
 	//--------------------------------------------------------
	//Incluir Campo TNE_PISO
	//--------------------------------------------------------				
        aAdd(aSX3,{	'TNE',Nil,'TNE_PISO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0767,STR0767,STR0767,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Piso"###"Piso"###"Piso"
				STR0768,STR0768,STR0768,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo do Piso"###"Tipo do Piso"###"Tipo do Piso"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0769,'','',;//Box Port.,Box Esp.,Box Ing. //"1=Cerâmicas;2=Paviflex;3=Cimento;4=Manta Vinílica;5=Carpete/Forração;6=Vidro;7=Emborrachado;9=Outros"
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
	//--------------------------------------------------------
	//Incluir Campo TNE_MAQUIN
	//--------------------------------------------------------
								
	aAdd(aSX3,{	'TNE',Nil,'TNE_MAQUIN','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0770,STR0770,STR0770,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Maquinas"###"Maquinas"###"Maquinas"
				STR0771,STR0771,STR0771,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Maquinas e Equipamentos"###"Maquinas e Equipamentos"###"Maquinas e Equipamentos"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
    //--------------------------------------------------------
	//Incluir Helps
	//--------------------------------------------------------	
		
		aAdd(aHelp,{"TNE_TETO"    ,STR0772,,," "})//"Informar a altura do pé direito do ambiente, ex.: 2,10 metros."	
		aAdd(aHelp,{"TNE_PAREDE"  ,STR0812,,," "})//"Tipos de Paredes, podendo ser: 1=Alvenaria;2=Madeira;3=Vidro;4=Ferro;5=Gesso;6=Papelão;7=Outros."	
		aAdd(aHelp,{"TNE_PORTAS"  ,STR0773,,," "})//"Tipos de Portas, podendo ser: 1=Alvenaria;2=Madeira;3=Vidro;4=Ferro;5=Gesso;6=Papelão;7=Outros."	
		aAdd(aHelp,{"TNE_JANELA"  ,STR0774,,," "})//"Tipos de Janelas podendo ser: 1=Vidro;2=Metal;3=Madeira;4=Acrílico;5=Plástico;6=Outros;"				 				
		aAdd(aHelp,{"TNE_ILUMIN" ,STR0813,,," "})//"Tipos de Iluminação, podendo ser: 1=Luzes;2=Fluorescentes;3=Luzes;4=Incandescentes;5=Mistas;6=Outras."
		aAdd(aHelp,{"TNE_PISO"    ,STR0775,,," "})//"Tipos de Pisos, podendo ser: 1=Cerâmica;2=Paviflex;3=Cimento;4=Manta Vinílica;5=Carpete/Forração;6=Vidro;7=Emborrachado;8=Outros."
		aAdd(aHelp,{"TNE_MAQUIN"  ,STR0776,,," "})//"Descrever os principais equipamentos e máquinas existentes no ambiente físico."	
Return 