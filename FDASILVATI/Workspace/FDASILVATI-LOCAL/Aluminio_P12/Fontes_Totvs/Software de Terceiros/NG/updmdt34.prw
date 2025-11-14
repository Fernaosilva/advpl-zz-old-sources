#Include "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT89 ³ Autor ³Rodrigo Soledade       ³ Data ³08/04/2011		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria novo campo na tabela Participantes da Reunião Cipa(TNS)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT34()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT34INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fFinal() }
	Local bVerEmp := {|| fVerEmp() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT34INI ³Autor ³Rodrigo Soledade       ³ Data ³08/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT34                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT34INI()
	
	aSX2      := {}
	aSX3      := {}
	aSX7Alter := {}
	aSIX      := {}
	aHelp     := {}
	aSx3Alter := {}

	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd (aSX2, {"TNS",Nil,Nil,Nil,Nil,Nil,"TNS_FILIAL+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_TIPPAR+TNS_FILMAT+TNS_MAT+TNS_NOMPAR"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	//Indice N + 1
	nITP2 := NGRETORDEM("TNS","TNS_FILIAL+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_FILMAT+TNS_MAT",.T.)
	cPxITP2 := ""
	If Empty(nITP2)
		cPxITP2 := NGSIXPROXORD("TNS") //Proximo codigo do indice
	Else
		cPxITP2 := NGCONVINDICE(nITP2,"N") //Converte numerico p/ caracter
	Endif
	aAdd(aSix,{"TNS",cPxITP2,"TNS_FILIAL+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_FILMAT+TNS_MAT",;
				STR0875,; // "Mandato + Data Reuniao + Hora Reuniao + Filial Matr. + Matricula"
				STR0875,; // "Mandato + Data Reuniao + Hora Reuniao + Filial Matr. + Matricula"
				STR0875,"S","   "," ","S"}) // "Mandato + Data Reuniao + Hora Reuniao + Filial Matr. + Matricula"

	//Indice N + 2
	nITP2 := NGRETORDEM("TNS","TNS_FILIAL+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_TIPPAR+TNS_FILMAT+TNS_MAT+TNS_NOMPAR",.T.)
	cPxITP2 := ""
	If Empty(nITP2)
		cPxITP2 := NGSIXPROXORD("TNS") //Proximo codigo do indice
	Else
		cPxITP2 := NGCONVINDICE(nITP2,"N") //Converte numerico p/ caracter
	Endif
	aAdd(aSix,{"TNS",cPxITP2,"TNS_FILIAL+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_TIPPAR+TNS_FILMAT+TNS_MAT+TNS_NOMPAR",;
				STR0953,; // "Mandato + Data Reuniao + Hora Reuniao + Tipo Partic. + Filial Matr. + Matricula + Nome Partic."
				STR0953,; // "Mandato + Data Reuniao + Hora Reuniao + Tipo Partic. + Filial Matr. + Matricula + Nome Partic."
				STR0953,"S","   "," ","S"}) // "Mandato + Data Reuniao + Hora Reuniao + Tipo Partic. + Filial Matr. + Matricula + Nome Partic."

  
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼  
	
	aAdd(aSx3Alter,{"TNS","TNS_NOME","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TNS","TNS_NOME","X3_RESERV",X3_NAOUSADO_RESERV})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	
	aAdd(aSX3,{	"TNS",Nil,"TNS_TIPPAR","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0858,STR0858,STR0858,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Tipo Partic.	"
					STR0859,STR0859,STR0859,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Tipo de Participante"
					"@!",;//Picture
					"PERTENCE('12') .And. MDT665LIMP()",;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(INCLUI,'1',TNS->TNS_TIPPAR)",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"1=Funcionario;2=Externo","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            
			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{"TNS_TIPPAR",STR0860+CRLF+CRLF+STR0861,,," "})//"Indica se este tipo de participante é funcionário ou externo."# Opções: 1=Funcionario; 2=Externo

//----------------------------------
  
  	aAdd(aSX3,{	"TNS",Nil,"TNS_NOMPAR","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0862,STR0862,STR0862,; //Tit. Port.,Tit.Esp.,Tit.Ing.## "Nome Partic."
					STR0863,STR0863,STR0863,; //Desc. Port.,Tit.Esp.,Tit.Ing.## "Nome do Participante"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"SRA->(VDISP(TNS->TNS_MAT,'RA_NOME'))",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","MDT665HABL()","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            
			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{"TNS_NOMPAR",STR0864+CRLF+CRLF+STR0865,,," "})//"Indica o nome do participante.# "Inserir o nome do participante."

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX7Alter,{"TNS_MAT   ","001","X7_CDOMIN","TNS_NOMPAR"})	
Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  fFinal   ³Autor ³Rodrigo Soledade       ³ Data ³08/04/2011|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao executa apos atualizacao do dicionario.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT34                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFinal()
Local lCpoFil := NGCADICBASE("TNS_FILMAT","D","TNS",.F.)

dbSelectArea("TNS")
dbGoTop()   
While !Eof()
	If Empty(TNS->TNS_TIPPAR)
		RecLock("TNS",.F.)
		TNS->TNS_TIPPAR := "1"
		cFilMat := If( lCpoFil , TNS->TNS_FILMAT , TNS->TNS_FILIAL )
		TNS->TNS_NOMPAR := Posicione("SRA",1,xFilial("SRA",cFilMat)+TNS->TNS_MAT,"SRA->RA_NOME")
		TNS->(MsUnLock())
	Endif
	dbSelectArea("TNS")
	dbSkip()
End

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fVerEmp   ³Autor ³Rodrigo Soledade       ³ Data ³23/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que obriga o usuario a executar o UPDMDT47.	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT34                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Static Function fVerEmp()
If !NGCADICBASE("TNS_FILMAT","A","TNS",.F.)
	NgUpdObserv("Para utilizar este processo é necessário executar a função UPDMDT47. Para maiores informações consulte o Boletim Técnico de numero: 00000019246/2009")
	Return .F.
Endif
Return .T.    
