#include "rwmake.ch"
#include  "kexa440.ch"
#include  "ap5mail.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA440   บAutor  ณTI1469 - Paulo Felixบ Data ณ  21/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEnvio automatico de emails                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROJETO KODAK - KRMS                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracoesณ Fabio Fongaro (TI 1718) - 15/07/2003                       บฑฑ
ฑฑบ          ณ   * Verificar se foi possivel estabelecer a conexao para   บฑฑ
ฑฑบ          ณ   envio de e-mail, e se a mensagem foi transferida corre-  บฑฑ
ฑฑบ          ณ   tamente.                                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

FUNCTION KEXA440()
LOCAL aArea, aTempDir, aArqs
LOCAL nOp, nFor
LOCAL cTitulo, cTexto, cTexto1, cTexto2, cTexto3, cTexto4, cTexto5
LOCAL cEscArq, cServer, cEmailori
LOCAL cEmaildes := Space(250)

aArea    := GetArea()
aArqs    := { }
aTempDir := { }
nOp      := 0
nFor     := 0
cTitulo  := "KDK-001 - " + STR022
cTexto   := ""
cTexto1  := STR023
cTexto2  := STR024
cTexto3  := Kx280Emp()
cTexto3  += IIF(LEN(cTexto) < 40, SPACE(40 - LEN(cTexto)), "")
cEscArq  := ""
cServer  := AllTrim(GetMV("MV_SERVER"))
cEmailori:= AllTrim(GetMV("MV_MAILORI"))
cEmaildes:= GetMv("MV_MAILDES") + Space(250 - Len(GetMv("MV_MAILDES")))

aTempDir := DIRECTORY("\ENVIAR\*.*","HS")

