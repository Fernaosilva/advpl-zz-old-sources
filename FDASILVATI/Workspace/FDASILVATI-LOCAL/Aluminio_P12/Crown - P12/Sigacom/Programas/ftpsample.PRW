#INCLUDE "PROTHEUS.CH"

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNCAO....:          | AUTOR.:Katia Cilene Cruz Bugov (JMJ) |DATA.: 05/05     ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRICAO.:  Executa FTP de arquivos no Advanced Protheus.                    ||
||                                                                               ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ULTIMAS ALTERACOES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRICAO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||20/10/06||Katia(JMJ)  ||Ajustes para o layout EDI Cromos                       ||
||14/11/07||Ronaldo     ||Ajustes busca de Arquivos                              ||
||        ||Inntecnet   ||                                                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/


User Function FTPSample()

Local cServer   := 'ftp.crowncork.com.br'
Local cDir		:= ""
Local oButton1, oButton2, oButton3

Private lConnected := .F.
Private oLbx
Private cUser, cPass 
Private cFile	  := ""
Private aFiles    := {}
Private _nFor     

/* Monta tela para a digitacao do usuario e senha */

If ! u__ftsenh()
   Return .F.
Endif   

/* Monta tela com arquivos para download */

DoConnect(cServer, @cFile, @aFiles)

DEFINE MSDIALOG _oDl1 FROM 0,0 TO 300,417 TITLE ' DownLoad ' PIXEL

@ 015,05 SAY "Arquivos:" 	Of _oDl1 PIXEL

@ 030,05 LISTBOX cFile ITEMS aFiles  SIZE 150,080 Of _oDl1 PIXEL

@ 030,158 BUTTON  "&"+"Baixar Arq." SIZE 44, 11 Of _oDl1 PIXEL;
ACTION DoDownLoad(cServer, cFile, cDir, aFiles, 1)

@ 045,158 BUTTON "&"+"Baixar Todos" SIZE 44, 11 Of _oDl1 PIXEL;
ACTION DoDownLoad(cServer, cFile, cDir, aFiles, 2)

@ 060,158 BUTTON  "&"+"Diretorio" SIZE 44, 11 Of _oDl1 PIXEL;
ACTION FTPSDIR(@cDir)

@ 075,158 BUTTON  "&"+"Sair" SIZE 44, 11 Of _oDl1 PIXEL;
ACTION (DoDisconnect(), _oDl1:End())

ACTIVATE MSDIALOG _oDl1 CENTERED

Return lconnected

/* Efetua conexao */

Static Function DoConnect(cServer, cFile, aFiles)

If lConnected
	Aviso( "", "Ja existe uma conexao ativa com um servidor FTP", {"OK"} )
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Variável Global identificadora da existência de um FireWall ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lFireWall := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Conecta ao Servidor FTP ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            

lConnected := FTPConnect ( cServer,, Alltrim(cUser), Alltrim(cPass) )

If !lConnected
	Aviso( "", "Falha de conexão ao servidor FTP...", {"OK"} )
Else
    u_Sel_For()
Endif

Return lConnected

/* Atualiza lista de arquivos do Servidor FTP. */


User Function Sel_For()

Local _oOk       := LoadBitmap( GetResources(), "LBTIK" ) // Inicializa bitmap
Local _oNo       := LoadBitmap( GetResources(), "LBNO" )
Local _nOpc      := 0 // Inicializa opcao do msdialog
Private _bOk, _bCancel

Private _oRadio, nIndex

While ( .T. )

   _nOpc := 0

   DEFINE MSDIALOG _oDlgFil TITLE OemToAnsi(" Selecione o Fornecedor para o EDI ") FROM	153,5 TO 250,361 PIXEL 
   
   @ 20, 15 Radio _oRadio    VAR _nFor ITEMS "Cromos","Novelis"  SIZE 70,10 OF _oDlgFil PIXEL    

   _bOk     := {|| _nOpc:=1,_oDlgFil:End() }
   _bCancel := {|| _nOpc:=0,_oDlgFil:End() }
 
   ACTIVATE MSDIALOG _oDlgFil CENTERED ON INIT EnchoiceBar(_oDlgFil,_bOk,_bCancel)

   If ( _nOpc == 1 ) 
       MsAguarde( { || 	DoRefresh(@cFile,@aFiles) },"Aguarde... " , , .T. )
       Exit
   EndIf

   Exit
   
EndDo

DeleteObject(_oOk) // Deleta objeto (bitmap)
DeleteObject(_oNo)

Return

Static Function DoRefresh(cFile, aFiles)
Local aList,i

If !lConnected
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lista todos arquivos do Diretorio ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


If _nFor = 1

   If FtpDirChange ('Cromos')

      aList  	:= FTPDirectory("*.*")
   
   Endif   
   
Else

   If FtpDirChange ('Novelis')

      aList  	:= FTPDirectory("*.*")
   
   Endif   
   
