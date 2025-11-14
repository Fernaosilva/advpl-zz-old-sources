#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH106145  ³ Autor ³ MARCELO JOSE          ³ Data ³ 09/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function GH106145()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho				:= .F.
lAtuMnu					:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd 	ON INIT If(	lHistorico,(Processa({|lEnd| ProcATU(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU(lEnd)
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de perguntas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Perguntas...")
			cTexto += GeraSX1()

			End Transaction
	
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				dbSelectArea(aArqUpd[nx])
			Next nX		

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit	
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX1()
Local aHelpPor  := {}
	Local aHelpSpa := {}
	Local aHelpEng := {}
	Local aPergs   := {}
	Local _sAlias  := Alias()
 Local nCtaFor  := 1
 
	DbSelectArea("SX1")
	FOR nCtaFor := 1 to 15
 	If MsSeek(PADR("HSPRB4", Len(SX1->X1_GRUPO))) // Se encontrar a pergunta , não faz nada, pois ja foi criada.
	 	RecLock("SX1", .F.)
 		 dbDelete()
	  MsUnlock()
	Endif                 
	NEXT
 
 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informe o codigo inicial do Medico ")
 AADD(aHelpSpa,"Informe o codigo inicial do Medico ")
 AADD(aHelpEng,"Informe o codigo inicial do Medico ")
 AADD(aPergs,{"CRM medico","CRM medico","CRM medico","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","MED","N","","",aHelpPor,aHelpSpa,aHelpEng}) 


 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informe o codigo final do Medico.  ")
 AADD(aHelpSpa,"Informe o codigo final do Medico.  ")
 AADD(aHelpEng,"Informe o codigo final do Medico.  ")
 AADD(aPergs,{"Ate o CRM medico","Ate o CRM medico","Ate o CRM medico","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","MED","N","","",aHelpPor,aHelpSpa,aHelpEng})  

 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Pular pagina qdo mudar Prestador. ")
 AADD(aHelpSpa,"Pular pagina qdo mudar Prestador. ")
 AADD(aHelpEng,"Pular pagina qdo mudar Prestador. ")
 AADD(aPergs,{"Salta Pg P/Prest.","Salta Pg P/Prest.","Salta Pg P/Prest.","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","Sim","Sim","","","Nao",; 
              "Nao","Nao","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa}) 


 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Atendimentos fatur./nao faturados.")
 AADD(aHelpSpa,"Atendimentos fatur./nao faturados.")
 AADD(aHelpEng,"Atendimentos fatur./nao faturados.")
 AADD(aPergs,{"Gerada Fatura","Gerada Fatura","Gerada Fatura","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","Sim","Sim","","","Nao",; 
              "Nao","Nao","","","Ambos","Ambos","Ambos","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa}) 

 
 AADD(aHelpPor,"Informar o Convenio inicial.      ")
 AADD(aHelpSpa,"Informar o Convenio inicial.      ")
 AADD(aHelpEng,"Informar o Convenio inicial.      ")
 AADD(aPergs,{"Do Convênio","Do Convênio","Do Convênio","mv_ch5","C",03,0,0,"G","","mv_par05","","","","","","","","","","","","","",; 
                   "","","","","","","","","","","","GCM","","","",aHelpPor,aHelpEng,aHelpSpa})  

 AADD(aHelpPor,"Informar o Convenio Final.        ")
 AADD(aHelpSpa,"Informar o Convenio Final.        ")
 AADD(aHelpEng,"Informar o Convenio Final.        ")
 AADD(aPergs,{"Ate Convênio","Ate Convênio","Ate Convênio","mv_ch6","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","",; 
                   "","","","","","","","","","","","GCM","","","",aHelpPor,aHelpEng,aHelpSpa})
 

 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar o Numero inicial do Lote.")
 AADD(aHelpSpa,"Informar o Numero inicial do Lote.")
 AADD(aHelpEng,"Informar o Numero inicial do Lote.")

 AADD(aPergs,{"Lote De","Lote De","Lote De","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","",; 
  "","","","","","","","","","","","","GAT","N","","",aHelpPor,aHelpEng,aHelpSpa})


 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar o Numero Final do Lote.  ")
 AADD(aHelpSpa,"Informar o Numero Final do Lote.  ")
 AADD(aHelpEng,"Informar o Numero Final do Lote.  ")

 AADD(aPergs,{"Lote Ate","Lote Ate","Lote Ate","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","",; 
  "","","","","","","","","","","","","GAT","N","","",aHelpPor,aHelpEng,aHelpSpa})
 

 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar a data inicial do Lote.  ")
 AADD(aHelpSpa,"Informar a data inicial do Lote.  ")
 AADD(aHelpEng,"Informar a data inicial do Lote.  ")
 AADD(aPergs,{"Da Data do Lote","Da Data do Lote","Da Data do Lote","mv_ch9","D",10,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","",;
                      "","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa})

 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar a data final do Lote.    ")
 AADD(aHelpSpa,"Informar a data final do Lote.    ")
 AADD(aHelpEng,"Informar a data final do Lote.    ")
 AADD(aPergs,{"Ate Data do Lote","Ate Data do Lote","Ate Data do Lote","mv_cha","D",10,0,0,"G","","mv_par10","","","","","","","","","","","","","",; 
                   "","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa})

 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar o Prestador inicial.     ")
 AADD(aHelpSpa,"Informar o Prestador inicial.     ")
 AADD(aHelpEng,"Informar o Prestador inicial.     ")
 AADD(aPergs,{"Prestador de","Prestador de","Prestador de","mv_chb","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","",; 
  "","","","","","","","","","","","","GAZ","","","",aHelpPor,aHelpEng,aHelpSpa})


 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar o Prestador Final.     ")
 AADD(aHelpSpa,"Informar o Prestador Final.     ")
 AADD(aHelpEng,"Informar o Prestador Final.     ")
 AADD(aPergs,{"Prestador Ate","Prestador Ate","Prestador Ate","mv_chc","C",06,0,0,"G","","mv_par12","","","","","","","","","","","","",; 
 "","","","","","","","","","","","","GAZ","","","",aHelpPor,aHelpEng,aHelpSpa})

 
 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar o tipo de Atendimento    ")
 AADD(aHelpSpa,"Informar o tipo de Atendimento    ")
 AADD(aHelpEng,"Informar o tipo de Atendimento    ")
 AADD(aPergs,{"Tipo de Atendimento","Tipo de Atendimento","Tipo de Atendimento","mv_chd","N",01,0,1,"C","","mv_par13","Internacao","Internacao","Internacao","","","Ambulatorio","Ambulatorio","Ambulatorio",; 
                   "","","Pronto Atendimento","Pronto Atendimento","Pronto Atendimento","","","Todos","Todos","Todos","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa})  

 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar o Ato Medico Inicial.    ")
 AADD(aHelpSpa,"Informar o Ato Medico Inicial.    ")
 AADD(aHelpEng,"Informar o Ato Medico Inicial.    ")
 AADD(aPergs,{"Do Ato Medico","Do Ato Medico","Do Ato Medico","mv_che","C",02,0,0,"G","","mv_par14","","","","","","","","",;
                   "","","","","","","","","","","","","","","","","GMC","","","",aHelpPor,aHelpEng,aHelpSpa})  
                                                                                                                  
 aHelpPor := {}
 aHelpSpa := {}
 aHelpEng := {}
 AADD(aHelpPor,"Informar o Ato Medico Final.    ")
 AADD(aHelpSpa,"Informar o Ato Medico Final.    ")
 AADD(aHelpEng,"Informar o Ato Medico Final.    ")
 AADD(aPergs,{"Ate o Ato Medico","Ate o Ato Medico","Ate o Ato Medico","mv_chf","C",02,0,0,"G","","mv_par15","","","","","","","","",; 
                   "","","","","","","","","","","","","","","","","GMC","","","",aHelpPor,aHelpEng,aHelpSpa})  

	AjustaSx1("HSPRB4", aPergs)
 dbSelectArea(_sAlias)
Return('SX1: ' + "ATUALIZADO..........."  + CHR(13) + CHR(10))


