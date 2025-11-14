#Include "Protheus.ch"
#Include "UPDNGCH.ch"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT43 ³ Autor ³Rodrigo Soledade       ³ Data ³09/09/2011		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update cria novos campos na tabela Responsavel Comissão Eleitoral(TK8) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT43()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT43INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fFinal() }
	Local bVerEmp := {|| fVerEmp() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return                                                                    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT43INI ³Autor ³Rodrigo Soledade       ³ Data ³09/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT43                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT43INI()
	
	aSX2      := {}
	aSX3      := {}
	aSX7Alter := {}
	aSIX      := {}
	aHelp     := {}
	aSx3Alter := {}

	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd (aSX2, {"TK8",Nil,Nil,Nil,Nil,Nil,"TK8_FILIAL+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
 
	//Indice N + 2
	nITP2 := NGRETORDEM("TK8","TK8_FILIAL+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR",.T.)
								
	cPxITP2 := ""
	If Empty(nITP2)
		cPxITP2 := NGSIXPROXORD("TK8") //Proximo codigo do indice
	Else
		cPxITP2 := NGCONVINDICE(nITP2,"N") //Converte numerico p/ caracter
	Endif
	aAdd(aSix,{"TK8",cPxITP2,"TK8_FILIAL+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR",; 
				STR0976,; // "Tipo Partic. + Mandato + Filial Resp. + Matricula Resp. + Nome Partic."
				STR0976,; // "Tipo Partic. + Mandato + Filial Resp. + Matricula Resp. + Nome Partic."
				STR0976,"S","   "," ","S"}) // "Tipo Partic. + Mandato + Filial Resp. + Matricula Resp. + Nome Partic."

   
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼  
	
	aAdd(aSx3Alter,{"TK8","TK8_NOMRE","X3_BROWSE","N"})	
	aAdd(aSx3Alter,{"TK8","TK8_NOMRE","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TK8","TK8_NOMRE","X3_RESERV",X3_NAOUSADO_RESERV})
	
	aAdd(aSx3Alter,{"TK8","TK8_MATRE","X3_WHEN","MDT635HABT()"})
	aAdd(aSx3Alter,{"TK8","TK8_FILRE","X3_WHEN","MDT635HABT()"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
  
	aAdd(aSX3,{	"TK8",Nil,"TK8_TIPPAR","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0858,STR0858,STR0858,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Tipo Partic.	"
					STR0859,STR0859,STR0859,; //Desc. Port.,Tit.Esp.,Tit.Ing.##"Tipo de Participante"
					"@!",;//Picture
					"PERTENCE('12') .And. MDT635LIMP()",;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(INCLUI,'1',TK8->TK8_TIPPAR)",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"1=Funcionario;2=Externo","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            
			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{"TK8_TIPPAR",STR0860+CRLF+CRLF+STR0861,,," "})//"Indica se este tipo de participante é funcionário ou externo."# Opções: 1=Funcionario; 2=Externo

  
  	aAdd(aSX3,{	"TK8",Nil,"TK8_NOMPAR","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0862,STR0862,STR0862,; //Tit. Port.,Tit.Esp.,Tit.Ing.## "Nome Partic."
					STR0863,STR0863,STR0863,; //Desc. Port.,Tit.Esp.,Tit.Ing.## "Nome do Participante"
					"@!",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"SRA->(VDISP(TK8->TK8_MATRE,'RA_NOME'))",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","MDT635HABL()","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
            
			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aHelp,{"TK8_NOMPAR",STR0864+CRLF+CRLF+STR0865,,," "})//"Indica o nome do participante.# "Inserir o nome do participante."

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aSX7Alter,{"TK8_MATRE ","001","X7_CDOMIN","TK8_NOMPAR"})	

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  fFinal   ³Autor ³Rodrigo Soledade       ³ Data ³08/09/2011|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao executa apos atualizacao do dicionario.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT43                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFinal()
Local lCpoFil := NGCADICBASE("TK8_FILRE","D","TK8",.F.)

dbSelectArea("TK8")
dbGoTop()   
While !Eof()
	If Empty(TK8->TK8_TIPPAR)
		RecLock("TK8",.F.)
		TK8->TK8_TIPPAR := "1"
		cFilMat := If( lCpoFil , TK8->TK8_FILRE , TK8->TK8_FILRE )
		TK8->TK8_NOMPAR := Posicione("SRA",1,xFilial("SRA",cFilMat)+TK8->TK8_MATRE,"SRA->RA_NOME")
		TK8->(MsUnLock())
	Endif
	dbSelectArea("TK8")
	dbSkip()
End
NGSX3ORDER("TK8_TIPPAR","TK8","TK8_FILIAL")  
NGSX3ORDER("TK8_NOMPAR","TK8","TK8_NOMRE")

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fVerEmp   ³Autor ³Rodrigo Soledade       ³ Data ³10/10/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que obriga o usuario a executar o UPDMDT47. 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT98                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fVerEmp()
If !AliasInDic("TK8")
	NgUpdObserv("Para utilizar este processo é necessário executar primeiramente a função U_UPDMDT16.")
	Return .F.
Endif  

Return .T.   
