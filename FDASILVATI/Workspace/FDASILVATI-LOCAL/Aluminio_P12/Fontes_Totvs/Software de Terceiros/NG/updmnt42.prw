#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 04	
#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPMNT42
Update para integracao via Mensagem Unica (RM)

@author Felipe Nathan Welter / Hugo Rizzo Pereira
@since 18/07/12
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNT42()

Local cModulo := "MNT" 
Local bPrepar := {|| UPDMNT42INI() }
Local nVersao := UPDVERSAO
Local bFinish := {|| .T.}
Local bVerEmp := {|| UPDMNT42VER() }

NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT42VER
Funcao que valida se precisa executar o update.

@author Felipe Nathan Welter
@since 10/07/13
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNT42VER()
	Local lOk := .T.
	
	If AllTrim(GetNewPar("MV_NGINTER","N")) != "M"  //Mensagem Unica
		lOk := .F.
		NGUpdObserv("Parâmetro MV_NGINTER não configurado para integração via mensagem única")
	EndIf

Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT42INI
Funcao que carrega variaveis para alteracao do dicionario

@author Felipe Nathan Welter / Hugo Rizzo Pereira
@since 18/07/12
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNT42INI()
	
	aSX2 := {}
	aSIX := {}
	aSX3 := {}
	aSX6 := {}
	aSXB := {}
	aSx3Alter := {}
	
	aAdd(aSX2,{'TQB',Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{'STJ',Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{'STS',Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{'STP',Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{'TPP',Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2,{'ST9',Nil,Nil,Nil,Nil,Nil,Nil})
	
	aAdd(aSX2,{"TUT",Nil,	STR0999,; //"Indicador de Uso de Objeto de Manutencao"
							STR0999,; //"Indicador de Uso de Objeto de Manutencao"
							STR0999,; //"Indicador de Uso de Objeto de Manutencao"
							NGSX2MODO("TAF"),;
							"TUT_FILIAL+TUT_CODBEM+TUT_TPCONT"})
								
								
	aAdd(aSix,{	"TUT","1","TUT_FILIAL+TUT_CODBEM+TUT_TPCONT",;
								"",; //"Tp. Restri. + Rest.Tipo + Código"
								"",; //"Tp. Restri. + Rest.Tipo + Código"
								"","S","S"}) //"Tp. Restri. + Rest.Tipo + Código"
									
	
	//-----------------
	//INCLUSAO TQB   
	//-----------------
	aAdd(aSX3, {"TQB",Nil,"TQB_INTPRJ","C",10,0,;      			//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1000,STR1000,STR1000,;     					// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Projeto TOP"
            	STR1001,STR1001,STR1001,;  						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo do Projeto TOP"
            	"@E",;                                          //Picture
            	'',;                                            //Valid
            	X3_NAOUSADO_USADO,;                             //Usado
            	" " ,;                                          //Relacao
            	"AF8",1,X3_NAOUSADO_RESERV," "," ",;            //F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            	" ",;                                           //VldUser
            	" "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })    					//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"TQB",Nil,"TQB_INTTSK","C",10,0,;				//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1002,STR1002,STR1002,;						// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Tarefa TOP"
            	STR1003,STR1003,STR1003,;						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo da Tarefa TOP"
            	"@E",;                                          //Picture
            	'',;                                            //Valid
            	X3_NAOUSADO_USADO,;                             //Usado
            	" " ,;                                          //Relacao
            	"MNTAF9",1,X3_NAOUSADO_RESERV," "," ",;         //F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            	" ",;                                           //VldUser
            	" "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })    					//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3, {"STJ",Nil,"TJ_INTPRJ","C",10,0,;              	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1000,STR1000,STR1000,;     					// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Projeto TOP"
            	STR1001,STR1001,STR1001,;  						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo do Projeto TOP"
            	"@E",;                                          //Picture
            	'',;                                            //Valid
            	X3_NAOUSADO_USADO,;                             //Usado
            	" " ,;                                          //Relacao
            	"AF8",1,X3_NAOUSADO_RESERV," "," ",;            //F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            	" ",;                                           //VldUser
            	" "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })    					//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STS",Nil,"TS_INTPRJ","C",10,0,;              	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1000,STR1000,STR1000,;     			  		// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing.| ## "Projeto TOP"
            	STR1001,STR1001,STR1001,;  						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo do Projeto TOP"
            	"@E",;                                          //Picture
            	'',;                                            //Valid
            	X3_NAOUSADO_USADO,;                             //Usado
            	" " ,;                                          //Relacao
            	"AF8",1,X3_NAOUSADO_RESERV," "," ",;            //F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            	" ",;                                           //VldUser
            	" "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })    					//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STJ",Nil,"TJ_INTTSK","C",10,0,;              	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1002,STR1002,STR1002,;						// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Tarefa TOP"
            	STR1003,STR1003,STR1003,;						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo da Tarefa TOP"
            	"@E",;                                          //Picture
            	'',;                                            //Valid
            	X3_NAOUSADO_USADO,;                             //Usado
            	" " ,;                                          //Relacao
            	"MNTAF9",1,X3_NAOUSADO_RESERV," "," ",;         //F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            	" ",;                                           //VldUser
            	" "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })    					//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STS",Nil,"TS_INTTSK","C",10,0,;              	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1002,STR1002,STR1002,;						// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Tarefa TOP"
            	STR1003,STR1003,STR1003,;						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo da Tarefa TOP"
            	"@E",;                                          //Picture
            	'',;                                            //Valid
            	X3_NAOUSADO_USADO,;                             //Usado
            	" " ,;                                          //Relacao
            	"MNTAF9",1,X3_NAOUSADO_RESERV," "," ",;         //F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                           //Propri,Browse,Visual,Context,Obrigat
            	" ",;                                           //VldUser
            	" "," "," ",;                                   //Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })    					//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STJ",Nil,"TJ_FATURA","C",1,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1004,STR1004,STR1004,;						// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Faturado?"
            	STR1005,STR1005,STR1005,;						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Faturado - integracao"
            	"@!",;                                    		//Picture
            	"PERTENCE('12')",;                              //Valid
            	X3_NAOUSADO_USADO,;                       		//Usado
            	"'2'" ,;                                  		//Relacao
            	" ",1,X3_NAOUSADO_RESERV," "," ",;        		//F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                     		//Propri,Browse,Visual,Context,Obrigat
            	" ",;                                      		//VldUser
            	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;		//Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })                		//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STS",Nil,"TS_FATURA","C",1,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1004,STR1004,STR1004,;						// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Faturado?"
            	STR1005,STR1005,STR1005,;						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Faturado - integracao"
            	"@!",;                                    		//Picture
            	"PERTENCE('12')",;                              //Valid
            	X3_NAOUSADO_USADO,;                       		//Usado
            	"'2'" ,;                                  		//Relacao
            	" ",1,X3_NAOUSADO_RESERV," "," ",;        		//F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                     		//Propri,Browse,Visual,Context,Obrigat
            	" ",;                                      		//VldUser
            	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;		//Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })                		//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STJ",Nil,"TJ_APROPRI","C",1,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1006,STR1006,STR1006,;     					// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Apropriado?"
            	STR1007,STR1007,STR1007,;  						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Apropriado - integracao"
            	"@!",;                                    		//Picture
            	"PERTENCE('12')",;                              //Valid
            	X3_NAOUSADO_USADO,;                       		//Usado
            	"'2'" ,;                                  		//Relacao
            	" ",1,X3_NAOUSADO_RESERV," "," ",;        		//F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                     		//Propri,Browse,Visual,Context,Obrigat
            	" ",;                                     	 	//VldUser
            	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;		//Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })                		//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STS",Nil,"TS_APROPRI","C",1,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1006,STR1006,STR1006,;     					// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Apropriado?"
            	STR1007,STR1007,STR1007,;  						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Apropriado - integracao"
            	"@!",;                                    		//Picture
            	"PERTENCE('12')",;                              //Valid
            	X3_NAOUSADO_USADO,;                       		//Usado
            	"'2'" ,;                                  		//Relacao
            	" ",1,X3_NAOUSADO_RESERV," "," ",;        		//F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                     		//Propri,Browse,Visual,Context,Obrigat
            	" ",;                                      		//VldUser
            	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;		//Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })                		//PictVar,When,Ini BRW,GRP SXG,Folder
            	
	aAdd(aSX3, {"STP",Nil,"TP_APROPRI","C",1,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1006,STR1006,STR1006,;     					// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Apropriado?"
            	STR1007,STR1007,STR1007,;  						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Apropriado - integracao"
            	"@!",;                                    		//Picture
            	"PERTENCE('12')",;                              //Valid
            	X3_NAOUSADO_USADO,;                       		//Usado
            	"'2'" ,;                                  		//Relacao
            	" ",1,X3_NAOUSADO_RESERV," "," ",;        		//F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                     		//Propri,Browse,Visual,Context,Obrigat
            	" ",;                                      		//VldUser
            	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;		//Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })                		//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3, {"TPP",Nil,"TPP_APROPR","C",1,0,;          		//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
            	STR1006,STR1006,STR1006,;     					// "Cont. Inicio"  //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Apropriado?"
            	STR1007,STR1007,STR1007,;  						//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Apropriado - integracao"
            	"@!",;                                    		//Picture
            	"PERTENCE('12')",;                              //Valid
            	X3_NAOUSADO_USADO,;                       		//Usado
            	"'2'" ,;                                  		//Relacao
            	" ",1,X3_NAOUSADO_RESERV," "," ",;        		//F3,Nivel,Reserv,Check,Trigger
            	"S","N","A","R"," ",;                     		//Propri,Browse,Visual,Context,Obrigat
            	" ",;                                      		//VldUser
            	"1=Sim;2=Nao","1=Sim;2=Nao","1=Sim;2=Nao",;		//Box Port.,Box Esp.,Box Ing.
            	" "," "," "," "," "," " })                		//PictVar,When,Ini BRW,GRP SXG,Folder
	
	//-----------------
	//INCLUSAO TUT   
	//-----------------
	aAdd(aSX3, {"TUT",Nil,"TUT_FILIAL","C",Nil,Nil,; 						//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0123,STR0123,STR0123,;								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Filial"
					STR1008,STR1008,STR1008,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Filial do Sistema"
					"",;													//Picture
					"",;													//Valid
					X3_NAOUSADO_USADO,;										//Usado
					"",;													//Relacao
					"",0,X3_NAOUSADO_RESERV,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","N"," "," "," ",;									//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing.
					"","","","033","",; 									//PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","",""," "," "})									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TUT",Nil,"TUT_CODBEM","C",16,0,; 							//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1009,STR1009,STR1009,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Bem"
					STR1010,STR1010,STR1010,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo do Bem"
					"@!",;													//Picture
					'EXISTCPO("ST9",M->TUT_CODBEM) .And. MNTA370VLD()',;	//Valid
					X3_NAOALTERA_USADO,;									//Usado
					'',;													//Relacao
					"ST9",0,X3_OBRIGAT_RESERV,"","",;						//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;						//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 										//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TUT",Nil,"TUT_TPCONT","C",1,0,; 							//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1011,STR1011,STR1011,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Tipo Cont."
					STR1012,STR1012,STR1012,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Tipo Contador"
					"@!",;													//Picture
					"MNTA370VLD()",;										//Valid
					X3_NAOALTERA_USADO,;									//Usado
					'',;													//Relacao
					"",0,X3_OBRIGAT_RESERV,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;						//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"1=Primeiro;2=Segundo",;
					"1=Primeiro;2=Segundo",;
					"1=Primeiro;2=Segundo",;								//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 										//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TUT",Nil,"TUT_CLSPRE","C",1,0,; 							//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1013,STR1013,STR1013,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Class. Preço"
					STR1014,STR1014,STR1014,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ##"Classificacao do Preço"
					"@!",;													//Picture
					"PERTENCE('1234') .And. MNTA370VLD()",;					//Valid
					X3_EMUSO_USADO,;										//Usado
					'',;													//Relacao
					"",0,X3_RESERV_USADO,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_OBRIGATORIO,;						//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"1=Manual;2=Custo Hora;3=Custo Standard;4=Custo Medio",;
					"1=Manual;2=Custo Hora;3=Custo Standard;4=Custo Medio",;
					"1=Manual;2=Custo Hora;3=Custo Standard;4=Custo Medio",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 										//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 							   		//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUT",Nil,"TUT_VALOR","N",12,2,; 							//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1015,STR1015,STR1015,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Valor"
					STR1015,STR1015,STR1015,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Valor"
					"@E 999,999,999.99",;							 		//Picture
					'Positivo()',;											//Valid
					X3_EMUSO_USADO,;										//Usado
					'',;													//Relacao
					"",0,X3_RESERV_USADO,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;							 		//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing
					"","M->TUT_CLSPRE = '1'","","","",; 					//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 							 		//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUT",Nil,"TUT_CUSTHO","N",9,2,; 				   			//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1016,STR1016,STR1016,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Custo Hora"
					STR1016,STR1016,STR1016,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Custo Hora"
					"@E 999,999.99",;										//Picture
					"",;													//Valid
					X3_EMUSO_USADO,;										//Usado
					'',;													//Relacao
					"",0,X3_RESERV_USADO,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;									//Propri,Browse,Visual,Context,Obrigat
					"",;   													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 										//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUT",Nil,"TUT_CODPRO","C",TAMSX3("B1_COD")[1],0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1017,STR1017,STR1017,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Produto"
					STR1018,STR1018,STR1018,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Codigo do Produto"
					"@!",;													//Picture
					'EXISTCPO("SB1",M->TUT_CODPRO) .And. MNTA370VLD	()',;	//Valid
					X3_EMUSO_USADO,;										//Usado
					'',;													//Relacao
					"SB1",0,X3_RESERV_USADO,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;									//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing.
					""," ","","030","",; 									//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUT",Nil,"TUT_LOCAL","C",TAMSX3("B1_LOCPAD")[1],0,; 							//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1019,STR1019,STR1019,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Local"
					STR1020,STR1020,STR1020,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Local do Produto"
					"@!",;													//Picture
					'EXISTCPO("SB2",M->TUT_CODPRO+M->TUT_LOCAL)',;			//Valid
					X3_EMUSO_USADO,;										//Usado
					'',;													//Relacao
					"",0,X3_RESERV_USADO,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;									//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing.
					""," ","","024","",; 									//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	"TUT",Nil,"TUT_CUSTD","N",12,2,; 							//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1021,STR1021,STR1021,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Custo Stand."
					STR1022,STR1022,STR1022,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Custo Standard"
					"@E 999,999,999.99",;									//Picture
					' ',;													//Valid
					X3_EMUSO_USADO,;										//Usado
					'',;													//Relacao
					"",0,X3_RESERV_USADO,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;									//Propri,Browse,Visual,Context,Obrigat
					"",;													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 										//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TUT",Nil,"TUT_CUSTM","N",14,4,; 							//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1023,STR1023,STR1023,; 								//Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Custo Médio"
					STR1023,STR1023,STR1023,;								//Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Custo Médio"
					"@E 999,999,999.9999",;									//Picture
					'',;													//Valid
					X3_EMUSO_USADO,;										//Usado
					'',;													//Relacao
					"",0,X3_RESERV_USADO,"","",;							//F3,Nivel,Reserv,Check,Trigger
					"S","N","V","V","",;									//Propri,Browse,Visual,Context,Obrigat
					"",;   													//VldUser
					"","","",;												//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 										//PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","",""," "}) 									//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//-----------------
	//INCLUSAO TUT   
	//-----------------
	aAdd(aSX3, {"ST9",Nil,"T9_INSTALA","C",1,0,; 								 //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1024,STR1024,STR1024,;									 //Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Instalacao?"
					STR1025,STR1025,STR1025,;									 //Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Local de instalacao"
					"@!",;														 //Picture
					"Pertence('12')",;										     //Valid
					X3_EMUSO_USADO,;											 //Usado
					"IF(Inclui,'1',ST9->T9_INSTALA)",;							 //Relacao
					"",0,X3_RESERV_USADO,"","",;								 //F3,Nivel,Reserv,Check,Trigger
					"S","S"," "," "," ",;										 //Propri,Browse,Visual,Context,Obrigat
					"",;														 //VldUser
					"1=Local;2=Cliente","1=Local;2=Cliente","1=Local;2=Cliente",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; 											 //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","",""," "," "})										 //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aHelp,{"TQB_INTPRJ",STR1026,Nil,Nil}) //"Código do projeto no sistema backoffice para integração."
	aAdd(aHelp,{"TQB_INTTSK",STR1027,Nil,Nil}) //"Código da tarefa no sistema backoffice para integração."
	aAdd(aHelp,{"TJ_INTPRJ" ,STR1026,Nil,Nil}) //"Código do projeto no sistema backoffice para integração."
	aAdd(aHelp,{"TS_INTPRJ" ,STR1026,Nil,Nil}) //"Código do projeto no sistema backoffice para integração."
	aAdd(aHelp,{"TJ_INTTSK" ,STR1027,Nil,Nil}) //"Código da tarefa no sistema backoffice para integração."
	aAdd(aHelp,{"TS_INTTSK" ,STR1027,Nil,Nil}) //"Código da tarefa no sistema backoffice para integração."
	aAdd(aHelp,{"TJ_FATURA" ,STR1028,Nil,Nil}) //"Indica se a ordem de serviço já foi faturada para integração."
	aAdd(aHelp,{"TS_FATURA" ,STR1028,Nil,Nil}) //"Indica se a ordem de serviço já foi faturada para integração."
	aAdd(aHelp,{"TJ_APROPRI",STR1029,Nil,Nil}) //"Indica se a ordem de serviço já foi apropriada para integração."
	aAdd(aHelp,{"TS_APROPRI",STR1029,Nil,Nil}) //"Indica se a ordem de serviço já foi apropriada para integração."
	aAdd(aHelp,{"TP_APROPRI",STR1030,Nil,Nil}) //"Indica se o contador já foi apropriado para integração."
	aAdd(aHelp,{"TPP_APROPR",STR1030,Nil,Nil}) //"Indica se o contador já foi apropriado para integração."
	
	aAdd(aHelp,{"TUT_FILIAL",STR1008,Nil,Nil}) //"Filial do sistema."
	aAdd(aHelp,{"TUT_CODBEM",STR1031,Nil,Nil}) //"Código de identificação do bem."
	aAdd(aHelp,{"TUT_TPCONT",STR1032,Nil,Nil}) //"Tipo de contador relacionado ao indicador de uso do objeto de manutenção: 1=primeiro;2=segundo."
	aAdd(aHelp,{"TUT_CLSPRE",STR1033,Nil,Nil}) //"Classificação de preço para o indicador de uso: 1=Manual;2=Custo Hora;3=Custo Standard;4=Custo Medio."
	aAdd(aHelp,{"TUT_VALOR" ,STR1034,Nil,Nil}) //"Valor do indicador de uso quando classificação de preço é manual."
	aAdd(aHelp,{"TUT_CUSTHO",STR1035,Nil,Nil}) //"Custo Hora para quando a classificação do preço e por custo hora."
	aAdd(aHelp,{"TUT_CODPRO",STR1036,Nil,Nil}) //"Código do produto associado ao custo do indicador de uso do objeto de manutenção."
	aAdd(aHelp,{"TUT_LOCAL" ,STR1037,Nil,Nil}) //"Local do armazém do produto associado ao custo do indicador de uso do objeto de manutenção."
	aAdd(aHelp,{"TUT_CUSTD" ,STR1038,Nil,Nil}) //"Custo Standard do produto associado ao indicador de uso do objeto de manutenção."
	aAdd(aHelp,{"TUT_CUSTM" ,STR1039,Nil,Nil}) //"Custo médio do produto associado ao indicador de uso do objeto de manutenção."
	
	aAdd(aHelp,{'T9_INSTALA',STR1040,Nil,Nil}) //"Indica se a instalação é local ou se está alocado em algum cliente (prestação de serviço)."
	aAdd(aHelp,{'T9_CLIENTE',STR1041,Nil,Nil}) //"Se a instalação for 'local', representa o código do cliente a quem o bem está diretamente relacionado e é utilizado unicamente em produção. Por exemplo: moldes. Se for em 'cliente', é o código do cliente em que está alocado."
	
	// Consulta para listar as Tarefas do Projeto informado na Apropriação de Custo
	aAdd(aSXB,{"MNTAF9","1","01","DB" ,STR1042,STR1042,STR1042,"AF9"			}) //"Tarefas"
	aAdd(aSXB,{"MNTAF9","2","01","03" ,STR1043,STR1043,STR1043,"03"				}) //"Tarefa"
	aAdd(aSXB,{"MNTAF9","4","01","01" ,STR1043,STR1043,STR1043,"AF9_TAREFA"		}) //"Tarefa"	
	aAdd(aSXB,{"MNTAF9","4","01","02" ,STR1044,STR1044,STR1044,"AF9_DESCRI"		}) //"Descrição"
	aAdd(aSXB,{"MNTAF9","4","01","03" ,STR1045,STR1045,STR1045,"AF9_QUANT"		}) //"Quantidade"
	aAdd(aSXB,{"MNTAF9","4","01","04" ,STR1046,STR1046,STR1046,"AF9_UM"			}) //"UM"
	aAdd(aSXB,{"MNTAF9","5","01","","","","","AF9->AF9_TAREFA"					})
	aAdd(aSXB,{"MNTAF9","6","01","","","","","AF9->AF9_PROJET == M->TJ_INTPRJ"	})	
	
	aAdd(aSX6, {'MV_PRODFER','C',	STR1047,; //"Item de estoque que indica Ferramentas no SIGAMNT"
								 	STR1047,; //"Item de estoque que indica Ferramentas no SIGAMNT"
								 	STR1047,; //"Item de estoque que indica Ferramentas no SIGAMNT"
								 	STR1048,; //'utilizado para integracao com Mensagem Unica '
								 	STR1048,; //'utilizado para integracao com Mensagem Unica ' 
	 							 	STR1048,; //'utilizado para integracao com Mensagem Unica '
									' ',;
									' ',;
									' ',;
								 	'FERRAMENTA','FERRAMENTA','FERRAMENTA','S'})
								 			
	aAdd(aSX6, {'MV_NGINTER','C',	STR1049,; //'Indica se esta integrado a outro ERP (L=Logix,'
								 	STR1049,; //'Indica se esta integrado a outro ERP (L=Logix,'
									STR1049,; //'Indica se esta integrado a outro ERP (L=Logix,'
									STR1050,; //'R=RM, M=Mensagem Unica, N=Nao).'
									STR1050,; //'R=RM, M=Mensagem Unica, N=Nao).'
									STR1050,; //'R=RM, M=Mensagem Unica, N=Nao).'
									'',;
									'',;
									'',;
						 			'M','M','M','S'}) 
								 			
//	aAdd(aSX6, {'MV_NGMUAPR','C','Na integracao por mensagem unica do MNT, qual a  ',;
//								 			'Na integracao por mensagem unica do MNT, qual a  ',;
//											'Na integracao por mensagem unica do MNT, qual a  ',;
//											'abordagem utilizada para apropriacao de custos',;
//											'abordagem utilizada para apropriacao de custos',;
//											'abordagem utilizada para apropriacao de custos',;
//											'1=OS; 2=Contador; ou a soma das opcoes (3). ',;
//											'1=OS; 2=Contador; ou a soma das opcoes (3). ',;
//											'1=OS; 2=Contador; ou a soma das opcoes (3). ',;
//								 			'3','3','3','S'})
	
	//-----------------
	// Criacao de SX9
	//-----------------
	
	//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE
	
	//Projetos
	aAdd(aSX9,{"AF8","","TQB","AF8_PROJET"	, "TQB_INTPRJ"	,"S","1","N","","S","S"})
	aAdd(aSX9,{"AF8","","STJ","AF8_PROJET"	, "TJ_INTPRJ"	,"S","1","N","","S","S"})
	aAdd(aSX9,{"AF8","","STS","AF8_PROJET"	, "TS_INTPRJ"	,"S","1","N","","S","S"})

	//Tarefas
	aAdd(aSX9,{"AF9","","TQB","AF9_TAREFA"	, "TQB_INTTSK"	,"S","1","N","","S","S"})
	aAdd(aSX9,{"AF9","","STJ","AF9_TAREFA"	, "TJ_INTTSK"	,"S","1","N","","S","S"})
	aAdd(aSX9,{"AF9","","STS","AF9_TAREFA"	, "TS_INTTSK"	,"S","1","N","","S","S"})
	
	//Bem
	aAdd(aSX9,{"ST9","","TUT","T9_CODBEM"	, "TUT_CODBEM"	,"S","1","N","","S","S"})

	//Descrição genérica do produto
	aAdd(aSX9,{"SB1","","TUT","B1_COD"		, "TUT_CODPRO"	,"S","1","N","","S","S"})
 
Return