#Include "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT44 ³ Autor ³Rodrigo Soledade       ³ Data ³06/12/2011		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update Cria campos Matricula Testemunha na tabela  					 ³±± 
±±³          ³Acidente de trabalho(TNC)                                              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT44()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT44INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fFinal() }
		
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,/*bVerEmp*/)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT44INI ³Autor ³Rodrigo Soledade       ³ Data ³06/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT44                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT44INI()
	
	aSX3      := {}
	aSx7      := {}
	aHelp     := {}
	aSx3Alter := {}

	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd (aSX2, {"TNC"})	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	      
   
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼  

	aAdd(aSx3Alter,{"TNC","TNC_TESTE1","X3_WHEN","MDT640HAB1()"})
	aAdd(aSx3Alter,{"TNC","TNC_ENDTE1","X3_WHEN","MDT640HAB1()"})  
	aAdd(aSx3Alter,{"TNC","TNC_BAIRR1","X3_WHEN","MDT640HAB1()"})
	aAdd(aSx3Alter,{"TNC","TNC_CIDAD1","X3_WHEN","MDT640HAB1()"})  
	aAdd(aSx3Alter,{"TNC","TNC_CEP1","X3_WHEN","MDT640HAB1()"})
	aAdd(aSx3Alter,{"TNC","TNC_ESTAD1","X3_WHEN","MDT640HAB1()"})  
	aAdd(aSx3Alter,{"TNC","TNC_TELEF1","X3_WHEN","MDT640HAB1()"})  
	
	aAdd(aSx3Alter,{"TNC","TNC_TESTE2","X3_WHEN","MDT640HAB2()"})
	aAdd(aSx3Alter,{"TNC","TNC_ENDTE2","X3_WHEN","MDT640HAB2()"})  
	aAdd(aSx3Alter,{"TNC","TNC_BAIRR2","X3_WHEN","MDT640HAB2()"})
	aAdd(aSx3Alter,{"TNC","TNC_CIDAD2","X3_WHEN","MDT640HAB2()"})  
	aAdd(aSx3Alter,{"TNC","TNC_CEP2","X3_WHEN","MDT640HAB2()"})
	aAdd(aSx3Alter,{"TNC","TNC_ESTAD2","X3_WHEN","MDT640HAB2()"})  
	aAdd(aSx3Alter,{"TNC","TNC_TELEF2","X3_WHEN","MDT640HAB2()"}) 	
	 		 
		
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
  
	aAdd(aSX3,{	"TNC",Nil,"TNC_MTEST1","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0977,STR0977,STR0977,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Mat. Test. 1"
					STR0978,STR0978,STR0978,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Matricula testemunha 1"
					"@!",;//Picture
					"IF(VAZIO(),.T.,MDT640VALT(1))",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRA",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            
			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	                                   
	aAdd(aHelp,{"TNC_MTEST1",STR0979+CRLF+CRLF+"",,," "})//"Matricula da testemunha número 1 do acindente."
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
  
	aAdd(aSX3,{	"TNC",Nil,"TNC_MTEST2","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0980,STR0980,STR0980,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Mat. Test. 2"
					STR0981,STR0981,STR0981,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Matricula testemunha 2"
					"@!",;//Picture
					"IF(VAZIO(),.T.,MDT640VALT(2))",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"SRA",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            
			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	                                   
	aAdd(aHelp,{"TNC_MTEST2",STR0982+CRLF+CRLF+"",,," "})//"Matricula da testemunha número 2 do acindente."
  
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
aAdd(aSx7,{"TNC_MTEST1","001",;	
   		  "SRA->RA_NOME",;		
			  "TNC_TESTE1","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST1'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST1","002",;	
   		  "SRA->RA_ENDEREC",;		
			  "TNC_ENDTE1","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST1'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST1","003",;	
   		  "SRA->RA_BAIRRO",;		
			  "TNC_BAIRR1","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST1'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST1","004",;	
   		  "SRA->RA_MUNICIP",;		
			  "TNC_CIDAD1","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST1'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST1","005",;	
   		  "SRA->RA_CEP",;		
			  "TNC_CEP1","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST1'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST1","006",;	
   		  "SRA->RA_ESTADO ",;		
			  "TNC_ESTAD1","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST1'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST1","007",;	
   		  "SRA->RA_TELEFON",;		
			  "TNC_TELEF1","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST1'," ","S"}) 			  			  			  				  			  			  			  			  

			  
aAdd(aSx7,{"TNC_MTEST2","001",;	
   		  "SRA->RA_NOME",;		
			  "TNC_TESTE2","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST2'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST2","002",;	
   		  "SRA->RA_ENDEREC",;		
			  "TNC_ENDTE2","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST2'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST2","003",;	
   		  "SRA->RA_BAIRRO",;		
			  "TNC_BAIRR2","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST2'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST2","004",;	
   		  "SRA->RA_MUNICIP",;		
			  "TNC_CIDAD2","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST2'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST2","005",;	
   		  "SRA->RA_CEP",;		
			  "TNC_CEP2","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST2'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST2","006",;	
   		  "SRA->RA_ESTADO ",;		
			  "TNC_ESTAD2","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST2'," ","S"}) 
aAdd(aSx7,{"TNC_MTEST2","007",;	
   		  "SRA->RA_TELEFON",;		
			  "TNC_TELEF2","P","S","SRA",1,'xFilial("SRA")+M->TNC_MTEST2'," ","S"})
			  			  
 		  

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  fFinal   ³Autor ³Rodrigo Soledade       ³ Data ³01/02/2012|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao executa apos atualizacao do dicionario.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT44                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFinal()

	NGSX3ORDER("TNC_MTEST1","TNC","TNC_MORTE")//Posiciona o campo TNC_MTEST1 embaixo do campo TNC_MORTE. 
	NGSX3ORDER("TNC_MTEST2","TNC","TNC_TELEF1")//Posiciona o campo TNC_MTEST2 embaixo do campo TNC_TELEF1. 

Return