IF LEN(aTempDir) <> 0
   FOR nFor := 1 TO LEN(aTempDir)
      AADD(aArqs, "\ENVIAR\"+ aTempDir[nFor][1])
   NEXT
ELSE
   MSGBOX(STR014, STR015, "ALERT")
   RETURN
ENDIF

WHILE .T. 
   @ 170,180  TO 440,742 DIALOG oDlg TITLE STR005   //Envio de e-mail automatico
   @ 005,010  TO 055,230             TITLE STR025
   @ 055,010  TO 125,230
   @ 015,014  SAY STR006 + cServer      SIZE 200,8  //Servidor
   @ 028,014  SAY STR007 + cEmailori    SIZE 200,8  //Email Origem  
   @ 041,014  SAY STR008 + cEmailDes    SIZE 200,8  //Email Destino 
   @ 063,014  SAY STR001                SIZE 200,8  //Titulo 
   @ 073,014  SAY STR002                SIZE 200,8  //Texto 
   @ 083,014  SAY STR003                SIZE 200,8  //Texto 
   @ 093,014  SAY STR004                SIZE 200,8  //Texto 
   @ 103,014  SAY STR009                SIZE 200,8  //Texto 
   @ 113,014  SAY STR010                SIZE 200,8  //Texto 
   
	@ 041,047  Get cEmailDes	    		 SIZE 180,8  //Email Destino 
	
   @ 080,242  BMPBUTTON  TYPE 5   ACTION  (oDlg:End(),nOp := 1)
   @ 095,242  BMPBUTTON  TYPE 1   ACTION  (oDlg:End(),nOp := 2)
   @ 110,242  BMPBUTTON  TYPE 2   ACTION  (oDlg:End(),nOp := 3)
  
   ACTIVATE DIALOG oDlg CENTERED
   
   // Seleciona a opcao do usuario
   //
   IF     nOp == 1    // Visualizar os arquivos selecionados
      VerArqs(aArqs)
      LOOP
   ELSEIF nOp == 2    // Confirmar a operacao e processar
      cTexto := cTexto1 + cTexto2 + cTexto3
      Processa({|| envEmail(aArqs, cTexto, cServer, cEmailOri, cEmailDes, cTitulo)})   
   ENDIF

   // Sair da rotina
   EXIT
   
END    

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | EnvEmail |Autor  TI1469 - Paulo Felix | Data   21/09/2000  |
+----------+----------+----------------------------+--------------------|
|Funcao    | Enviar o email                                             |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION EnvEmail(aArquivos, cTexto, cServer, cEmailOri, cEmailDes, cTitulo)
LOCAL aArqDest
LOCAL nProc, nProcessa
LOCAL cEnvArq
LOCAL _lOk := .T.
Local _lConect := .F.
Local _cPasw    := GetMv("MV_KMPSW")

aArqDest  := { }
cEnvArq   := ""
nProcessa := (LEN(aArquivos)*3) + 5

ProcRegua(nProcessa)

IncProc(STR013)     //Processando envio...
FOR nProc := 1 TO LEN(aArquivos) 
   IncProc(STR013)     //Processando envio...
   cEnvArq:= cEnvArq + aArquivos[nProc]+","
NEXT
                                         
// Cria um novo array com o nome dos arquivos de destino apos o processamento
//
FOR nProc := 1 TO LEN(aArquivos)         
   IncProc(STR013)     //Processando envio...
   AADD(aArqDest, "\ENVIADOS\" +  SUBSTR(aArquivos[nProc], 9, LEN(aArquivos[nProc])))
NEXT

/*
IncProc(STR017) // Conectando ao servidor de mensagens

CONNECT SMTP SERVER cServer  ACCOUNT  cEmailori   PASSWORD "" RESULT _lOk

IF !_lOk
   MsgAlert(OemToAnsi(STR026)) // "Erro na conexao - Nao foi possivel estabelecer a conexao com o servidor SMTP!"

Else   
                                                      
	IncProc(STR018) // Enviando mensagem....
	SEND MAIL FROM cEmailori  to  cEmaildes   SUBJECT cTitulo   BODY  cTexto  ATTACHMENT cEnvArq  RESULT _lOk

   IF !_lOk
      MsgAlert(OemToAnsi(STR027)) // "Erro no envio da mensagem - Nao foi possivel enviar a mensagem!"
   Endif
Endif

//MsgAlert(STR011,STR000) 

IncProc(STR019) // Desconectando do servidor...
DISCONNECT SMTP SERVER
*/

// Conecta a internet, caso esteja configurado no cadastro de discadores
// Caso nao exista conexao, subtende-se que a conexao sera via speedy
_lConect := .F.
If PD9->(RecCount()) > 0
	IncProc(STR017) // Conectando ao servidor de mensagens
   _lConect:= kConect()
Endif

IncProc(STR018) // Enviando mensagem....
_lOk := KSendMail(cEmailori,_cPasw,cServer,cEmailori,cEmaildes,cTitulo,cTexto,cEnvArq,"","",.F.)

IF _lOk
	IncProc(STR020) // Email enviado com sucesso...

	// Executa a copia dos arquivos para a pasta ENVIADOS
	//
	MontaDir("\ENVIADOS")

	FOR nProc := 1 TO LEN(aArquivos)
	   IncProc(STR021)	
	   
	   If Upper(Right(aArquivos[nProc],4)) $ ".TRF|.TRE"		//Alterado para funcao que move os arquivos quando for TRF ou TRE
		   KMoveArq(aArquivos[nProc],"\ENVIADOS\")		
		Else	//Ou faz uma copia normal
			COPY FILE &(aArquivos[nProc]) TO &(aArqDest[nProc])
		EndIf	
		
	   FERASE(aArquivos[nProc])
	NEXT          
	
	MsgAlert(STR020) 
Else
	MsgAlert(OemToAnsi(STR027)) // "Erro no envio da mensagem - Nao foi possivel enviar a mensagem!"	
EndIf

RETURN   

/*
+----------+----------+----------------------------+--------------------+
|Programa  | VerArqs  |Autor  TI1469 - Paulo Felix | Data   21/09/2000  |
+----------+----------+----------------------------+--------------------|
|Funcao    | Exibir os arquivos que serao enviados pelo e-mail          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION VerArqs(aArquivos)
LOCAL nFor
PRIVATE aHeader, aCols

aHeader:= {}
aCols  := {}

AADD(aHeader,{STR016, STR016, "@!", 60, 0, , , "C", })

FOR nFor:= 1 TO LEN(aArquivos)
     AADD(aCols,{aArquivos[nFor], .F.})
NEXT 

// Exibicao do multiline com arquivos a serem enviados
// Este multiline e apenas para visualizacao
//
@ 210,252 TO 449,745 DIALOG oDlg1 TITLE STR012  //Arquivos Escolhidos p/a envio
@ 5,1  TO 99,246 MULTILINE VALID .T. OBJECT oMulti
@ 103,190  BMPBUTTON TYPE 1 ACTION close(odlg1) 
ACTIVATE DIALOG odlg1 CENTERED

/*
cEnvArq:= ""
aArquivos:= {}
For a:= 1 to Len(aCols) 
   If Acols[a,Len(aheader)+1]== .F. 
      AADD(aArquivos,aCols[a,1])
   Endif
Next
*/

RETURN

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx280Emp |Autor  TI1469 - Paulo Felix | Data   21/09/2000  |
+----------+----------+----------------------------+--------------------|
|Funcao    | Exibir os arquivos que serao enviados pelo e-mail          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx280Emp()
LOCAL cRet
Local aAreaSM0

dbSelectArea("SM0")
aAreaSM0 := GetArea()
dbSeek(SUBSTR(cNumEmp,1,2)  + SUBSTR(cNumEmp,3,2))
cRet := ALLTRIM(SM0->M0_NOME) + "-" + ALLTRIM(SM0->M0_FILIAL)

RestArea(aAreaSM0)

RETURN(cRet)