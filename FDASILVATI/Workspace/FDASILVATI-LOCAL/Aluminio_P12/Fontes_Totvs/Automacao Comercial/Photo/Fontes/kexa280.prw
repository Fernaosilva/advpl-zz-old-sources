#include "rwmake.ch"          // incluido pelo assistente de conversao do AP5 IDE em 18/07/00
#include  "kexa280.ch"  
#include  "ap5mail.ch"  
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa280  ³ Autor ³ Marcos Quebralha      ³ Data ³ 16/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geracao de e-amail automatico                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Fabio Fongaro (TI1718) - 15/07/2003                        ³±±
±±³          ³                                                            ³±±
±±³          ³ * Validacao se a conexao e envio de email foi bem suce-    ³±±
±±³          ³   dido, para evitar problemas com clientes que esquecem    ³±±
±±³          ³   de se conectar antes de tentar enviar.                   ³±±
±±³          ³ * Correcao para permitir arquivos selecionados diretamente ³±±
±±³          ³   da pasta "SERVIDOR".                                     ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA280()        // incluido pelo assistente de conversao do AP5 IDE em 18/07/00

Local cArea := Alias()
Local nRec  := Recno()
Local cInd  := INdexOrd()
Local _nX, _nCont := 0, _nPos := 2
Private cServer  := ""
Private cEscArq  := ""
Private cEmailori:= ""
Private cEmaildes:= Space(250)
Private aArquivos:= {}        
Private cEnvArq  := ""
Private cTitulo  := space(40)
Private cSai     := "N"
Private aArquivos:= {}
Private cTexto   := ""
Private cTexto1  := space(40)
Private cTexto2  := space(40)
Private cTexto3  := space(40)
Private cTexto4  := space(40)
Private cTexto5  := space(40)
Private _cPasw   := ""

cEmailori := AllTrim(SuperGetMV("MV_MAILORI"))
cEmaildes := SuperGetMv("MV_MAILDES") + Space(250 - Len(SuperGetMv("MV_MAILDES")))
cServer   := AllTrim(SuperGetMV("MV_SERVER"))
_cPasw	  := SuperGetMv("MV_KMPSW")

Do While .T. 
   // Escolhe o arquivo no disco
   cEscArq:= cGetFile(STR001,OemToAnsi(STR002)) //Arquivos Texto|*.TXT|Todos os Arquivos|*.*   Escolha do Arquivo p/a Importacao  

   If !(Empty(cEscArq))
       If Len(alltrim(cEscArq)) > 60
          MsgAlert(STR003,STR000)  //O Caminho do diretorio com o arquivo deve ter menos de 60 caracteres,ATENCAO
          lOOP
       ENDIF  

       cEscArq := Upper(cEscArq)
       For _nX := 1 to Len(cEscArq)
       	  If SubStr(cEscArq,_nX,1) == "\" .AND. _nCont < 2
       	     _nCont := _nCont + 1
       	     _nPos  := _nX
       	  Endif
       Next _nX
       _nCont := 0
       
       If LEFT(cEscArq,1) <> "\"
	       If !(Upper(GetSrvProfString("ROOTPATH","")) == Left(cEscArq,_nPos ))//- 1))
	          MsgAlert(STR004+Upper(GetSrvProfString("ROOTPATH","")),STR000)  //Os arquivos devem estar abaixo do diretorio AP5
	          lOOP
	       ENDIF  
       EndIf

       If AT(GetSrvProfString("ROOTPATH",""),cEscArq) <> 0
	       cEscArq:= Stuff(cEscArq,1,Len(GetSrvProfString("ROOTPATH","")),"")
       EndIf
       
       If ASCAN(aArquivos,cEscArq) == 0
       		AADD(aArquivos,cEscArq)
       		Loop
       EndIf
   Endif                      
   
//   If Len(aArquivos) > 0
    
	   @ 170,180  To 450,742 Dialog odlg Title STR005   //Envio de e-mail automatico
	   @ 005,010  To 133,230
	   @ 015,014  Say STR006 + cServer     Size 141,8  //Servidor
	   @ 030,014  Say STR007 + cEmailori   Size 141,8  //Email Origem  
	   @ 045,014  Say STR008 + cEmailDes   Size 141,8  //Email Destino 
	   @ 060,014  Say STR009                           //Titulo 
	   @ 075,014  Say STR010                           //Texto 

	   @ 045,047  Get cEmailDes								Size 173,8  //Email Destino 
	   @ 060,040  Get cTitulo  Picture "@!"         	Size 180,8 
	   @ 075,040  Get cTexto1  Picture "@!"           	Size 180,8 
	   @ 085,040  Get cTexto2  Picture "@!"           	Size 180,8 
	   @ 095,040  Get cTexto3  Picture "@!"           	Size 180,8 
	   @ 105,040  Get cTexto4  Picture "@!"        	   Size 180,8 
	   @ 115,040  Get cTexto5  Picture "@!"         	Size 180,8 

	   @ 075,242  BmpButton  Type 1   Action  (ODLG:end(),Envia())                
	   @ 090,242  BmpButton  Type 2   Action  (ODLG:end(),cSai := "S")                
	   @ 105,242  BmpButton  Type 4   Action  (ODLG:end())                
	   @ 120,242  BmpButton  Type 15  Action  VerArqs()
  
	   Activate dialog odlg 
	   If cSai == "S"
	     dbSelectArea(cArea)
	     dbSetOrder(cInd)
	     dbGoto(nRec)
	     Return
	   Endif
