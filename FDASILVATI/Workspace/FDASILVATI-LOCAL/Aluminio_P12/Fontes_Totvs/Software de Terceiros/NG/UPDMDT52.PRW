#Include "Protheus.ch"
#Include "UPDMDTCH.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDT52
                Criacao de novos campos na tabela de Agentes(TMA).
@author  Elynton Fellipe Bazzo
@since  19/12/2012
@uso	MDTA182
@version 01
//---------------------------------------------------------------------
*/ 

User Function UPDMDT52()
		Local cModulo  := "MDT"
		Local bPrepar  := {|| UPDMDT52INI()}   
		Local nVersao  := UPDVERSAO
		
		NGCriaUpd (cModulo,bPrepar,nVersao)
Return                                             

//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDT52
                Criacao de novos campos na tabela de Agentes (TMA).
@author  Elynton Fellipe Bazzo
@since  19/12/2012
@uso	MDTA182
@version 01
//---------------------------------------------------------------------
*/ 
Static Function UPDMDT52INI()


aSX2  := {}
	//Estou informando a tabela TMA que vou realizar alguma alteracao na mesma                            
	//ษอออออออออออออออป
	//บPREPARANDO SX2 บ
	//ศอออออออออออออออผ 
	aAdd (aSX2, {"TMA",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil})

***************************************************
// -- Alteracao do SX3
***************************************************

aSX3 := {}

aSX3Alter := {}

