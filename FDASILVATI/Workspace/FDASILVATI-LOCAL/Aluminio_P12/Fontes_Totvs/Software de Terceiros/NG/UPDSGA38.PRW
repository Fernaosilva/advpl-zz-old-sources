#INCLUDE "UPDSGACH1.CH"
#Include "Protheus.ch"

#define UPDVERSAO nVersao
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA38
Inclusao de tabelas,campos.   

@author  Gabriel Augusto Werlich
@since   19/02/2014
@version P11
@return  
/*/
//---------------------------------------------------------------------
User Function UPDSGA38()

	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA38INI() }
	Local nVersao := 1

	NGCriaUpd( cModulo,bPrepar,nVersao )

Return 
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA38INI
Funcao que carrega variaveis para inclusão de dados no dicionario. 

@author  Gabriel Augusto Werlich
@since   19/02/2014
@version P11
@return  
/*/
//---------------------------------------------------------------------
Static Function UPDSGA38INI()

	aSIX 	  := {}
	aHelp	  := {}
	aSXB	  := {}
	aSX2 	  := {}
	aSX3 	  := {}
	aSX7 	  := {}
	aSX9 	  := {}
	
		
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	
	aAdd(aSX2,{'TH1' ,Nil ,STR0249 ,STR0249,STR0249 ,"C","TH1_FILIAL+TH1_CODROT"})//"Rotas de Coleta"
	aAdd(aSX2,{'TH2' ,Nil ,STR0250 ,STR0250,STR0250 ,"C","TH2_FILIAL+TH2_CODROT+TH2_CODORD+TH2_CODLOC+TH2_CODPTO"})//"Pontos de Coleta x Rota"
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	
	aAdd(aSix,{"TH1","1","TH1_FILIAL+TH1_CODROT"	,STR0229,STR0229,STR0229,"S","S"}) //"Rota"###"Rota"###"Rota"
	aAdd(aSix,{"TH2","1","TH2_FILIAL+TH2_CODROT+TH2_CODORD+TH2_CODLOC+TH2_CODPTO",STR0251,STR0251,STR0251,"S","S"}) //"Rota + Ordem + Localização + Ponto Coleta"

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	
	
	///////////////////////////////////////
	///////////////// TH1 /////////////////
	///////////////////////////////////////
				
	aAdd(aSX3,{"TH1","01","TH1_FILIAL","C",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
              STR0068,STR0068,STR0068,;			//Tit. Port.,Tit.Esp.,Tit.Ing. 		//Filial
              STR0069,STR0069,STR0069,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//Filial do Sistema
              "@!",;									//Picture
              "" ,;									//Valid
              X3_NAOUSADO_USADO,;					//Usado
              "" ,;									//Relacao
              "",1,X3_NAOUSADO_RESERV,"","",;    //F3,Nivel,Reserv,Check,Trigger
              "S","N","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
              "",;									//VldUser
              "","","",;								//Box Port.,Box Esp.,Box Ing.
              "S","","","33",""})					//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TH1","02","TH1_CODROT","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0229,STR0229,STR0229,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//Rota
				STR0230,STR0230,STR0230,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//Código Rota
				"@!",;									//Picture
				"ExistChav('TH1')",;					//Valid
				X3_NAOALTERA_USADO,;					//Usado
				"",;									//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{"TH1","03","TH1_DESROT","C",30,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//Descrição
				STR0291,STR0291,STR0291,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//Descrição da Rota
				"@!",;									//Picture
				"ExistChav('TH1')",;					//Valid
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
	aAdd(aSX3,{"TH1","04","TH1_RESPON","C",16,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0231,STR0231,STR0231,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//Elaborador
				STR0232,STR0232,STR0232,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//Elaborador da Rota
				"@!",;									//Picture
				"ExistCPO('QAA',M->TH1_RESPON)",;	//Valid
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"QAA",1,X3_USADO_RESERV,"","S",;	//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{"TH1","05","TH1_NOMRES","C",30,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0234,STR0234,STR0234,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//Nome
				STR0235,STR0235,STR0235,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//Nome do Elaborador
				"@!",;									//Picture
				"",;									//Valid
				X3_EMUSO_USADO,;						//Usado
              "IF(!INCLUI,POSICIONE('QAA',1,XFILIAL('QAA')+TH1->TH1_RESPON,'QAA_NOME'),'')" ,; //Relacao         
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","V","V","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","IF(QAA->(DBSEEK(XFILIAL('QAA')+TH1->TH1_RESPON)),QAA->QAA_NOME,'')","","",;	//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	//Armazena as opções	do campo de periodicidade 		
	cCombo := "1=" + STR0265 + ";2=" + STR0266 + ";3=" + STR0267 + ";4=" + STR0268 //"Minutos" + "Horas" + "Dias" + "Mês"
	
	aAdd(aSX3,{"TH1","06","TH1_NTEMPO","N",4,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0239,STR0239,STR0239,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//Tempo
				STR0240,STR0240,STR0240,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//Tempo da Rota
				"9999",;								//Picture
				"",;									//Valid
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
	
	aAdd(aSX3,{"TH1","07","TH1_PRDCD","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0237,STR0237,STR0237,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//Period.
				STR0238,STR0238,STR0238,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Periodicidade da Rota"
				"@!",;									//Picture
				"Pertence('1234')",;					//Valid
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				cCombo,cCombo,cCombo,;				//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

				
	aAdd(aSX3,{"TH1","08","TH1_OBSERV","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0241,STR0241,STR0241,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Observação"
				STR0242,STR0242,STR0242,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Observação da Rota"
				"@!",;									//Picture
				"",;									//Valid
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TH1","09","TH1_DATELA","D",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0233,STR0233,STR0233,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Dt. Elabor."
				STR0294,STR0294,STR0294,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Data Elaboração"
				"",;									//Picture
				"",;									//Valid
				X3_EMUSO_USADO,;						//Usado
				"dDataBase",;							//Relacao
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	///////////////////////////////////////
	///////////////// TH2 /////////////////
	///////////////////////////////////////

	aAdd(aSX3,{"TH2","01","TH2_FILIAL","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
              STR0068,STR0068,STR0068,;			//Tit. Port.,Tit.Esp.,Tit.Ing. 		//Filial
              STR0069,STR0069,STR0069,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//Filial do Sistema
              "@!",;									//Picture
              "" ,;									//Valid
              X3_NAOUSADO_USADO,;					//Usado
              "" ,;									//Relacao
              "",1,X3_NAOUSADO_RESERV," "," ",;	//F3,Nivel,Reserv,Check,Trigger
              "","N","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
              " ",;									//VldUser
              "","","",;								//Box Port.,Box Esp.,Box Ing.
              "S","","","",""})						//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TH2","02","TH2_CODROT","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0230,STR0230,STR0230,;			//Tit. Port.,Tit.Esp.,Tit.Ing.		//"Rota"
				STR0230,STR0230,STR0230,;			//Desc. Port.,Desc.Esp.,Desc.Ing.	//"Rota"
				"@!",;									//Picture
				"",;									//Valid
				X3_NAOUSADO_USADO,;					//Usado
				"",;									//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","N","V","R","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TH2","03","TH2_CODORD","C",3,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais   
				STR0288,STR0288,STR0288,;			//Tit. Port.,Tit.Esp.,Tit.Ing.			//"Ordem"
				STR0289,STR0289,STR0289,;			//Desc. Port.,Desc.Esp.,Desc.Ing.		//"Sequência de ordenação"
				"@!",;									//Picture
				"SGA495VLOR()",;						//Valid
				X3_EMUSO_USADO,;						//Usado
				"SGA495RLOR()",;	 					//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","SGA495WNOR()","","","",;		//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TH2","04","TH2_CODLOC","C",3,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0236,STR0236,STR0236,;			//Tit. Port.,Tit.Esp.,Tit.Ing.			//"Localização"
				STR0246,STR0246,STR0246,;			//Desc. Port.,Desc.Esp.,Desc.Ing.		//"Código da Localização"
				"@!",;									//Picture
				"SGA495VLOC()",;						//Valid	
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"SGATAF",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{"TH2","05","TH2_DESLOC","C",56,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,;			//Tit. Port.,Tit.Esp.,Tit.Ing.			//"Descrição"
				STR0245,STR0245,STR0245,;			//Desc. Port.,Desc.Esp.,Desc.Ing.		//"Descrição da Localização"
				"@!",;									//Picture
				"",;									//Valid
				X3_EMUSO_USADO,;						//Usado
				"POSICIONE('TAF',2,XFILIAL('TAF')+'001'+TH2->TH2_CODLOC,'TAF_NOMNIV')",;//Relacao      
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","V","V","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{"TH2","06","TH2_CODPTO","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0247,STR0247,STR0247,;			//Tit. Port.,Tit.Esp.,Tit.Ing.			//"Ponto Coleta"
				STR0248,STR0248,STR0248,;			//Desc. Port.,Desc.Esp.,Desc.Ing.		//"Código do Ponto de Coleta"
				"@!",;									//Picture
				"SGA495VPCL()",;						//Valid
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"TH2",1,X3_OBRIGAT_RESERV,"","S",;	//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","SGA495WHLC()","","","",;		//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"TH2","07","TH2_DESPTO","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0172,STR0172,STR0172,;			//Tit. Port.,Tit.Esp.,Tit.Ing.			//"Descrição"
				STR0264,STR0264,STR0264,;			//Desc. Port.,Desc.Esp.,Desc.Ing. 		//"Descrição do ponto de coleta."
				"@!",;									//Picture
				"",;									//Valid
				X3_EMUSO_USADO,;						//Usado
				"POSICIONE('TDB',1,XFILIAL('TDB')+TH2->TH2_CODLOC+TH2->TH2_CODPTO,'TDB_DESCRI')",;   	//Relacao        
				"",1,X3_USADO_RESERV,"","",;		//F3,Nivel,Reserv,Check,Trigger
				"","S","V","V","",;					//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				"","","",;								//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"S","","","","",""})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//Help
	aAdd(aHelp,{"TH1_FILIAL",STR0252}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TH1_CODROT",STR0253}) //"Informe o código que caracteriza uma rota para o ponto de coleta."
	aAdd(aHelp,{"TH1_DESROT",STR0290}) //"Informe uma descrição para a rota dos pontos de coleta."
	aAdd(aHelp,{"TH1_RESPON",STR0254}) //"Informe o código do elaborador da rota dos pontos de coleta."
	aAdd(aHelp,{"TH1_NOMRES",STR0255}) //"Nome do responsável por elaborar a rota dos pontos de coleta."
	aAdd(aHelp,{ "TH1_PRDCD", STR0256 + CRLF + ; //"Informe qual será o tipo de peridiocidade que será definido. (Minutos;Horas;Dias;Mês)"
         "1 - " + STR0265 + CRLF + ; 
         "2 - " + STR0266 + CRLF + ;
         "3 - " + STR0267 + CRLF + ;
         "4 - " + STR0268 })   
	aAdd(aHelp,{"TH1_NTEMPO",STR0257}) //"Informe qual será o tempo da periodicidade."
	aAdd(aHelp,{"TH1_OBSERV",STR0258}) //"Se necessário, inclua alguma observação sobre a rota."
	aAdd(aHelp,{"TH1_DATELA",STR0294}) //"Data de elaboração da rota."
	
	
	aAdd(aHelp,{"TH2_FILIAL",STR0252}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TH2_CODROT",STR0260}) //"Código para vincular uma rota para o ponto de coleta."
	aAdd(aHelp,{"TH2_CODORD",STR0293}) //"Campo de ordem. É possível manipular a sequência de ordem se houver necessidade, para alterar uma sequência basta alterar o campo de ordem para definir uma nova posição na lista." 
	aAdd(aHelp,{"TH2_CODLOC",STR0261}) //"Informe o código da Localização na Estrutura Organizacional. Tecla [F3] Disponível."
	aAdd(aHelp,{"TH2_DESLOC",STR0262}) //"Descrição da Localização da Estrutura Organizacional."
	aAdd(aHelp,{"TH2_CODPTO",STR0263}) //"Informe o código do ponto de coleta que seja vinculado á Localização da Estrutura Organizacional. Tecla [F3] Disponível."     
	aAdd(aHelp,{"TH2_DESPTO",STR0264}) //"Descrição do ponto de coleta."

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º            	
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
		//     dominio        seq        regra		  						contradominio tipo, pos ,alias,ind,  				chave      	         	,	,propriedade
	aAdd(aSX7,{"TH1_RESPON" ,"001" ,"QAA->QAA_NOME"  					,"TH1_NOMRES"	,"P" ,"S" ,"QAA", 1 ,"xFilial('QAA')+M->TH1_RESPON" 			,"","S"})
	aAdd(aSX7,{"TH2_CODLOC" ,"001" ,"TAF->TAF_NOMNIV"					,"TH2_DESLOC"	,"P" ,"S" ,"TAF", 2 ,"xFilial('TAF')+'001'+M->TH2_CODLOC" 	,"","S"})
	aAdd(aSX7,{"TH2_CODLOC" ,"002" ,"Space(Len(TH2->TH2_CODPTO))"		,"TH2_CODPTO"	,"P" ,"N" ,""	  , 0 ,"" 											,"","S"})
	aAdd(aSX7,{"TH2_CODLOC" ,"003" ,"Space(Len(TAF->TAF_NOMNIV))"		,"TH2_DESPTO"	,"P" ,"N" ,""   , 0 ,"" 											,"","S"})
	aAdd(aSX7,{"TH2_CODPTO" ,"001" ,"TDB->TDB_DESCRI"					,"TH2_DESPTO"	,"P" ,"S" ,"TDB", 1 ,"SGA495GTPC()" 							,"","S"})	
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX9 º            	
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
				
	aADD(aSX9, {"QAA","  ","TH1","QAA_MAT"					,"TH1_RESPON"				 ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TAF","  ","TH2","TAF_CODNIV"				,"TH2_CODLOC"				 ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TDB","  ","TH2","TDB_DEPTO+TDB_CODIGO"	,"TH2_CODLOC+TH2_CODPTO"	 ,"S","1","N"," ","S","S"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º            	
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	
	aADD(aSXB,{"TH1","1","01","DB",STR0269	,STR0269	,STR0269 	,"TH1"				 	}) //"Pontos de Coleta"
	aADD(aSXB,{"TH1","2","01","01",STR0229	,STR0229	,STR0229 	,""					 	}) //"Rota"
	aADD(aSXB,{"TH1","4","01","01",STR0229	,STR0229	,STR0229 	,"TH1_CODROT"		 	}) //"Rota"  
  //aADD(aSXB,{"TH1","4","01","02",STR0292,STR0292	,STR0292 	,"TH1_DESROT"		 	}) //"Desc.Rota" 
	aADD(aSXB,{"TH1","5","01",""  ,""		,""			,""			,"TH1->TH1_CODROT" 	})	
	
	aADD(aSXB,{"TH2","1","01","DB",STR0269	,STR0269	,STR0269 	,"TDB"				 	}) //"Pontos de Coleta"
	aADD(aSXB,{"TH2","2","01","01",STR0270	,STR0270	,STR0270 	,""					 	}) //"Localizacao+codigo"
	aADD(aSXB,{"TH2","4","01","01",STR0271	,STR0271	,STR0271 	,"TDB_DEPTO"		 	}) //"Localizacao"
	aADD(aSXB,{"TH2","4","01","02",STR0067	,STR0067	,STR0067 	,"TDB_CODIGO"		 	}) //"Codigo" 
	aADD(aSXB,{"TH2","4","01","03",STR0273	,STR0273	,STR0273 	,"TDB_DESCRI"		 	}) //"Descricao"  
	aADD(aSXB,{"TH2","5","01",""  ,""		,""			,""			,"TDB->TDB_CODIGO" 	})	
	aADD(aSXB,{"TH2","6","01",""  ,""	  	,""			,""		 	,"SGA495FPTO()"	 	})		

Return