//	Else
//		Exit
//	EndIf
End    

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa280  ³ Autor ³ Marcos Quebralha      ³ Data ³ 16/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta regua para processamento.		   					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION ENVIA()

Processa({|| envEmail()})// Substituido pelo assistente de conversao do AP5 IDE em 18/07/00 ==>     Processa({|| Execute(ML_TXT1)},"Processando "+cArq+" ...")

Return(.T.)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa280  ³ Autor ³ Marcos Quebralha      ³ Data ³ 16/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia o e-mail com os arquivos escolhidos				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista    ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³31.01.06³092015³Tenta realizar n (conforme o parametro    ³±±
±±³            ³        ³      ³MV_KMTDIAL)  conexoes para envio de e-mail³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION EnvEmail()
Local _lOk := .F.
Local _lConect := .F.
Local nTenta   := GetNewPar("MV_KMTDIAL",5) // Usar o mesmo numero de tentativas de conexao dial-up para o reenvio
Local a , c 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o conteudo do parametro estiver em branco,³
//³preenche com 1 (para uma tentativa de conexao).³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTenta   := If(nTenta<1,1,nTenta)

ProcRegua(10)

For c:= 1 to 15
   IncProc(STR013)     //Enviando email...
next   

For a:= 1 to Len(aArquivos) 
   cEnvArq:= cEnvArq + aArquivos[a]+","
Next
cTexto:= cTexto1+CHR(13)+cTexto2+CHR(13)+cTexto3+CHR(13)+cTexto4+CHR(13)+cTexto5

/* SUBSTITUIDA PELA FUNCAO DE E-MAIL
CONNECT SMTP SERVER cServer  ACCOUNT  cEmailori   PASSWORD "" RESULT _lOk
IF !_lOk
   MsgAlert(OemToAnsi(STR016)) // "Erro na conexao - Nao foi possivel estabelecer a conexao com o servidor SMTP!"
   
Else   
	SEND MAIL FROM cEmailori  to  cEmaildes   SUBJECT cTitulo   BODY  cTexto  ATTACHMENT cEnvArq  RESULT _lOk
EndIf	

DISCONNECT SMTP SERVER
*/

// Conecta a internet, caso esteja configurado no cadastro de discadores
// Caso nao exista conexao, subtende-se que a conexao sera via speedy
_lConect := .F.
If PD9->(RecCount()) > 0
   _lConect:= kConect()
Endif

While nTenta > 0
	
	_lOk := KSendMail(cEmailori,_cPasw,cServer,cEmailori,cEmaildes,cTitulo,cTexto,cEnvArq,"","",.F.)
	
	If _lOk
		Exit
	Endif
		
	nTenta--

End

If !_lOk
   MsgAlert(OemToAnsi(STR017)) // "Erro no envio da mensagem - Nao foi possivel enviar a mensagem!"
Else
	MsgAlert(STR011,STR000) 
EndIf

//Se tiver conectado via dial-up desconecta
If _lConect 
   kDisconect()
Endif

cEscArq  := ""
aArquivos:= {}        
cEnvArq  := ""
cTitulo  := space(40)
cSai     := "N"
aArquivos:= {}
cTexto   := ""
cTexto1  := space(40)
cTexto2  := space(40)
cTexto3  := space(40)
cTexto4  := space(40)
cTexto5  := space(40)

Return(.t.)        // incluido pelo assistente de conversao do AP5 IDE em 18/07/00
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa280  ³ Autor ³ Marcos Quebralha      ³ Data ³ 16/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao carrega um multiline com os arquivos escolhidos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerArqs      

Local a
 
If Len(aArquivos) == 0
  Return(.F.)
Endif  

aHeader:= {}
aCols  := {}

AADD(aHeader,{STR015,"ARQUIVOS","@!",60,0,,,"C",})		//"Arquivos"

For a:= 1  to Len(aArquivos)
     AADD(aCols,Array(Len(aHeader)+1))
     nLin := Len(aCols)
     aCols[nLin,Len(aHeader)+1] := .F.
     aCols[a,1] := aArquivos[a]
Next 

@ 210,252   To 449,745 Dialog odlg1 Title STR012   //Arquivos Escolhidos p/a envio
@ 103,005  Say STR014				//"<DEL>   Deleta Arquivos"		
@ 5,1  TO 99,246 MULTILINE DELETE VALID .T. Object oMulti
@ 103,190  BmpButton Type 1 Action close(odlg1) 
Activate   Dialog odlg1 

cEnvArq:= ""
aArquivos:= {}
For a:= 1 to Len(aCols) 
   If Acols[a,Len(aheader)+1]== .F. 
      AADD(aArquivos,aCols[a,1])
   Endif
Next

Return(.T.)