Endif   

If Len(aList) == 0
	Aviso( "", "Nao existe nenhum arquivo no Servidor!", {"OK"} )
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena apenas o nome dos arquivos no array ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i := 1 To Len(aList)
	aAdd(aFiles,aList[i,1])
Next i

cFile := aList[1,1]

Return .T.

/* Desconecta do Servidor FTP */

Static Function DoDisconnect()

If !lConnected
	Return .F.
Endif

lConnected := !FTPDisconnect()

If lConnected
	Aviso( "", "Falha ao tentar desconectar", {"OK"} )
Endif

Return lConnected


/* Atualiza lista de arquivos do Servidor FTP. */

Static Function DoDownLoad(cServer,cFile,cDir,aFiles,nTipo)

Local lRet, lRet2
Local cDir2
Local i

If !lConnected
	Aviso( "", "Nao conectado a um servidor FTP", {"OK"} )
	Return .F.
Endif
                            

If Empty(cDir)

   If _nFor = 1
   
      cDir := GETMV("CE_EDICROM")   
      
   Else   
   
      cDir := GETMV("MV_DIREDI")
      
   Endif
      
Endif  
   

If nTipo == 1	//Unico arquivo 

   
    cDir := Alltrim(cDir)+cFile
    
    
  	MsgRun("Aguarde... Realizando Download do arquivo "+cFile,,{||lRet := FTPDownLoad(cdir,cFile)})
  	
  	If !FTPErase( cFile )

           APMsgInfo('Problemas ao apagar o arquivo!' )

    EndIf
  
	If lRet
		Aviso( "", "Arquivo Baixado com Sucesso.", {"OK"} )
	Else
		Aviso( "", "Arquivo Nao foi Baixado!", {"OK"} )
	EndIf
	
Else			//Varios Arquivos

	lRet2 := .T.

	For i := 1 to Len(aFiles)
	
		cDir2 	:= Alltrim(cDir)+aFiles[i]
		
		MsgRun("Aguarde... Realizando Download do arquivo "+aFiles[i],,{||lRet := FTPDownLoad(cdir2,aFiles[i])})

		If !lRet
			lRet2 := .F.
		EndIf                  
		
		If !FTPErase( aFiles[i] )

           APMsgInfo('Problemas ao apagar o arquivo!' )

        EndIf


	Next i
	
	If lRet2
		Aviso( "", "Arquivos Baixados com Sucesso.", {"OK"} )
	Else
		Aviso( "", "Um ou mais Arquivos Nao foram Baixados!", {"OK"} )
	EndIf

EndIf

Return Nil

/* Seleciona Diretorio Local para gravacao de arquivo .txt */

Static Function FTPSDIR(cDir)

Local nPos

nPos := AT("\",cDir)+1
If nPos < 4
	cDir := Alltrim(Subs(cDir,nPos,Len(cDir)))
EndIf

cDir:= cGetFile(,"Selecione um Diretorio",0,"SERVIDOR\"+cDir,.T.,GETF_RETDIRECTORY)

If Empty(cDir)
	Return .F.
EndIf

Return .T.

/* Funcao para digitacao de usuario e senha */

User Function _FtSenh()

Local _oBtn1,_oBtn2,_oBtn3,_oDlg
Local _cAprov
Local _oBut1,_oBut2,_oBitMap
Local _lOk := .F.
cUser := SPACE(7)
cPass := SPACE(6)

DEFINE MSDIALOG _oDlg FROM 50,100 TO 260,430 TITLE ' Usuario/Senha de Acesso a ftp.crowncork.com.br ' PIXEL

   @ 20,02 TO 80,163 LABEL "" OF _oDlg PIXEL
   @ 6,30  SAY 'Digite a senha para o usuario ' SIZE 122,9 Of _oDlg PIXEL 
   @ 35,08 SAY 'Nome  : ' SIZE 22,9 Of _oDlg PIXEL //"Nome :"
   @ 55,08 SAY 'Senha : ' SIZE 22,9 Of _oDlg PIXEL //"Senha :"
   @ 35,43 MSGET cUser WHEN .T. SIZE 110,10 Of _oDlg PIXEL
   @ 55,43 MSGET cPass WHEN .T. SIZE 110,10 Of _oDlg PIXEL PASSWORD 
   @ 88,90 BUTTON _oBut1 PROMPT 'Ok' SIZE 30,12 Of _oDlg PIXEL Action (_lOk:=.T.,_oDlg:End())  
   @ 88,130 BUTTON _oBut2 PROMPT 'Cancela' SIZE 30,12 Of _oDlg PIXEL Action (_lOk:=.F.,_oDlg:End()) 

   @ 5,8 BITMAP _oBitmap RESOURCE "CADEADO" SIZE 20,16 Of _oDlg PIXEL NOBORDER
ACTIVATE MSDIALOG _oDlg CENTERED

Return _lOk