aAdd(aSX3,{"TMA",Nil,"TMA_CLASSI","C",01,0,;                  		   										   							             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Classific.","Classific.","Classific.",;    																	                     //Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Classifica็ใo dos Agentes Biol๓gicos","Classifica็ใo dos Agentes Biol๓gicos","Classifica็ใo dos Agentes Biol๓gicos",;             //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                              																            	 //Picture
	              "" ,;                                              																                 //Valid
	              X3_EMUSO_USADO,;                            																		                 //Usado
	              " " ,;                                               																             	 //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                     																	             //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                               																              	 //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                																	             //VldUser
	              "1=Bact้rias;2=Vํrus;3=Fungos;4=Parasitas","1=Bact้rias;2=Vํrus;3=Fungos;4=Parasitas","1=Bact้rias;2=Vํrus;3=Fungos;4=Parasitas",; //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })                           																                 //PictVar,When,Ini BRW,GRP SXG,Folder
	              
aAdd(aSX3,{"TMA",Nil,"TMA_FONTES","C",80,0,;                  		   														       //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Fontes Exp.","Fontes Exp.","Fontes Exp.",;     																   //Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Fontes de exposi็ใo e reservat๓rio","Fontes de exposi็ใo e reservat๓rio","Fontes de exposi็ใo e reservat๓rio",; //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                               															   //Picture
	              "" ,;                                                  														   //Valid
	              X3_EMUSO_USADO,;                                 																   //Usado
	              " " ,;                                              															   //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                    															   //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                                															   //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                															   //VldUser
	              " "," "," ",;                                       															   //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })                       											   //PictVar,When,Ini BRW,GRP SXG,Folder                          
	              
aAdd(aSX3,{"TMA",Nil,"TMA_TRANSM","C",80,0,;                  		 															   //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Transmissib.","Transmissib.","Transmissib.",;    															   //Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Transmissibilidade do vํrus/Agente","Transmissibilidade do vํrus/Agente","Transmissibilidade do vํrus/Agente",; //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                               															   //Picture
	              "" ,;                                               															   //Valid
	              X3_EMUSO_USADO,;                                																   //Usado
	              " " ,;                                             															   //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                   															   //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                                															   //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                															   //VldUser
	              " "," "," ",;                                        															   //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })                           										   //PictVar,When,Ini BRW,GRP SXG,Folder  	                    
	              
aAdd(aSX3,{"TMA",Nil,"TMA_ENTRAD","C",80,0,;                  		   	     //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Entrada","Entrada","Entrada",;                     		 //Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Entrada do vํrus","Entrada do vํrus","Entrada do vํrus",; //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                                	 //Picture
	              "" ,;                                                 	 //Valid
	              X3_EMUSO_USADO,;                                  		 //Usado
	              " " ,;                                                	 //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                     		 //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                                 	 //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                 	 //VldUser
	              " "," "," ",; 											 //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })             //PictVar,When,Ini BRW,GRP SXG,Folder
	              
aAdd(aSX3,{"TMA",Nil,"TMA_PATOGE","C",80,0,;                  		    //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Patogenicid.","Patogenicid.","Patogenicid.",;        //Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Patogenicidade","Patogenicidade","Patogenicidade",;  //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                                //Picture
	              "" ,;                                                 //Valid
	              X3_EMUSO_USADO,;                                      //Usado
	              " " ,;                                                //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                                 //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                 //VldUser
	              " "," "," ",;                                         //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })         //PictVar,When,Ini BRW,GRP SXG,Folder  	              
	                
aAdd(aSX3,{"TMA",Nil,"TMA_VIRULE","C",80,0,;                  	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Virul๊ncia","Virul๊ncia","Virul๊ncia",;      //Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Virul๊ncia","Virul๊ncia","Virul๊ncia",;      //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                        //Picture
	              "" ,;                                         //Valid
	              X3_EMUSO_USADO,;                              //Usado
	              " " ,;                                        //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;               //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                         //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                         //VldUser
	              " "," "," ",;                                 //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     }) //PictVar,When,Ini BRW,GRP SXG,Folder	              
	              
aAdd(aSX3,{"TMA",Nil,"TMA_PERSIS","C",80,0,;                  			//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Persist๊ncia","Persist๊ncia","Persist๊ncia",;     	//Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Persist๊ncia do agente biol๓gico No Ambiente","Persist๊ncia do agente biol๓gico No Ambiente","Persist๊ncia do agente biol๓gico No Ambiente",; //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                                //Picture
	              "" ,;                                                 //Valid
	              X3_EMUSO_USADO,;                                 		//Usado
	              " " ,;                                                //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                                 //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                 //VldUser
	              " "," "," ",;                                         //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })         //PictVar,When,Ini BRW,GRP SXG,Folder	              
	              
aAdd(aSX3,{"TMA",Nil,"TMA_ESTUDO","C",80,0,;                  		   							   //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Estudos","Estudos","Estudos",;     											   //Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Estudos epidemiol๓gicos","Estudos epidemiol๓gicos","Estudos epidemiol๓gicos",;  //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                                						   //Picture
	              "" ,;                                                 						   //Valid
	              X3_EMUSO_USADO,;                                 								   //Usado
	              " " ,;                                               							   //Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                     						       //F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                                							   //Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                							   //VldUser
	              " "," "," ",;                                       							   //Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })                          		   //PictVar,When,Ini BRW,GRP SXG,Folder    
	              	              
aAdd(aSX3,{"TMA",Nil,"TMA_VIASTR","C",40,0,;                  		   												//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Vias Trans.","Vias Trans.","Vias Trans.",;     													//Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Vias de Transmissใo do Agente","Vias de Transmissใo do Agente","Vias de Transmissใo do Agente",; //Desc. Port.,Desc.Esp.,Desc.Ing.
	              "@!",;                                              												//Picture
	              "" ,;                                                 											//Valid
	              X3_EMUSO_USADO,;                                  												//Usado
	              " " ,;                                               												//Relacao
	              " ",1,X3_USADO_RESERV," "," ",;                     												//F3,Nivel,Reserv,Check,Trigger
	              "S","N","A","R"," ",;                                 											//Propri,Browse,Visual,Context,Obrigat
	              " ",;                                                 											//VldUser
	              " "," "," ",;                                         											//Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "     })                            							//PictVar,When,Ini BRW,GRP SXG,Folder 
	              
//ษอออออออออออออออออออออป
//บPREPARANDO SX3 Alter บ
//ศอออออออออออออออออออออผ  

aAdd(aSx3Alter,{"TMA","TMA_GRISCO","X3_VALID","PERTENCE('123456') .AND. MDT182VAL()"})


//ษอออออออออออออออป
//บPREPARANDO HELPบ
//ศอออออออออออออออผ   
                                              
aAdd( aHelp, { "TMA_CLASSI" , 	STR0740+CRLF+;     							 //Pula Linha 
								STR0786+CRLF+;
								STR0787+CRLF+;
								STR0788+CRLF+;
								STR0789   									 , , , " " } ) 
aAdd( aHelp, { "TMA_FONTES" , 	STR0741 								     , , , " " } ) 
aAdd( aHelp, { "TMA_TRANSM" , 	STR0742 								     , , , " " } ) 
aAdd( aHelp, { "TMA_ENTRAD" , 	STR0743					 				     , , , " " } )	
aAdd( aHelp, { "TMA_PATOGE" , 	STR0744  								     , , , " " } ) 
aAdd( aHelp, { "TMA_VIRULE" , 	STR0745 								     , , , " " } ) 
aAdd( aHelp, { "TMA_PERSIS" , 	STR0746 							         , , , " " } ) 
aAdd( aHelp, { "TMA_ESTUDO" , 	STR0747 								     , , , " " } ) 
aAdd( aHelp, { "TMA_VIASTR" , 	STR0748							  		     , , , " " } ) 
                
		              
Return		