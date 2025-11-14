#Include "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT41 ³ Autor ³Rodrigo Soledade       ³ Data ³15/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria novos campos na tabela Diagnostico(TMT)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT41()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT41INI() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT41INI ³Autor ³Rodrigo Soledade       ³ Data ³15/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT41                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT41INI()
	
	aSX2      := {}
	aSX3      := {}
	//aSIX      := {}
	aHelp     := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd (aSX2, {"TMT",Nil,Nil,Nil,Nil,Nil})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
 
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼  
	
	aAdd(aSx3Alter,{"TMT","TMT_AVODSE","X3_USADO",X3_EMUSO_USADO})
	aAdd(aSx3Alter,{"TMT","TMT_AVODSE","X3_RESERV",X3_USADO_RESERV})
	aAdd(aHelp,{"TMT_AVODSE",STR0971+CRLF+CRLF,,," "})//"Informe o resultado da acuidade visual do olho direito." 

		  
	aAdd(aSx3Alter,{"TMT","TMT_AVOESE","X3_USADO",X3_EMUSO_USADO})
	aAdd(aSx3Alter,{"TMT","TMT_AVOESE","X3_RESERV",X3_USADO_RESERV})  
	aAdd(aSx3Alter,{"TMT","TMT_AVOESE","X3_TITULO",STR0975})//"Ac.V.O.E.S/C"
	aAdd(aHelp,{"TMT_AVOESE",STR0972+CRLF+CRLF,,," "})//"Informe o resultado da acuidade visual do olho esquerdo."
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	
	
	aAdd(aSX3,{	"TMT",Nil,"TMT_PULSO","C",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0965,STR0965,STR0965,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Pulso"
					STR0965,STR0965,STR0965,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Pulso"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","3",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            
			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{"TMT_PULSO",STR0966+CRLF+CRLF,,," "})//"Numero de pulsações por minuto."# 

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
 
  	aAdd(aSX3,{	"TMT",Nil,"TMT_RESPI","C",12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0967,STR0967,STR0967,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Respiração"
					STR0967,STR0967,STR0967,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Respiração"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","3",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{"TMT_RESPI",STR0968+CRLF+CRLF,,," "})//"Respiração em MPM(movimentos por minuto)."#  

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
 
  	aAdd(aSX3,{	"TMT",Nil,"TMT_DINAMO","N",9,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0969,STR0969,STR0969,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Dinamometria"
					STR0969,STR0969,STR0969,; //Desc. Port.,Tit.Esp.,Tit.Ing.##
					"@E 99,999.999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","3",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra  

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{"TMT_DINAMO",STR0970+CRLF+CRLF,,," "})//"Resultado do exame de dinamometria"#  					

Return   
