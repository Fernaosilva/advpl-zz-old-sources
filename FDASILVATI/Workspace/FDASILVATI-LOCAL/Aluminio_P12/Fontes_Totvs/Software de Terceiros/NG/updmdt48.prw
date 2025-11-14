#Include "Protheus.ch"   
#Include "UPDMDTCH.CH"
#define UPDVERSAO 1 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT48 ³ Autor ³Pedro Cardoso Furst    ³ Data ³08/05/2012		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria campos para executar eleição extraordinária			    ³±±                                                             

±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     			    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT48()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT48INI() }
	Local nVersao := UPDVERSAO 
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDTA5INI ³Autor ³Pedro Cardoso Furst    ³ Data ³08/05/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       | UPDMDTA5                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT48INI()

	aSX3 		 := {}
	aSX2  	 := {}
	//                            
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd (aSX2, {"TNN",Nil,Nil,Nil,Nil,Nil,Nil,})
	aAdd (aSX2, {"TNQ",Nil,Nil,Nil,Nil,Nil,Nil,})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
  
	aAdd(aSX3,{	"TNN",Nil,"TNN_CODORI","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0698,STR0698,STR0698,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Cód. Origem"
					STR0694,STR0694,STR0694,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Código Origem"
					"@!",;//Picture
					"",;//Valid
			   	X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser                                             
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","TNNEXTRAWH('')","","","1",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra            
					         
	aAdd(aSX3,{	"TNQ",Nil,"TNQ_MANEXT","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0699,STR0699,STR0699,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Mat. Test. 1"
					STR0696,STR0696,STR0696,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Matricula testemunha 1"
					"@!",;//Picture
					"",;//Valid
			   	X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","1",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   					
				
  					
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼			
					
	aAdd(aHelp,{"TNN_CODORI",STR0695,,," "})//"Campo para armazenar o numero do mandato original, em eleições extraordinárias."
	
	aAdd(aHelp,{"TNQ_MANEXT",STR0697,,," "})//"Campo para armazenar o mandato extraordinário."
	  
								
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd(aSix,{"TNQ","4","TNQ_FILIAL+TNQ_MANEXT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)",STR0700,STR0700,STR0700,"S","S"}) // "Mandato Extraordinário"	
	
Return

