#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDQIE01.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao alterar o nome das DEFINE's  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_RESERV	    "”€"              	// Usado QIE / NO BROWSE

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDQIE05  ³ Autor ³ Caio C. F.    			³ Data ³ 16.07.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de compatibilizacao das tabelas do ambiente SIGAQIE  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQIE05()

Private cArqEmp		:= "SIGAMAT.EMP"
Private __cInterNet	:= NIL
Private __lPyme 	:= .F.
Private cMessage	:= NIL
Private aArqUpd	 	:= {}
Private aREOPEN	 	:= {}
Private oMainWnd 	:= NIL
Private lEnd     	:= NIL
Private nModulo	 	:= 21 		//SIGAQIE

Set Dele On

If MsgYesNo(STR0002,Upper(STR0001))  //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
	
	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0002 //"Atualização do Dicionário"
	
	ACTIVATE WINDOW oMainWnd ;
		ON INIT (Processa({|lEnd| QIEProc(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End()) //"Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Endif
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEProc  ³ Autor ³ Caio C. F.    			³ Data ³ 16.07.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIEProc(lEnd)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := STR0007	//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

ProcRegua(1)
IncProc(STR0008) 	//"Verificando integridade dos dicionários...."

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo		:= 21 	//SIGAQIE
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)	//"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(3)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Dicionario de Dados    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012)//"Analisando Dicionario de Dados..."
			QIEAtuQ()			

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0021+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0022 From 3,0 to 340,417 PIXEL //"Atualizacao concluida "
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
EndIf 	

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEAtuQ³ Autor ³ Caio C F               ³ Data ³ 16.07.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualização das tabelas autocontida QED/QEE                 ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIEAtuQ()

Local cFilQED := FWxFilial("QED")
Local cFilQEE := FWxFilial("QEE")

//Atualização da tabela QED
DbSelectArea("QED")
QED->( dbSetOrder( 1 ) )

If	!(QED->(DbSeek(cFilQED+"A")))
	Reclock("QED",.T.)
	QED->QED_FILIAL 	:= cFilQED
	QED->QED_CODFAT 	:= "A"
	QED->QED_DESCPO 	:= "APROVADO SEM RESTRICOES    ***"
	QED->QED_DESCIN 	:= "APPROVED W/O RESTRICTIONS"
	QED->QED_DESCES 	:= "APROBADO SIN RESTRICC.    **"  
	QED->QED_FATOR	:= "1,00"
	QED->QED_CATEG	:= "1"
	QED->QED_ENTINS	:= 0
	MsUnLock()	
EndIf		

If	!(QED->(DbSeek(cFilQED+"B")))
	Reclock("QED",.T.)
	QED->QED_FILIAL 	:= cFilQED
	QED->QED_CODFAT 	:= "B"
	QED->QED_DESCPO 	:= "ACEITO COM DESVIO SIMPLES"
	QED->QED_DESCIN 	:= "ACCEPTED W/ SIMP.DEVIAT."
	QED->QED_DESCES 	:= "ACEPTADO CON DESVIO SIMPLE"  
	QED->QED_FATOR	:= "0,95"
	QED->QED_CATEG	:= "2"
	QED->QED_ENTINS	:= 0
	MsUnLock()
EndIf	

If	!(QED->(DbSeek(cFilQED+"C")))
	Reclock("QED",.T.)
	QED->QED_FILIAL 	:= cFilQED
	QED->QED_CODFAT 	:= "C"
	QED->QED_DESCPO 	:= "ACEITO COM DESVIO GRAVE"
	QED->QED_DESCIN 	:= "ACCEPTED W/ SERIOUS DEVIAT."
	QED->QED_DESCES 	:= "ACEPTADO CON DESVIO GRAVE"  
	QED->QED_FATOR	:= "0,70"
	QED->QED_CATEG	:= "2"
	QED->QED_ENTINS	:= 0
	MsUnLock()
EndIf	

If	!(QED->(DbSeek(cFilQED+"D")))
	Reclock("QED",.T.)
	QED->QED_FILIAL 	:= cFilQED
	QED->QED_CODFAT 	:= "D"
	QED->QED_DESCPO 	:= "COM SELECAO PELO FORNECEDOR"
	QED->QED_DESCIN 	:= "WITH SELECTION BY THE SUPPLIER"
	QED->QED_DESCES 	:= "CON SELECCION POR EL PROVEEDOR"  
	QED->QED_FATOR	:= "0,50"
	QED->QED_CATEG	:= "2"
	QED->QED_ENTINS	:= 2
	MsUnLock()
EndIf	

If	!(QED->(DbSeek(cFilQED+"E")))
	Reclock("QED",.T.)
	QED->QED_FILIAL 	:= cFilQED
	QED->QED_CODFAT 	:= "E"
	QED->QED_DESCPO 	:= "REJEITADO TOTALMENTE"
	QED->QED_DESCIN 	:= "FULLY REJECTED"
	QED->QED_DESCES 	:= "RECHAZADO TOTALMENTE"  
	QED->QED_FATOR	:= "0,00"
	QED->QED_CATEG	:= "3"
	QED->QED_ENTINS	:= 4
	MsUnLock()
EndIf	


If	!(QED->(DbSeek(cFilQED+"U")))
	Reclock("QED",.T.)
	QED->QED_FILIAL 	:= cFilQED
	QED->QED_CODFAT 	:= "U"
	QED->QED_DESCPO 	:= "Liberado Urgente"
	QED->QED_DESCIN 	:= "Urgently Released"
	QED->QED_DESCES 	:= "Liberado Urgente"  
	QED->QED_FATOR	:= "0,00"
	QED->QED_CATEG	:= "4"
	QED->QED_ENTINS	:= 0
	MsUnLock()
EndIf	

//Atualização da tabela QEE
DbSelectArea("QEE")
QEE->( dbSetOrder( 1 ) )

If	!(QEE->(DbSeek(cFilQEE+"A")))
	Reclock("QEE",.T.)
	QEE->QEE_FILIAL 	:= cFilQEE
	QEE->QEE_CLASSE 	:= "A"
	QEE->QEE_DESCPO 	:= "Muito Serio"
	QEE->QEE_DESCIN 	:= "Very Serious"
	QEE->QEE_DESCES 	:= "Muy serio"  
	QEE->QEE_PONTOS	:= 10
	MsUnLock()	
EndIf

If	!(QEE->(DbSeek(cFilQEE+"B")))
	Reclock("QEE",.T.)
	QEE->QEE_FILIAL 	:= cFilQEE
	QEE->QEE_CLASSE 	:= "B"
	QEE->QEE_DESCPO 	:= "Serio"
	QEE->QEE_DESCIN 	:= "Serious"
	QEE->QEE_DESCES 	:= "Serio"  
	QEE->QEE_PONTOS	:= 5
	MsUnLock()	
EndIf

If	!(QEE->(DbSeek(cFilQEE+"C")))
	Reclock("QEE",.T.)
	QEE->QEE_FILIAL 	:= cFilQEE
	QEE->QEE_CLASSE 	:= "C"
	QEE->QEE_DESCPO 	:= "Moderadamente Serio"
	QEE->QEE_DESCIN 	:= "Fairly Serious"
	QEE->QEE_DESCES 	:= "Moderadamente Serio"  
	QEE->QEE_PONTOS	:= 2
	MsUnLock()	
EndIf

If	!(QEE->(DbSeek(cFilQEE+"D")))
	Reclock("QEE",.T.)
	QEE->QEE_FILIAL 	:= cFilQEE
	QEE->QEE_CLASSE 	:= "D"
	QEE->QEE_DESCPO 	:= "Controle Interno"
	QEE->QEE_DESCIN 	:= "Internal Control"
	QEE->QEE_DESCES 	:= "Control Interno"  
	QEE->QEE_PONTOS	:= 0
	MsUnLock()	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MyOpenSM0Ex³ Autor ³ Sergio Silveira      ³ Data ³ 07.01.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Efetua a abertura do SM0 exclusivo                          ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
	Aviso( STR0016, STR0033, { "Ok" }, 2 ) //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen )