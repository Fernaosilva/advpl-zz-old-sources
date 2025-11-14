#Include "Protheus.ch"
#Include "UPDMDTCH.ch"

#define UPDVERSAO 1
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDT66
- Criacao da tabela (TJ7 - Tabela de Medições de Dosimetria)
- Criação de novos campos da Tabela.
- Criacao de indices. 

@author Elynton Fellipe Bazzo
@since	20/03/2012
@uso	SIGAMDT
//---------------------------------------------------------------------
*/ 
User Function UPDMDT66()

	Local cModulo	:= "MDT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar 	:= {|| UPDMDT66INI()}
	
	NGCRIAUPD( cModulo,bPrepar,nVersao )	

Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDT66
Funçaõ que carrega as variáveis para alteração do dicionario.

@author Elynton Fellipe Bazzo
@since  20/03/2012
@uso	SIGAMDT
//---------------------------------------------------------------------
*/
Static Function UPDMDT66INI()

	aSX2	:= {}
  	aSIX	:= {}
  	aSX3	:= {}
  	aSX7	:= {}
	aHelp	:= {}
	
	//-------------------------------
	// Preparando SX2 - Tabelas
	//-------------------------------
	aAdd( aSX2,{ "TJ7", Nil, STR1178, STR1178, STR1178, "E", "TJ7_FILIAL+TJ7_TIPREG+TJ7_CODIGO+TJ7_PONTO+DTOS(TJ7_DATA)"} ) // "Medição de Dosimetro"
	
	//-------------------------------
	// Preparando SIX - Indices
	//-------------------------------  
	aAdd( aSIX, { "TJ7", "1", "TJ7_FILIAL+TJ7_TIPREG+TJ7_CODIGO+TJ7_PONTO+DTOS(TJ7_DATA)", STR1198, STR1198, STR1198, "S", "S" } ) //"Filial + Registro + Data + Código + Ponto"
	aAdd( aSIX, { "TJ7", "2", "TJ7_FILIAL+TJ7_CODIGO"									 , STR1276, STR1276, STR1276, "S", "S" } ) //"Filial + Código"    
	aAdd( aSIX, { "TJ7", "3", "TJ7_FILIAL+TJ7_TIPREG+TJ7_CODIGO+DTOS(TJ7_DATA)"			 , STR1349, STR1349, STR1349, "S", "S" } ) //"Filial + + Registro + Código + Data"
 
	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------
	aAdd(aSX3, {"TJ7", Nil, "TJ7_FILIAL", "C", 2, 0,; 			// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0111, STR0111, STR0111,;					// "Filial", "Filial", "Filial".
					STR0801, STR0801, STR0801,;					// "Filial do Sistema", "Filial do Sistema", "Filial do Sistema".
					"@!",;										// Picture
					"",;										// Valid
					X3_NAOUSADO_USADO,;							// Usado
					"",;										// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;			// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "R", "S",;					// Propri, Browse, Visual, Context, Obrigat
					"",;										// VldUser
					"", "", "",;						 		// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 					// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, {"TJ7", Nil, "TJ7_TIPREG", "C", 1, 0,; 			// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR1179, STR1179, STR1179,;					// "Registro", "Registro", "Registro".
					STR1181, STR1181, STR1181,;					// Desc. Port.,Desc.Esp.,Desc.Ing.
					"",;										// Picture
					"Pertence('12345') .And. VALIDTIPREG() .And. EXISTCHAV('TJ7',M->TJ7_TIPREG+M->TJ7_CODIGO+M->TJ7_PONTO+DTOS(M->TJ7_DATA))",;	// Valid
					X3_NAOALTERA_USADO,;						// Usado
					"If(INCLUI,'1',TJ7->TJ7_TIPREG)",;			// Relacao
					"", 1, X3_OBRIGAT_RESERV, "", "S",;			// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;					// Propri, Browse, Visual, Context, Obrigat
					"",;										// VldUser
					STR1207,STR1207,STR1207,;					// Box Port., Box Esp., Box Ing. //"1=Ambiente Físico;2=Funcionário;3=Centro de Custo;4=Função;5=Tarefa"
					"", "MDTA997TF3()", "", "", "",;			// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd(aSX3,{"TJ7",Nil,"TJ7_CODIGO","C",20,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1183,STR1183,STR1183,;    					//"Código","Código","Código" 
	              STR1184,STR1184,STR1184,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                   		//Picture
	              "MDTA997VCOD() .And. EXISTCHAV('TJ7',M->TJ7_TIPREG+M->TJ7_CODIGO+M->TJ7_PONTO+DTOS(M->TJ7_DATA))",;//Valid
	              X3_NAOALTERA_USADO,;                    		//Usado
	              "" ,;                                   		//Relacao
	              "TNE",1,X3_OBRIGAT_RESERV," ","S",;      		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","",;			            	//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   		//VldUser
	              "","","",;									//PictVar, When,Ini BRW, GRP SXG, Folder
	              " ",""," "," "," "     })  	 				//Box Port.,Box Esp.,Box Ing.
	
	aAdd(aSX3,{"TJ7",Nil,"TJ7_NOME","C",20,0,;	           		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1211,STR1211,STR1211,; 	  		  		//"Nome","Nome","Nome" 
	              STR1211,STR1211,STR1211,;				 		//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                  	 	//Picture
	              "" ,;        							 		//Valid
	              X3_NAOALTERA_USADO,;                    		//Usado
	              " " ,;                                  	 	//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;         		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","V","R","",;			          	 	//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   		//VldUser
	              "","","",; 							   		//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })  	 

	aAdd(aSX3,{"TJ7",Nil,"TJ7_DATA","D",8,0,;            		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR0254,STR0254,STR0254,;    					//"Data","Data","Data" 
	              STR1182,STR1182,STR1182,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "99/99/9999",;                 					//Picture
	              "ValDtMdt997(M->TJ7_TIPREG,M->TJ7_CODIGO) .And. EXISTCHAV('TJ7',M->TJ7_TIPREG+M->TJ7_CODIGO+M->TJ7_PONTO+DTOS(M->TJ7_DATA))" ,;//Valid
	              X3_NAOALTERA_USADO,;                    		//Usado
	              " " ,;                                   		 //Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",;         	//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","",;			            	//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   		//VldUser
	              "","","",; 									//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })  	            	//PictVar,When,Ini BRW,GRP SXG,Folder
	              
	aAdd(aSX3,{"TJ7",Nil,"TJ7_PONTO","C",10,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1185,STR1185,STR1185,;    			 		//"Ponto","Ponto","Ponto" 
	              STR1186,STR1186,STR1186,;				 		//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                  	 	//Picture
	              "EXISTCHAV('TJ7',M->TJ7_TIPREG+M->TJ7_CODIGO+M->TJ7_PONTO+DTOS(M->TJ7_DATA))" ,;//Valid
	              X3_NAOALTERA_USADO,;                    		//Usado
	              " " ,;                                 	 	//Relacao
	              " ",1,X3_OBRIGAT_RESERV," "," ",;        		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R","",;			           		//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                    		//VldUser
	              "","","",; 							   		//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })  	             

	aAdd(aSX3,{"TJ7",Nil,"TJ7_TIPO","C",40,0,;             		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1187,STR1187,STR1187,;    			  		//"Tipo","Tipo","Tipo" 
	              STR1187,STR1187,STR1187,;				  		//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                   		//Picture
	              "" ,;                                    		//Valid
	              X3_EMUSO_USADO,;                         		//Usado
	              " " ,;                                   		//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;         		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R"," ",;                   		//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   		//VldUser
	              "","","",; 							   		//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })
	
	aAdd(aSX3,{"TJ7",Nil,"TJ7_OCUPAC","C",4,0,;           		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1188,STR1188,STR1188,;			      		//"Ocupação","Ocupação","Ocupação"
	              STR1189,STR1189,STR1189,;				  		//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                   		//Picture
	              "" ,;                                    		//Valid
	              X3_EMUSO_USADO,;                         		//Usado
	              " " ,;                                   		//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;         		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R"," ",;                  	 	//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                  	 	//VldUser
	              "","","",; 							 		//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })  	 
	              
	aAdd(aSX3,{"TJ7",Nil,"TJ7_DOSE","C",4,0,;          	   		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1190,STR1190,STR1190,;  			  		//"Dose","Dose","Dose"
	              STR1191,STR1191,STR1191,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                   		//Picture
	              "" ,;                                    		//Valid
	              X3_EMUSO_USADO,;                         		//Usado
	              " " ,;                                   		//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;         		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R"," ",;                   		//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   		//VldUser
	              "","","",; 									//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })  	 

	aAdd(aSX3,{"TJ7",Nil,"TJ7_UNIDAD","C",2,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1192,STR1192,STR1192,;    					//"Unidade","Unidade","Unidade"
	              STR1193,STR1193,STR1193,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                               	    	//Picture
	              "If(!Empty(M->TJ7_UNIDAD),ExistCpo('SX5','62'+M->TJ7_UNIDAD),.T.)" ,;//Valid
	              X3_EMUSO_USADO,;                     	    	//Usado
	              " " ,;                               	    	//Relacao
	              "62",1,X3_USADO_RESERV," "," ",;      		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R"," ",;                	   		//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                	   		//VldUser
	              "","","",; 									//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })  

	aAdd(aSX3,{"TJ7",Nil,"TJ7_DISTAN","N",6,2,;        	 		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1194,STR1194,STR1194,;						//"Distância","Distância","Distância"
	              STR1205,STR1205,STR1205,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@E 999.99",;     		           		    //Picture
	              "" ,;                                 	   	//Valid
	              X3_EMUSO_USADO,;                         		//Usado
	              " " ,;                                   		//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;         		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R"," ",;                   		//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   		//VldUser
	              "","","",; 									//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })

	aAdd(aSX3,{"TJ7",Nil,"TJ7_EQUIPA","C",6,0,;          	  		  	  			//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1196,STR1196,STR1196,;				 	   		  	  			//"Equipamento","Equipamento","Equipamento"
	              STR1196,STR1196,STR1196,;				  			  	  			//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                  	   		  	   			//Picture
	              "If (Empty(M->TJ7_EQUIPA),.T.,EXISTCPO('TM7',M->TJ7_EQUIPA))" ,; 	//Valid
	              X3_EMUSO_USADO,;                        	   		   	   			//Usado
	              " " ,;                                  	   		   			   	//Relacao
	              "TM7",1,X3_USADO_RESERV," ","S",;       	   		  	   			//F3,Nivel,Reserv,Check,Trigger
	              "S","S","A","R"," ",;                   	   		  	   			//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   	  		  	   			//VldUser
	              "","","",; 							  	   		  				//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })
	              				                           	
	aAdd(aSX3,{"TJ7",Nil,"TJ7_NOEQTO","C",20,0,;	       		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              STR1212,STR1212,STR1212,; 	  		  		//"Nome","Nome","Nome" 
	              STR1212,STR1212,STR1212,;				  		//Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                   		//Picture
	              "" ,;        							  		//Valid
	              X3_NAOALTERA_USADO,;                    		//Usado
	              " " ,;                                  	 	//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;         		//F3,Nivel,Reserv,Check,Trigger
	              "S","S","V","R","",;			          	 	//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                   		//VldUser
	              "","","",; 							  		//Box Port.,Box Esp.,Box Ing.
	              " ",""," "," "," "     })

	//-------------------------------
	// Preparando SX7 - Gatilhos
	//-------------------------------
	aAdd(aSx7,{"TJ7_EQUIPA" ,"001" ,"TM7->TM7_NOEQTO" 							,"TJ7_NOEQTO" , "P" ,"S" ,"TM7" ,1 ,"xFilial('TM7')+M->TJ7_EQUIPA" , ,"S" })	
	aAdd(aSx7,{"TJ7_CODIGO" ,"001" ,"LoadRegraTJ7(M->TJ7_TIPREG,M->TJ7_CODIGO)" ,"TJ7_NOME"	  , "P" ," " ," "   ,  ,""							   , ,"S" })	  	
	
	//----------------------------------
	// Preparando SX9 - Relacionamentos
	//----------------------------------
	aAdd( aSX9 , { "SX5" , "   " , "TJ7" , "X5_TABELA+X5_CHAVE"	, "'62'+TJ7_UNIDAD"	, "S" , "1" , "N" , " " , "S" , "S" } )
	aAdd( aSX9 , { "TM7" , "   " , "TJ7" , "TM7_EQPTO"				, "TJ7_EQUIPA"			, "S" , "1" , "N" , " " , "S" , "S" } )
	//------------------------ SX9 - Condicional ------------------------
	aAdd( aSX9 , { "TNE" , "   " , "TJ7" , "TNE_CODAMB"	, "TJ7_CODIGO" , "S" , "1" , "N" , "TJ7_TIPREG = 1" , "S" , "S" } )
	aAdd( aSX9 , { "SRA" , "   " , "TJ7" , "RA_MAT"		, "TJ7_CODIGO" , "S" , "1" , "N" , "TJ7_TIPREG = 2" , "S" , "S" } )
	aAdd( aSX9 , { "CTT" , "   " , "TJ7" , "CTT_CUSTO"		, "TJ7_CODIGO" , "S" , "1" , "N" , "TJ7_TIPREG = 3" , "S" , "S" } )
	aAdd( aSX9 , { "SRJ" , "   " , "TJ7" , "RJ_FUNCAO"		, "TJ7_CODIGO" , "S" , "1" , "N" , "TJ7_TIPREG = 4" , "S" , "S" } )
	aAdd( aSX9 , { "TN5" , "   " , "TJ7" , "TN5_CODTAR"	, "TJ7_CODIGO" , "S" , "1" , "N" , "TJ7_TIPREG = 5" , "S" , "S" } )
	
	//---------------------------
	// Preparando Help
	//---------------------------
	aAdd(aHelp,{ "TJ7_FILIAL"	, STR0801 				})	// "Filial do Sistema"
	aAdd(aHelp,{ "TJ7_TIPREG" 	, STR1208+CRLF+;			// "Código que identifica o tipo de Registro"
								  		STR1213+CRLF+;
								  		STR1344+CRLF+;
								  		STR1345+CRLF+;
								  		STR1346+CRLF+;
								  		STR1347 			})
	aAdd(aHelp,{ "TJ7_DATA" 		, STR1180 				})	// "Data da realização da medição"
	aAdd(aHelp,{ "TJ7_CODIGO" 	, STR1199+CRLF+;     		// "1=Ambiente Físico"
								  		STR1348+CRLF+;
								  		STR1213+CRLF+;       	// "2=Matrícula do Funcionário"
	 						      		STR1214+CRLF+;      	// "3=Código do Centro de Custo"
	 						      		STR1215+CRLF+;       	// "4=Código da Função"
	 						      		STR1216+CRLF+;      	// "5=Código da Tarefa"
	 						      		STR1217			}) 	// "Armazena o código de relacionamento com os cadastros."
	aAdd(aHelp,{ "TJ7_NOME" 		, STR1351 				})	// "Nome do Relacionamento"
	aAdd(aHelp,{ "TJ7_PONTO" 	, STR1210 				}) 	// "Ponto onde foi realizado a medição"
	aAdd(aHelp,{ "TJ7_TIPO" 		, STR1200 				}) 	// "Descrição do local, onde foi realizado a medição."
	aAdd(aHelp,{ "TJ7_OCUPAC" 	, STR1201				}) 	// "Fator de ocupação do local pode ser numérico, Ex: 1, ou fração 1/4."
	aAdd(aHelp,{ "TJ7_DOSE" 		, STR1202+STR1203		}) 	// "A taxa de dose equivalente corresponde à variação de dose equivalente com o tempo."
	aAdd(aHelp,{ "TJ7_UNIDAD" 	, STR1204 				}) 	// "Código da unidade de medida, campo relacionado a tabela de unidades de medida (SX5)."
	aAdd(aHelp,{ "TJ7_DISTAN" 	, STR1195 				}) 	// "Distância em metros, da fonte até o local de medição"
	aAdd(aHelp,{ "TJ7_EQUIPA" 	, STR1206 				}) 	// "Código do equipamento utilizado para efetuar as medições, este equipamento deve estar cadastrado na tabela de equipamentos - TM7."
	aAdd(aHelp,{ "TJ7_NOEQTO" 	, STR1350 				}) // "Descrição do Equipamento"

Return