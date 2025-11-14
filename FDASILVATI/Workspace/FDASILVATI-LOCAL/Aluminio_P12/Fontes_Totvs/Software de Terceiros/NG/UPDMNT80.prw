#Include "Protheus.ch"
// #Include "UPDMNTCH.ch"

/*
Implementação da Parte Diária OAS no Padrão SIGAMNT
ZB0 - Atividades OAS1A001
	TV0 - MNTA850

ZB2 - Parte Diária OAS1A003
	TV1 - MNTA851

ZB3 - Atividades da Parte Diária
	TV2 - MNTA851
*/

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT80
Atualiza Dicionário para implementação de Parte Diária.

@author Vitor Emanuel Batista
@since 20/04/2013
@version P11
/*/
//---------------------------------------------------------------------

User Function UPDMNT80()

	Local cModulo := "MNT"
	Local bPrepar := { || fMNT80INI() }
	Local nVersao := 3
	Local bFinish := { || fMNT80FIM() }

	NGCriaUpd( cModulo,bPrepar,nVersao,bFinish )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fMNT80INI
Define as mudancas a serem feitas nos dicionários.

@author Vitor Emanuel Batista
@since 20/04/2013
@version P11
/*/
//---------------------------------------------------------------------

Static Function fMNT80INI()

	aSX2      := {}
	aSIX      := {}
	aSX3      := {}
	aSX6      := {}
	aSX7      := {}
	aSX9      := {}
	aSXB      := {}
	aHelp     := {}
	aSX3Alter := {}

	//----------------
	// Criação de SX2
	//----------------

		aAdd( aSX2,{ "TV0",Nil,"Cadastro de Atividades","Cadastro de Atividades","Cadastro de Atividades","C","TV0_FILIAL+TV0_CODATI" } )
		aAdd( aSX2,{ "TV1",Nil,"Parte Diária","Parte Diária","Parte Diária","E","TV1_FILIAL+TV1_EMPRES+TV1_CODBEM+DTOS( TV1_DTSERV )+TV1_TURNO+TV1_HRINI+TV1_HRFIM" } )
		aAdd( aSX2,{ "TV2",Nil,"Registro das Atividades","Registro das Atividades","Registro das Atividades","E","TV2_FILIAL + TV2_EMPRES + TV2_CODBEM + DTOS(TV2_DTSERV) + TV2_SEQREL" } )
																																
	//----------------------
	// Preparando SX2
	//----------------------

		aAdd( aSX2,{ "ST6" } )
		aAdd( aSX2,{ "ST9" } )
		aAdd( aSX2,{ "TQR" } )

	//--------------------
	// Atualização de SIX
	//--------------------

		aAdd( aSIX,{ "TV0","1","TV0_FILIAL+TV0_CODATI","Atividade","Atividade","Atividade","S","S" } )
		aAdd( aSIX,{ "TV1","1","TV1_FILIAL+TV1_EMPRES+TV1_CODBEM+DTOS( TV1_DTSERV )+TV1_TURNO+TV1_HRINI+TV1_HRFIM","Empresa + Bem + Data Serviço + Turno + Hora Inicial + Hora Fim","Filial + Empresa + Bem + Data Serviço + Turno + Hora Inicial + Hora Fim","Filial + Empresa + Bem + Data Serviço + Turno + Hora Inicial + Hora Fim","S","S" } )
		aAdd( aSIX,{ "TV1","2","TV1_FILIAL+TV1_INDERR+TV1_CODBEM+DTOS( TV1_DTSERV )+TV1_TURNO+TV1_HRINI+TV1_HRFIM","Indica Erro + Bem + Data Serviço + Turno + Hora Inicial + Hora Fim","Filial + Indica Erro + Bem + Data Serviço + Turno + Hora Inicial + Hora Fim","Filial + Indica Erro + Bem + Data Serviço + Turno + Hora Inicial + Hora Fim","S","s" } )
		aAdd( aSIX,{ "TV2","1","TV2_FILIAL+TV2_EMPRES+TV2_CODBEM+DTOS( TV2_DTSERV )+TV2_TURNO+TV2_PDIHRI+TV2_PDIHRF+TV2_HRINI+TV2_CODATI","Filial + Empresa + Bem + Data Serviço + Turno + Hora Inicio Pt.Diaria + Hora Fim Pt.Diaria + Hora Inicial + Atvidade","Filial + Empresa + Bem + Data Serviço + Turno + Hora Inicio Pt.Diaria + Hora Fim Pt.Diaria + Hora Inicial + Atvidade","Filial + Empresa + Bem + Data Serviço + Turno + Hora Inicio Pt.Diaria + Hora Fim Pt.Diaria + Hora Inicial + Atvidade","S","S" } )
		aAdd( aSIX,{ "TV2","2","TV2_FILIAL+TV2_CODATI","Atividade","Atividade","Atividade","S","S" } )
		aAdd( aSIX,{ "TV2","3","TV2_FILIAL+TV2_CODFRE","Frente de Trabalho","Frente","Frente","S","S" } )
		aAdd( aSIX,{ "TV2","4","TV2_FILIAL + TV2_EMPRES + TV2_CODBEM + DTOS(TV2_DTSERV) + TV2_SEQREL", "Registro das Atividades", "Registro das Atividades", "Registro das Atividades", "S", "S"}) 
		aAdd( aSIX,{ "ST9","I","T9_BARCODE+T9_FILIAL+T9_CODBEM","Cód. Barra + Filial + Bem","Cód. Barra + Filial + Bem","Cód. Barra + Filial + Bem","S","S"})
		
	//--------------------
	// Atualização de SXB
	//--------------------

		aAdd( aSXB,{ "TV0","1","01","DB","Atividades","Atividades","Atividades","TV0"             } )
		aAdd( aSXB,{ "TV0","2","01","01","Atividade" ,"Atividade" ,"Atividade" ," "               } )
		aAdd( aSXB,{ "TV0","4","01","01","Atividade" ,"Atividade" ,"Atividade" ,"TV0_CODATI"      } )
		aAdd( aSXB,{ "TV0","4","01","02","Descricao" ,"Descricao" ,"Descricao" ,"TV0_NOME"        } )
		aAdd( aSXB,{ "TV0","5","01","  ","         " ,"         " ,"         " ,"TV0->TV0_CODATI" } )

		aAdd( aSXB,{ "ST9PT","1","01","DB","Bens"         ,"Bens"         ,"Bens"         ,"ST9"                                     } )
		aAdd( aSXB,{ "ST9PT","2","01","01","Codigo"       ,"Codigo"       ,"Codigo"       ,""	                                     } )
		aAdd( aSXB,{ "ST9PT","2","02","05","Nome"         ,"Nome"         ,"Nome"         ,""	                                     } )
		aAdd( aSXB,{ "ST9PT","2","03","04","Familia"      ,"Familia"      ,"Familia"      ,""	                                     } )
		aAdd( aSXB,{ "ST9PT","3","01","01","Cadastra Novo","Cadastra Novo","Cadastra Novo","#MNTA080( ,.T. )#MNTA080( ,,RECNO(),1 )" } )
		aAdd( aSXB,{ "ST9PT","4","01","01","Codigo"       ,"Codigo"       ,"Codigo"       ,"T9_CODBEM"                               } )
		aAdd( aSXB,{ "ST9PT","4","01","02","Nome"         ,"Nome"         ,"Nome"         ,"T9_NOME"                                 } )
		aAdd( aSXB,{ "ST9PT","4","02","01","Codigo"       ,"Codigo"       ,"Codigo"       ,"T9_CODBEM"                               } )
		aAdd( aSXB,{ "ST9PT","4","02","02","Nome"         ,"Nome"         ,"Nome"         ,"T9_NOME"                                 } )
		aAdd( aSXB,{ "ST9PT","4","02","03","Familia"      ,"Familia"      ,"Familia"      ,"T9_CODFAMI"                              } )
		aAdd( aSXB,{ "ST9PT","4","03","02","Nome"         ,"Nome"         ,"Nome"         ,"T9_NOME"                                 } )
		aAdd( aSXB,{ "ST9PT","4","03","03","Familia"      ,"Familia"      ,"Familia"      ,"T9_CODFAMI"                              } )
		aAdd( aSXB,{ "ST9PT","5","01",""  ,""             ,""   		    ,               ,"ST9->T9_CODBEM"                          } )
		aAdd( aSXB,{ "ST9PT","6","01",""  ,""             ,""             ,               ,"ST9->T9_TEMCONT == 'S' .AND. ST9->T9_PARTEDI == '1'"                  } )

		aAdd( aSXB,{ "NGEMFI","1","01","DB","Empresa/Filial" ,"Empresa/Sucursal","Company/Branch","SM0"                           } )
		aAdd( aSXB,{ "NGEMFI","2","01","01","Empresa/Filial" ,"Empresa/Sucursal","Company/Branch",""	                          } )
		aAdd( aSXB,{ "NGEMFI","4","01","01","Empresa"        ,"Empresa"         ,"Company"       ,"M0_CODIGO"                     } )
		aAdd( aSXB,{ "NGEMFI","4","01","02","Cod.Filial"     ,"Cod.Sucursal"    ,"Branch code"   ,"M0_CODFIL"                     } )
		aAdd( aSXB,{ "NGEMFI","4","01","03","Filial	Sucursal","Branch"          ,""              ,"M0_FILIAL"                     } )
		aAdd( aSXB,{ "NGEMFI","4","01","04","Municipio"      ,"Municipio"       ,"City"          ,"M0_CIDENT"                     } )
		aAdd( aSXB,{ "NGEMFI","5","01",""  ,""		         ,""		        ,""              ,"SM0->M0_CODIGO+SM0->M0_CODFIL" } )

		aAdd( aSXB,{ "SM0MOB","1","01","DB","Filiais"  ,"Sucursales","Branches","SM0"                         } )
		aAdd( aSXB,{ "SM0MOB","2","01","01","Código"   ,"Codigo"    ,"Code"    ,""                            } )
		aAdd( aSXB,{ "SM0MOB","4","01","01","Código"   ,"Codigo"    ,"Code"    ,"M0_CODFIL"                   } )
		aAdd( aSXB,{ "SM0MOB","4","01","02","Filial"   ,"Sucursal"  ,"Branch"  ,"M0_FILIAL"                   } )
		aAdd( aSXB,{ "SM0MOB","4","01","03","Município","Municipio" ,"City"    ,"M0_CIDENT"                   } )
		aAdd( aSXB,{ "SM0MOB","5","01",""  ,""         ,""		    ,""        ,"SM0->M0_CODFIL"              } )
		aAdd( aSXB,{ "SM0MOB","6","01","01",""		   ,""          ,""        ,"SM0->M0_CODIGO = cGetEmpres" } )

	//---------------------
	// Atualização de SX3
	//---------------------

		//----------------------
		// TV0 - Atividades
		//----------------------

			aAdd( aSX3,{ "TV0","01","TV0_FILIAL","C",02,0,;      //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				          "Filial","Sucursal","Branch",;          //Tit. Port.,Tit.Esp.,Tit.Ing.
			           	 "Filial do Sistema","Sucursal","Branch of the System",;         //Desc. Port.,Desc.Esp.,Desc.Ing.
			           	 "@!",;                                                                                  //Picture
			           	 "" ,;                                                                                   //Valid
			           	 X3_NAOUSADO_USADO,;                                                               //Usado
			           	 " " ,;                                                                  //Relacao
			           	 " ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
			           	 " ","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
			           	 " ",;  // VldUser
			           	 " "," "," ",;  // Box Port.,Box Esp.,Box Ing.
			           	 " "," "," "," "," " } ) // PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV0",Nil,"TV0_CODATI","C",3,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Atividade","Atividade","Atividade",;
						 	"Atividade","Atividade","Atividade",;
						 	"@!",;				 						//Picture
						 	'ExistChav( "TV0",M->TV0_CODATI )' ,;											//Valid
						 	X3_NAOALTERA_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	" ",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV0",Nil,"TV0_NOME","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Descricao","Descricao","Descricao",;
						 	"Descricao da Atividade","Descricao da Atividade","Descricao da Atividade",;
						 	"@!",;				 						//Picture
						 	"" ,;											//Valid
						 	X3_EMUSO_USADO,;                  	//Usado
						 	"" ,;                  					//Relacao
						 	" ",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV0",Nil,"TV0_TIPHOR","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Tipo de Hora","Tipo de Hora","Tipo de Hora",;
						 	"Tipo de Hora","Tipo de Hora","Tipo de Hora",;
						 	"@!",;				 						//Picture
						 	"IIF( !Empty( M->TV0_TIPHOR ),Pertence( '1234' ),.T. )" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"1=Trabalhada;2=Chuva;3=Manutencao;4=Planejamento","1=Trabalhada;2=Chuva;3=Manutencao;4=Planejamento","1=Trabalhada;2=Chuva;3=Manutencao;4=Planejamento",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV0",Nil,"TV0_BITMAP","C",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Imagem","Imagem","Imagem",;
						 	"Imagem da Atividade","Imagem da Atividade","Imagem da Atividade",;
						 	"@!",;				 						//Picture
						 	" " ,;	//Valid
						 	X3_BITMAP_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_BITMAP_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

		//----------------------
		// TV1 - Parte Diária
		//----------------------

			aAdd( aSX3,{ "TV1","01","TV1_FILIAL","C",02,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			           	 "Filial","Sucursal","Branch",;          //Tit. Port.,Tit.Esp.,Tit.Ing.
			           	 "Filial do Sistema","Sucursal","Branch of the System",;         //Desc. Port.,Desc.Esp.,Desc.Ing.
			           	 "@!",;                                                                                  //Picture
			           	 "MNT851VLEF(2)" ,;                                                                                   //Valid
			           	 X3_NAOUSADO_USADO,;                                                               //Usado
			           	 "If( Inclui,xFilial( 'TV1' ),cGetFilial )" ,;                                                                  //Relacao
			           	 "SM0MOB",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
			           	 " ","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
			           	 " ",;                                           //VldUser
			           	 " "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
			           	 " ","WEMPFILTV1()"," ","033"," " } )                                                      //PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","02","TV1_EMPRES","C",02,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				         "Empresa","Empresa","Empresa",;          //Tit. Port.,Tit.Esp.,Tit.Ing.
			           	 "Empresa","Empresa","Empresa",;         //Desc. Port.,Desc.Esp.,Desc.Ing.
			           	 "@!",;                                                                                  //Picture
			           	 "MNT851VLEF()" ,;                                                                                   //Valid
			           	 X3_NAOUSADO_USADO,;                                                               //Usado
			           	 "If( Inclui,cEmpAnt,cGetEmpres )" ,;                                                                  //Relacao
			           	 "YM0",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
			           	 " ","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
			           	 " ",;                                           //VldUser
			           	 " "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
			           	 " ","WEMPFILTV1()"," "," "," " } )                                                      //PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","03","TV1_CODBEM","C",16,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Equipamento","Equipamento","Equipamento",;
						 	"Equipamento","Equipamento","Equipamento",;
						 	"@!",;				 						//Picture
						 	"MNT851VLCP('TV1_CODBEM')" ,;											//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"ST9PT",1,X3_OBRIGAT_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","04","TV1_NOME","C",20,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					     	"Nome","Nome","Nome",;
						 	"Nome do Equipamento","Nome do Equipamento","Nome do Equipamento",;
						 	"@!",;				 						//Picture
						 	"" ,;											//Valid
						 	X3_EMUSO_USADO,;                  	//Usado
						 	"Posicione('ST9',1,xFilial('ST9')+M->TV1_CODBEM,'T9_NOME')" ,; //Relacao
						 	" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","V","V"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," ","Posicione('ST9',1,xFilial('ST9')+TV1->TV1_CODBEM,'T9_NOME')"," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","05","TV1_PLACA","C",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Placa","Placa","Placa",;
						 	"Placa","Placa","Placa",;
						 	"@!",;				 						//Picture
						 	"MNT851VLCP('TV1_PLACA')" ,;											//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","06","TV1_TURNO","C",3,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Turno","Turno","Turno",;
						 	"Turno","Turno","Turno",;
						 	"@!",;				 						//Picture
						 	"MNT851VLCP('TV1_TURNO')",;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"SH7",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui .Or. ( M->TV1_INDERR == '1' )"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","07","TV1_DTSERV","D",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Data","Data","Data",;
						 	"Data Servico","Data Servico","Data Servico",;
						 	"99/99/9999",;				 						//Picture
						 	"MNT851VLCP('TV1_DTSERV')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"dDataBase" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","08","TV1_HREXI","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Exped. Inic.","Exped. Inic","Exped. Inic",;
						 	"Hora Inicio Expediente","Hora Inicio Expediente","Hora Inicio Expediente",;
						 	"99:99",;				 						//Picture
						 	" " ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","09","TV1_HREXF","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					     "Exped. Fim","Exped. Fim","Exped. Fim",;
						 	"Hora Final Expediente","Hora Final Expediente","Hora Final Expediente",;
						 	"99:99",;				 						//Picture
						 	" " ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","10","TV1_HRINI","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Hora Inicio","Hora Inicio","Hora Inicio",;
						 	"Hora Inicio Atividade","Hora Inicio Atividade","Hora Inicio Atividade",;
						 	"99:99",;				 						//Picture
						 	"MNT851VLCP('TV1_HRINI')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui .Or. ( M->TV1_INDERR == '1' )"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","11","TV1_CONINI","N",9,0,;	// Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Contad. Inic.","Contad. Inic.","Contad. Inic.",;
						 	"Contador Inicial","Contador Inicial","Contador Inicial",;
						 	"@E 999,999,999",;				 						//Picture
						 	"MNT851VLCP('TV1_CONINI')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui .Or. ( M->TV1_INDERR == '1' )"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","12","TV1_HRFIM","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Hora Final","Hora Final","Hora Final",;
						 	"Hora Final Atividade","Hora Final Atividade","Hora Final Atividade",;
						 	"99:99",;				 						//Picture
						 	"MNT851VLCP('TV1_HRFIM')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui .Or. ( M->TV1_INDERR == '1' )"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","13","TV1_CONFIM","N",9,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Contador Fim","Contador Fim","Contador Fim",;
						 	"Contador Final","Contador Final","Contador Final",;
						 	"@E 999,999,999",;				 						//Picture
						 	"MNT851VLCP('TV1_CONFIM')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","Inclui .Or. ( M->TV1_INDERR == '1' )"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","14","TV1_TERCEI","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Terceiro","Terceiro","Terceiro",;
						 	"Terceiro","Terceiro","Terceiro",;
						 	"@!",;				 						//Picture
						 	"MNT851VLCP('TV1_TERCEI')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"IF( Inclui,'2',TV1_TERCEI )" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","15","TV1_OPERAD","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Operador","Operador","Operador",;
						 	"Operador","Operador","Operador",;
						 	"@!",;				 						//Picture
				  	  		"MNT851VLCP('TV1_OPERAD')" ,;			//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"SRA",1,X3_OBRIGAT_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","If( M->TV1_TERCEI == '2',.T.,.F. )"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","16","TV1_NOMEOP","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Nome","Nome","Nome",;
						 	"Nome Operador","Nome Operador","Nome Operador",;
						 	"@!",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ","If( M->TV1_TERCEI == '1',.T.,.F. )"," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","17","TV1_OBS1","C",250,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Observação 1","Observação 1","Observação 1",;
						 	"Observação 1","Observação 1","Observação 1",;
						 	"@",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","18","TV1_OBS2","C",250,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Observação 2","Observação 2","Observação ",;
						 	"Observação 2","Observação 2","Observação 2",;
						 	"@",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","19","TV1_HRAMNT","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Horas MNT","Horas MNT","Horas MNT",;
						 	"Horas de Manutencao","Horas de Manutencao","Horas de Manutencao",;
						 	"99:99",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"If(Inclui,'00:00',TV1->TV1_HRAMNT)" ,;                  					//Relacao
						 	" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","20","TV1_HRATRA","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Horas Trab.","Horas Trab.","Horas Trab.",;
						 	"Horas Trabalhadas","Horas Trabalhadas","Horas Trabalhadas",;
						 	"99:99",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"If(Inclui,'00:00',TV1->TV1_HRATRA)" ,;                  					//Relacao
						 	" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","21","TV1_HRACHU","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Horas Chuva","Horas Chuva","Horas Chuva",;
						 	"Horas Parada Chuva","Horas Parada Chuva","Horas Parada Chuva",;
						 	"99:99",;				 						//Picture
						 	"" ,;	//Valid
					     X3_EMUSO_USADO,;           			//Usado
						 	"If(Inclui,'00:00',TV1->TV1_HRACHU)" ,;                  					//Relacao
						 	" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","22","TV1_HRAPLA","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Horas Plane.","Horas Plane.","Horas Plane.",;
						 	"Horas Planejamento","Horas Planejamento","Horas Planejamento",;
						 	"99:99",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"If(Inclui,'00:00',TV1->TV1_HRAPLA)" ,;                  					//Relacao
						 	" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV1","23","TV1_HRAEXP","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Horas Exped.","Horas Exped.","Horas Exped.",;//"Horas Exped."
					  	 	"Horas de Expediente","Horas de Expediente","Horas de Expediente",;//"Horas de Expediente"
					  	 	"99:99",;				 						//Picture
					  	 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"If(Inclui,'00:00',TV1->TV1_HRAEXP)" ,;                  					//Relacao
						 	" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder
			
			aAdd( aSx3,{ "TV1","24","TV1_INDERR","C",01,0,;					// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						 	"Possui erro?","Possui erro?","Possui erro?",;	// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Possui erro?"
						 	"Registro com erro","Registro com erro","Registro com erro",;	// Desc. Port., Desc.Esp., Desc.Ing. | ## "Registro com erro"
						 	"",;														// Picture
						 	"",;														// Valid
						 	X3_EMUSO_USADO,;										// Usado
						 	"If( Inclui,'2',TV1->TV1_INDERR )",;														// Relacao
						 	"",1,X3_USADO_RESERV,"","",;						// F3, Nivel, Reserv, Check, Trigger
						 	"S","N","A","R","",;									// Propri, Browse, Visual, Context, Obrigat
						 	"",;														// VldUser
						 	"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;	// Box Port.,Box Esp.,Box Ing. | ## "1=Sim;2=Não"
						 	"",".F.","","","",; 										// PictVar, When,Ini BRW, GRP SXG, Folder
						 	"N","","","","","" } ) 								// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

			aAdd( aSx3,{ "TV1","25","TV1_MSGERR","M",10,0,;					// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						 	"Erro Import.","Erro Import.","Erro Import.",;	// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Erro Import."
						 	"Erros de Importacao","Erros de Importacao","Erros de Importacao",;	// Desc. Port., Desc.Esp., Desc.Ing. | ## "Erros de Importacao"
						 	"",;														// Picture
						 	"",;														// Valid
						 	X3_EMUSO_USADO,;										// Usado
						 	"",;														// Relacao
						 	"",1,X3_USADO_RESERV,"","",;						// F3, Nivel, Reserv, Check, Trigger
						 	"S","N","V","R","",;									// Propri, Browse, Visual, Context, Obrigat
						 	"",;														// VldUser
						 	"","","",;						 						// Box Port., Box Esp., Box Ing.
						 	"",".F.","","","",; 										// PictVar, When,Ini BRW, GRP SXG, Folder
						 	"N","","","","","" } ) 								// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	  		aAdd( aSX3,{ "TV1","26","TV1_WEBFLE","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"WebFleet?","WebFleet?","WebFleet?",; //Tit. Port.,Tit.Esp.,Tit.Ing.
						 	"Importado via WebFleet?","Importado via WebFleet?","Importado via WebFleet?",;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Importado via WebFleet?"
						 	"@!",;//Picture
						 	"",;//Valid
						 	X3_EMUSO_USADO,;//Usado
						 	"If( Inclui,'N',TV1->TV1_WEBFLE )",;//Relacao
						 	"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
						 	"",;	//VldUser
						 	"S=Sim;N=Não","S=Sim;N=Não","S=Sim;N=Não",;//Box Port.,Box Esp.,Box Ing.//"S=Sim;N=Não"
						 	"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						 	"","","","","","" } ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
		//----------------------------------
		// TV2 - Atividades da Parte Diária
		//----------------------------------

			aAdd( aSX3,{ "TV2","01","TV2_FILIAL","C",02,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			             "Filial","Sucursal","Branch",;          //Tit. Port.,Tit.Esp.,Tit.Ing.
			           	 "Filial do Sistema","Sucursal","Branch of the System",;         //Desc. Port.,Desc.Esp.,Desc.Ing.
			           	 "@!",;                                                                                  //Picture
			             "" ,;                                                                                   //Valid
			           	 X3_NAOUSADO_USADO,;                                                               //Usado
			           	 " " ,;                                                                  //Relacao
			           	 " ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
			           	 " ","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
			           	 " ",;                                           //VldUser
			           	 " "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
			           	 " "," "," ","033"," " } )                                                      //PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","02","TV2_EMPRES","C",02,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			           	 "Empresa","Empresa","Empresa",;          //Tit. Port.,Tit.Esp.,Tit.Ing.
			           	 "Empresa","Empresa","Empresa",;         //Desc. Port.,Desc.Esp.,Desc.Ing.
			           	 "@!",;                                                                                  //Picture
			           	 "" ,;                                                                                   //Valid
			           	 X3_NAOUSADO_USADO,;                                                               //Usado
			           	 " " ,;                                                                  //Relacao
			           	 " ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
			           	 " ","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
			           	 " ",;                                           //VldUser
			           	 " "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
			           	 " "," "," "," "," "     } )                                                      //PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","03","TV2_CODBEM","C",16,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
							 "Equipamento","Equipamento","Equipamento",;
							 "Equipamento","Equipamento","Equipamento",;
							 "@!",;				 						//Picture
							 "" ,;											//Valid
							 X3_NAOUSADO_USADO,;           			//Usado
							 "" ,;                  					//Relacao
							 "",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
							 "S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
							 " ",;											//VldUser
							 "","","",;									//Box Port.,Box Esp.,Box Ing.
							 " "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","04","TV2_DTSERV","D",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Data","Data","Data",;
						 	"Data Servico","Data Servico","Data Servico",;
						 	"99/99/9999",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_NAOUSADO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_NAOUSADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","05","TV2_TURNO","C",3,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Turno","Turno","Turno",;
						 	"Turno","Turno","Turno",;
						 	"@!",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_NAOUSADO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_NAOUSADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","06","TV2_CODATI","C",3,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Atividade","Atividade","Atividade",;
						 	"Atividade","Atividade","Atividade",;
						 	"@!",;				 						//Picture
						 	"MNT851VLGD('TV2_CODATI')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"TV0",1,X3_OBRIGAT_RESERV," ","S",;	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","07","TV2_NOMATI","C",20,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Descrição","Descrição","Descrição",;
						 	"Descrição Atividade","Descrição Atividade","Descrição Atividade",;
						 	"@!",;				 						//Picture
						 	"" ,;											//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"Posicione('TV0',1,xFilial('TV0')+TV2->TV2_CODATI,'TV0_NOME')" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","V"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","08","TV2_HRINI","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Hora Início","Hora Início","Hora Início",;
						 	"Hora Início Atividade","Hora Início Atividade","Hora Início Atividade",;
						 	"99:99",;				 						//Picture
						 	"MNT851VLGD('TV2_HRINI')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","09","TV2_HRFIM","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Hora Término","Hora Término","Hora Término",;
						 	"Hora Término da Atividade","Hora Término da Atividade","Hora Término da Atividade",;
						 	"99:99",;				 						//Picture
						 	"MNT851VLGD('TV2_HRFIM')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","10","TV2_CODFRE","C",NGSX3TAM( "T9_CCUSTO" ),0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Frente","Frente","Frente",;
						 	"Frente de Trabalho","Frente de Trabalho","Frente de Trabalho",;
						 	"@!",;				 						//Picture
						 	"MNT851VLGD('TV2_CODFRE')" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"CTT",1,X3_OBRIGAT_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," ","004"," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","11","TV2_NOMFRE","C",20,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Nome Frente","Nome Frente","Nome Frente",;
						 	"Frente de Trabalho","Frente de Trabalho","Frente de Trabalho",;
						 	"@!",;				 						//Picture
						 	"" ,;											//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"Posicione('CTT',1,xFilial('CTT')+TV2->TV2_CODFRE,'CTT_DESC01')" ,;  // Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","V"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","12","TV2_TOTHOR","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Total Horas","Total Horas","Total Horas",;
						 	"Total de Horas","Total de Horas","Total de Horas",;
						 	"99:99",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"If(Inclui,'00:00',TV2->TV2_TOTHOR)" ,;                  					//Relacao
						 	" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" "," "," "," "," "," " } )				//PictVar,When,Ini BRW,GRP SXG,Folder
			
			aAdd( aSX3,{ "TV2","13","TV2_PDIHRI","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Hora Inicio","Hora Inicio","Hora Inicio",; //"Hora Inicio"###"Hora Inicio"###"Hora Inicio"
						 	"Hora Inicio Pt.Diaria","Hora Inicio Pt.Diaria","Hora Inicio Pt.Diaria",; //"Hora Inicio Pt.Diaria"###"Hora Inicio Pt.Diaria"###"Hora Inicio Pt.Diaria"
						 	"99:99",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_NAOUSADO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_NAOUSADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder

			aAdd( aSX3,{ "TV2","14","TV2_PDIHRF","C",5,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Hora Termino","Hora Termino","Hora Termino",; //"Hora Termino"###"Hora Termino"###"Hora Termino"
						 	"Hora Termino Pt.Diaria","Hora Termino Pt.Diaria","Hora Termino Pt.Diaria",; //"Hora Termino Pt.Diaria"###"Hora Termino Pt.Diaria"###"Hora Termino Pt.Diaria"
						 	"99:99",;				 						//Picture
						 	"" ,;	//Valid
						 	X3_NAOUSADO_USADO,;           			//Usado
						 	"" ,;                  					//Relacao
						 	"",1,X3_NAOUSADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder
			
			aAdd( aSX3,{ "TV2","15","TV2_CONTAD","N",9,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Contador At.","Contador At.","Contador At.",;//"Contador At."
					  	 	"Contador da Atividade","Contador da Atividade","Contador da Atividade",;//"Contador da Atividade"
					  	 	"@E 999,999,999",;				 						//Picture
				  			"MNT851VLGD('TV2_CONTAD')",;	//Valid
						 	X3_EMUSO_USADO,;           			//Usado
						 	"",;                  					//Relacao
						 	"",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
						 	" ",;											//VldUser
						 	"","","",;									//Box Port.,Box Esp.,Box Ing.
						 	" ",""," "," "," "," "	} )				//PictVar,When,Ini BRW,GRP SXG,Folder
			
			aAdd(aSX3, {"TV2","16","TV2_INTTSK","C",10,0,;				//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		            	"Tarefa TOP","Tarefa TOP","Tarefa TOP",;						// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Tarefa TOP"
		            	"Tarefa TOP","Tarefa TOP","Tarefa TOP",;						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo da Tarefa TOP"
		            	"@E",;                                          //Picture
		            	'',;                                            //Valid
		            	X3_EMUSO_USADO,;                             //Usado
		            	" " ,;                                          //Relacao
		            	"",1,X3_USADO_RESERV," "," ",;         //F3,Nivel,Reserv,Check,Trigger
		            	"S","N","V","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
		            	" ",;                                           //VldUser
		            	" "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
		            	" "," "," "," "," "," " })    					//PictVar,When,Ini BRW,GRP SXG,Folder
			
			aAdd( aSx3,{ "TV2","17","TV2_INDERR","C",01,0,;				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						 	"Possui erro?","Possui erro?","Possui erro?",;	// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Possui erro?"
						 	"Registro com erro","Registro com erro","Registro com erro",;	// Desc. Port., Desc.Esp., Desc.Ing. | ## "Registro com erro"
						 	"",;														// Picture
						 	"",;														// Valid
						 	X3_EMUSO_USADO,;										// Usado
						 	"If( Inclui,'2',TV2->TV2_INDERR )",;														// Relacao
						 	"",1,X3_USADO_RESERV,"","",;						// F3, Nivel, Reserv, Check, Trigger
						 	"S","N","A","R","",;									// Propri, Browse, Visual, Context, Obrigat
						 	"",;														// VldUser
						 	"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;	// Box Port.,Box Esp.,Box Ing. | ## "1=Sim;2=Não"
						 	"",".F.","","","",; 										// PictVar, When,Ini BRW, GRP SXG, Folder
						 	"N","","","","","" } ) 								// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
			aAdd( aSx3,{ "TV2","18","TV2_MSGERR","M",10,0,;					// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						 	"Erro Import.","Erro Import.","Erro Import.",;	// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Erro Import."
						 	"Erros de Importacao","Erros de Importacao","Erros de Importacao",;	// Desc. Port., Desc.Esp., Desc.Ing. | ## "Erros de Importacao"
						 	"",;														// Picture
						 	"",;														// Valid
						 	X3_EMUSO_USADO,;										// Usado
						 	"",;														// Relacao
						 	"",1,X3_USADO_RESERV,"","",;						// F3, Nivel, Reserv, Check, Trigger
						 	"S","N","V","R","",;									// Propri, Browse, Visual, Context, Obrigat
						 	"",;														// VldUser
						 	"","","",;						 						// Box Port., Box Esp., Box Ing.
						 	"",".F.","","","",; 										// PictVar, When,Ini BRW, GRP SXG, Folder
						 	"N","","","","","" } ) 								// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
		aAdd( aSX3,{ "TV2","20","TV2_WEBFLE","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"WebFleet?","WebFleet?","WebFleet?",; //Tit. Port.,Tit.Esp.,Tit.Ing.
						 	"Importado via WebFleet?","Importado via WebFleet?","Importado via WebFleet?",;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Importado via WebFleet?"
						 	"@!",;//Picture
						 	"",;//Valid
						 	X3_EMUSO_USADO,;//Usado
						 	"If( Inclui,'N',TV2->TV2_WEBFLE )",;//Relacao
						 	"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
						 	"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
						 	"",;	//VldUser
						 	"S=Sim;N=Não","S=Sim;N=Não","S=Sim;N=Não",;//Box Port.,Box Esp.,Box Ing.//"S=Sim;N=Não"
						 	"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						 	"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
		aAdd(aSX3, {"TV2", "21", "TV2_SEQREL", "C", 3, 0,; 				//Alias, Ordem, Campo, Tipo, Tamanho, Decimais
						"Sequência",  "Sequência",  "Sequência",;							//Título Português, Título Espanhol, Título Inglês 
						"Sequência",  "Sequência",  "Sequência",;							//Descrição Português, Descrição Espanhol, Descrição Inglês
						"@!",;													//Picture
						"",;		 										//Valid
						X3_EMUSO_USADO,;								//Usado
						"",;													//Relação
						"", 1, X3_USADO_RESERV, "", "",;					//F3, Nível, Reserv, Check, Trigger
						"S", "N", "V", "R", X3_OBRIGATORIO,;					//Propri, Browse, Visual, Context, Obrigat
						"",;													//VldUser
						"", "", "",;											//Box Português, Box Espanhol, Box Inglês
						"", "", "", "", "",;									//PictVar, When, Ini BRW, GRP SXG, Folder		
						"S", "", "", "", "N", ""})							//Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra, IdXFld
				
		
		//---------------------------------
		// Alteração de tabela ST9 - Bens
		//---------------------------------

			aAdd( aSX3,{ "ST9",Nil,"T9_BARCODE","C",20,0,; 			// Alias,Ordem,Campo,Tipo,Tamanho,DecimaL
						 	"Cod. Barras","Cod. Barras","Cod. Barras",; // Tit. Port.,Tit.Esp.,Tit.Ing. // "Cód. Barras"
						 	"Código de Barras","Código de Barras","Código de Barras",; // Desc. Port.,Desc.Esp.,Desc.Ing. // "Código de Barras"
						 	"",; 				  										// Picture
						 	"",; 														// Valid
						 	X3_EMUSO_USADO,; 										// Usado
						 	"",; 														// Relacao
						 	"",1,X3_USADO_RESERV,"","",;						// F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","",; 								// Propri,Browse,Visual,Context,Obrigat
						 	"",; 														// VldUser
						 	"","","",; 												// Box Port.,Box Esp.,Box Ing.
						 	"","","","","1",; 										// PictVar,When,Ini BRW,GRP SXG,Folder
						 	"N","","","","","" } ) 							// Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

			aAdd( aSX3,{ "ST9",Nil,"T9_PARTEDI","C",1,0,; 				//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						 	"Parte Diaria","Parte Diaria","Parte Diaria",; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Parte Diaria"###"Parte Diaria"###"Parte Diaria"
						 	"Controlado parte diaria?","Controlado parte diaria?","Controlado parte diaria?",;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Controlado parte diaria?"###"Controlado parte diaria?"###"Controlado parte diaria?"
						 	"@!",;													//Picture
						 	"IIF( !Empty( M->T9_PARTEDI ),Pertence( '12' ),.T. )",;//Valid
						 	X3_EMUSO_USADO,;										//Usado
						 	"If( Inclui,'2',ST9->T9_PARTEDI )",;			//Relacao
						 	"",0,X3_OBRIGAT_RESERV,"","",;					//F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","",;									//Propri,Browse,Visual,Context,Obrigat
						 	"",; 														//VldUser
						 	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;	//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
						 	"","","","","1",; 										//PictVar,When,Ini BRW,GRP SXG,Folder
						 	"N","","","N","N","N" } ) 						//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		//-------------------------------------------
		// Alteração de tabela ST6 - Família de Bens
		//-------------------------------------------

			aAdd( aSX3,{ "ST6",Nil,"T6_SINCRON","C",01,0,; // Alias,Ordem,Campo,Tipo,Tamanho,DecimaL
						 	"Sincronismo","Sincronismo","Sincronismo",; // Tit. Port.,Tit.Esp.,Tit.Ing.  // "Sincronismo"
						 	"Sincronismo","Sincronismo","Sincronismo",; // Desc. Port.,Desc.Esp.,Desc.Ing. // "Sincronismo"
						 	"9",; // Picture
						 	"Pertence( '12' )",; // Valid
					 	 	X3_EMUSO_USADO,; // Usado
						 	"If( Inclui,'1',ST6->T6_SINCRON )",; // Relacao
						 	"",1,X3_USADO_RESERV,"","",; // F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","",; // Propri,Browse,Visual,Context,Obrigat
						 	"",; // VldUser
						 	"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",; // Box Port.,Box Esp.,Box Ing.//"S=Sim;N=Não"
						 	"","","","","",; // PictVar,When,Ini BRW,GRP SXG,Folder
						 	"N","","","","","" } ) // Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

		//-------------------------------------------
		// Alteração de tabela TQR - Modelo de Bens
		//-------------------------------------------

			aAdd( aSX3,{ "TQR",Nil,"TQR_CPPROD","N",9,2,;                                       // Alias,Ordem,Campo,Tipo,Tamanho,Decimal
						 	"Capac. Prod.","Capac. Prod.","Capac. Prod.",;                      // Tit. Port.,Tit.Esp.,Tit.Ing.    // "Cp. Produtiva"
						 	"Capacidade Produtiva","Capacidade Produtiva","Capacidade Produtiva",; // Desc. Port.,Desc.Esp.,Desc.Ing. // "Capacidade Produtiva"
						 	"@E 999,999.99",; // Picture
						 	"Positivo()",;    // Valid
					 	 	X3_EMUSO_USADO,;  // Usado
						 	"",;              // Relacao
						 	"",1,X3_USADO_RESERV,"","",; // F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","",;         // Propri,Browse,Visual,Context,Obrigat
						 	"",;                         // VldUser
						 	"","","",;                   // Box Port.,Box Esp.,Box Ing.
						 	"","","","","",;             // PictVar,When,Ini BRW,GRP SXG,Folder
						 	"N","","","","","" } )       // Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

			aAdd( aSX3,{ "TQR",Nil,"TQR_UNPROD","C",2,0,;                                                         // Alias,Ordem,Campo,Tipo,Tamanho,Decimal
						 	"Un. Med. C. Prod.","Un. Med. C. Prod.","Un. Med. C. Prod.",;                            // Tit. Port.,Tit.Esp.,Tit.Ing.    // "Un. Med. C. Prod."
						 	"Unidade de Med. Cap. Prod.","Unidade de Med. Cap. Prod.","Unidade de Med. Cap. Prod.",; // Desc. Port.,Desc.Esp.,Desc.Ing. // "Unidade de Med. Cap. Prod."
						 	"@!",;                              // Picture
						 	"ExistCpo( 'SAH',M->TQR_UNPROD )",; // Valid
					 	 	X3_EMUSO_USADO,;                    // Usado
						 	"",;                                // Relacao
						 	"SAH",1,X3_USADO_RESERV,"","",; // F3,Nivel,Reserv,Check,Trigger
						 	"S","N","A","R","",;            // Propri,Browse,Visual,Context,Obrigat
						 	"",;                            // VldUser
						 	"","","",;                      // Box Port.,Box Esp.,Box Ing.
						 	"","","","","",;                // PictVar,When,Ini BRW,GRP SXG,Folder
						 	"N","","","","","" } )          // Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//---------------------
	// Atualização de SX6
	//---------------------

		// Cria parametro para definir integração entre RM e Protheus 1 - Sim, 2 - Não
		aAdd( aSX6,{	"MV_NGINTMB","C",	"Indica integração do processo de mobilidade: ",;
													"Indica integração do processo de mobilidade: ",;
													"Indica integração do processo de mobilidade: ",;
													"sincronismo de equipamentos, parte diária ",;
													"sincronismo de equipamentos, parte diária ",;
													"sincronismo de equipamentos, parte diária ",;
			         							"e custos/apontamentos. Informe 1=Sim;2=Não.",;
			         							"e custos/apontamentos. Informe 1=Sim;2=Não.",;
			         							"e custos/apontamentos. Informe 1=Sim;2=Não.",;
			         							"2",;
			         							"2",;
			         							"2",;
			         							"S" } )
		
		// Cria parametro para definir atividade do tipo produtiva, utilizada no processo Appointment, via mensagem unica
		aAdd( aSX6,{	"MV_NGMBATV","C",	"Indica o codigo da atividade produtiva utilizada",;
													"Indica o codigo da atividade produtiva utilizada",;
													"Indica o codigo da atividade produtiva utilizada",;
													"para o processo de Apropriação Diária(Appointment)",;
													"para o processo de Apropriação Diária(Appointment)",;
													"para o processo de Apropriação Diária(Appointment)",;
			         							"via mensagem única",;
			         							"via mensagem única",;
			         							"via mensagem única",;
			         							"",;
			         							"",;
			         							"",;
			         							"S"} )
			         							//"MNT850VATP()" } )
			         							
		// Cria parametro para definir atividade do tipo produtiva, utilizada no processo Appointment, via mensagem unica
		aAdd( aSX6,{	"MV_NGPARCO","C",	"Indica que sera automatico o contador inicio    ",;
													"Indica que sera automatico o contador inicio    ",;
													"Indica que sera automatico o contador inicio    ",;
													"e fim da parte diaria de acordo com o cadastro    ",;
													"e fim da parte diaria de acordo com o cadastro    ",;
													"e fim da parte diaria de acordo com o cadastro    ",;
			         							"de atividade e sempre ira atualizar reg. anteiror.",;
			         							"de atividade e sempre ira atualizar reg. anteiror.",;
			         							"de atividade e sempre ira atualizar reg. anteiror.",;
			         							"",;
			         							"",;
			         							"",;
			         							"S"} )
			         							
	//--------------------
	// Atualização de SX7
	//--------------------

		aAdd( aSX7,{ "TV1_CODBEM","001","ST9->T9_NOME"               ,"TV1_NOME"  ,"P","S","ST9",1 ,"xFilial( 'ST9' )+M->TV1_CODBEM"," "                   ,"S" } )
		aAdd( aSX7,{ "TV1_CODBEM","002","ST9->T9_PLACA"              ,"TV1_PLACA" ,"P","S","ST9",1 ,"xFilial( 'ST9' )+M->TV1_CODBEM"," "                   ,"S" } )
		aAdd( aSX7,{ "TV1_PLACA" ,"001","ST9->T9_CODBEM"             ,"TV1_CODBEM","P","S","ST9",14,"M->TV1_PLACA"                  ,"!Empty(M->TV1_PLACA)","S" } )
		aAdd( aSX7,{ "TV1_PLACA" ,"002","ST9->T9_NOME"               ,"TV1_NOME"  ,"P","S","ST9",14,"M->TV1_PLACA"                  ,"!Empty(M->TV1_PLACA)","S" } )
		aAdd( aSX7,{ "TV1_OPERAD","001","SRA->RA_NOME"               ,"TV1_NOMEOP","P","S","SRA",1 ,"xFilial( 'SRA' )+M->TV1_OPERAD"," "                   ,"S" } )
		aAdd( aSX7,{ "TV2_CODATI","001","TV0->TV0_NOME"              ,"TV2_NOMATI","P","S","TV0",1 ,"xFilial( 'TV0' )+M->TV2_CODATI"," "                   ,"S" } )
		aAdd( aSX7,{ "TV2_CODFRE","001","SubStr( SI3->I3_DESC,1,20 )","TV2_NOMFRE","P","S","SI3",1 ,"xFilial( 'SI3' )+M->TV2_CODFRE"," "                   ,"S" } )
		
	//---------------------
	// Atualização de SX9
	//---------------------

		// Relacionamento Atividades( TV0 ) -> Atividades da Parte Diária( TV2 )
		aAdd( aSX9,{ "TV0",;        // X9_DOM
					 "",;           // X9_IDENT
					 "TV2",;        // X9_CDOM
					 "TV0_CODATI",; // X9_EXPDOM
					 "TV2_CODATI",; // X9_EXPCDOM
					 "S",;          // X9_PROPRI
					 "1",;          // X9_LIGDOM
					 "N",;          // X9_LIGCDOM
					 " ",;          // X9_CONDSQL
					 "S",;          // X9_USEFIL
					 "S";           // X9_ENABLE
				   } )

		// Relacionamento Bens( ST9 ) -> Parte Diária( TV1 )
		aAdd( aSX9,{ "ST9",;        // X9_DOM
					 "",;           // X9_IDENT
					 "TV1",;        // X9_CDOM
					 "T9_CODBEM",;  // X9_EXPDOM
					 "TV1_CODBEM",; // X9_EXPCDOM
					 "S",;          // X9_PROPRI
					 "1",;          // X9_LIGDOM
					 "N",;          // X9_LIGCDOM
					 " ",;          // X9_CONDSQL
					 "S",;          // X9_USEFIL
					 "S";           // X9_ENABLE
				   } )

		// Relacionamento Centro de Custo( CTT ) -> Atividades da Parte Diária( TV2 )
		aAdd( aSX9,{ "CTT",;        // X9_DOM
					 "",;           // X9_IDENT
					 "TV2",;        // X9_CDOM
					 "CTT_CUSTO",;  // X9_EXPDOM
					 "TV2_CODFRE",; // X9_EXPCDOM
					 "S",;          // X9_PROPRI
					 "1",;          // X9_LIGDOM
					 "N",;          // X9_LIGCDOM
					 " ",;          // X9_CONDSQL
					 "S",;          // X9_USEFIL
					 "S";           // X9_ENABLE
				   } )
				   
		// Relacionamento Parte Diária( TV1 ) com suas Atividades -> Atividades da Parte Diária( TV2 )
		aAdd( aSX9,{ "TV1",;        // X9_DOM
					 "",;           // X9_IDENT
					 "TV2",;        // X9_CDOM
					 "TV1_EMPRES+TV1_CODBEM+TV1_DTSERV+TV1_TURNO+TV1_HRINI+TV1_HRFIM",;  // X9_EXPDOM
					 "TV2_EMPRES+TV2_CODBEM+TV2_DTSERV+TV2_TURNO+TV2_PDIHRI+TV2_PDIHRF",; // X9_EXPCDOM
					 "S",;          // X9_PROPRI
					 "1",;          // X9_LIGDOM
					 "N",;          // X9_LIGCDOM
					 " ",;          // X9_CONDSQL
					 "S",;          // X9_USEFIL
					 "S";           // X9_ENABLE
				   } )

	//-------------------
	// Preparando o Help
	//-------------------

	aAdd( aHelp,{ "TV0_FILIAL","Filial da Atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV0_CODATI","Informe um código para a atividade que está sendo incluída.",Nil,Nil } )
	aAdd( aHelp,{ "TV0_NOME","Informe uma descrição para a atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV0_TIPHOR","Informe o tipo da hora da atividade em questão. 1=Trabalhada; 2=Chuva; 3=Manutencao; 4=Planejamento.",Nil,Nil } )
	aAdd( aHelp,{ "TV0_BITMAP","Imagem representativa da atividade em questão.",Nil,Nil } )

	aAdd( aHelp,{ "TV1_FILIAL","Filial relacionada ao apontamento de Parte Diária.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_CODBEM","Informe o código do equipamento para qual serão informadas as atividades diárias, ou tecle (F3).",Nil,Nil } )
	aAdd( aHelp,{ "TV1_PLACA","Informe a placa do equipamento para qual serão informadas as atividades diárias.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_TURNO","Informe o turno de trabalho, ou tecle (F3).",Nil,Nil } )
	aAdd( aHelp,{ "TV1_DTSERV","Informe a data da ocorrência das atividades que serão reportadas.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HREXI","Informe a hora inicial das atividades que serão reportadas (expediente).",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HREXF","Informe a hora final das atividades que serão reportadas (expediente).",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HRINI","Informe a hora inicial das atividades que serão reportadas.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_CONINI","Informe o contador inicial do equipamento na data.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HRFIM","Informe a hora final das atividades que serão reportadas.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_CONFIM","Informe o contador final do equipamento na data.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_TERCEI","Indique se o operador é funcionário próprio ou terceiro. 1=Sim; 2=Não.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_OPERAD","Informe a matrícula do operador, ou tecle (F3).",Nil,Nil } )
	aAdd( aHelp,{ "TV1_NOMEOP","Informe o nome do operador terceiro.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_OBS1","Informe observações...",Nil,Nil } )
	aAdd( aHelp,{ "TV1_OBS2","Informe observações...",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HRAMNT","Informe a quantidade de horas utilizadas na manutenção.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HRATRA","Informe a quantidade de horas trabalhadas.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HRACHU","Informe a quantidade de horas parada por causa da chuva.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_HRAPLA","Informe a quantidade de horas utilizadas no planejamento.",Nil,Nil } )
	aAdd( aHelp,{ "TV1_WEBFLE","Indica se o registro de Parte Diária foi importado via Web Service.",Nil,Nil } )

	aAdd( aHelp,{ "TV2_CODATI","Informe o código de uma atividade realizada, ou tecle (F3).",Nil,Nil } )
	aAdd( aHelp,{ "TV2_HRINI","Informe a hora inicial da atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV2_HRFIM","Informe a hora final da atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV2_CODFRE","Informe o código da frente de trabalho, ou tecle (F3).",Nil,Nil } )
	aAdd( aHelp,{ "TV2_TOTHOR","Total de horas da atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV2_PDIHRI","Indica Hora de Início da Atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV2_PDIHRF","Indica Hora Final da Atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV2_CONTAD","Contador registrado na Atividade.",Nil,Nil } )
	aAdd( aHelp,{ "TV2_WEBFLE","Indica se o registro de Atividade foi importado via Web Service.",Nil,Nil } )

	aAdd( aHelp,{ "T9_BARCODE","Indica o código de barras do bem.",Nil,Nil } )
	aAdd( aHelp,{ "T9_PARTEDI","Indica se o bem tem controle de Parte Diária.",Nil,Nil } )

	aAdd( aHelp,{ "T6_SINCRON","Indica se o(s) bem(ns) desta família irá(ão) ter sincronismo/integração com terceiros.",Nil,Nil } )

	aAdd( aHelp,{ "TQR_CPPROD","Indica a capacidade produtiva para o Modelo de Bem.",Nil,Nil } )
	aAdd( aHelp,{ "TQR_UNPROD","Indica a Unidade de Medida da Capacidade Produtiva do Bem.",Nil,Nil } )

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fMNT80FIM
Executa alterações finais

@author Vitor Emanuel Batista
@since 20/04/2013
@version P10
/*/
//---------------------------------------------------------------------

Static Function fMNT80FIM()

	Local cQuery := ""

	//------------------------------------------------
	// Popula novas tabelas padrão com conteúdo de
	// antigas tabelas específicas
	//------------------------------------------------

	If ExistBlock( "UPDMN801" )
		ExecBlock( "UPDMN801",.F.,.F. )
	EndIf

	//-----------------------------------------------------------
	// Alteração de novo campo criado na ST6, valor padrão '1'
	//-----------------------------------------------------------

	cQuery := " UPDATE " + RETSQLNAME( "ST6" ) + " SET T6_SINCRON = '1' WHERE T6_SINCRON = '' AND D_E_L_E_T_ = '' "
	TcSqlExec( cQuery )
	
	//-----------------------------------------------------------
	// Alteração de novo campo criado na ST9, valor padrão '2' (Nao)
	//-----------------------------------------------------------
	
	cQuery := " UPDATE " + RETSQLNAME( "ST9" ) + " SET T9_PARTEDI = '2' WHERE T9_PARTEDI = '' AND D_E_L_E_T_ = '' "
	TcSqlExec( cQuery )
	
Return Nil 