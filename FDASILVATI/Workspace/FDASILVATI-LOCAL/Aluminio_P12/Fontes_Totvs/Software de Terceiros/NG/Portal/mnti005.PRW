#INCLUDE "mnti005.ch"
#include "rwmake.ch"
#include "topconn.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

#define ENTER chr(13)+chr(10)
              
/*                                                              	
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PORTALNG ºAutor  ³ Ricardo Dal Ponte   º Data ³  14/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Portal de Inclusao de Solicitcao de Servicos               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Web Function PORTALNG()
Local cHtml := ""
Private txt_Nome := Space(15), txt_Senha := Space(6)

WEB EXTENDED INIT cHtml

HttpSession->cCODMEMP := ""
HttpSession->cCODMFIL := ""
HttpSession->cENVSERVER := GetEnvServer()

HttpSession->lAbreSM0   := .F.
HttpSession->PWSaEMPFIL	:= {}

I005SMAT()

HttpSession->txt_Senha  := ""
HttpSession->txt_Nome   := ""
HttpSession->FocoLogin  := 1
HttpSession->cDataMicro := MsDate()
HttpSession->nSaida     := 1
HttpSession->cRamalIni  := ""
HttpSession->Mens_Login := ""
HttpSession->cPES       := ""


WEB EXTENDED END

Return W_MNTI005()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MNTI005  ºAutor  ³ Ricardo Dal Ponte   º Data ³  14/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Portal de Inclusao de Solicitcao de Servicos               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Web Function MNTI005()
Local cHtml := ""

WEB EXTENDED INIT cHtml

HttpSession->FocoLogin  := 1
HttpSession->txt_Nome   := ""
HttpSession->txt_Senha  := ""
HttpSession->Mens_Login := ""
HttpSession->cCODMEMP   := ""
HttpSession->cCODMFIL   := ""
HttpSession->cENVSERVER := GetEnvServer()

cHtml += ExecInPage("MNTI0051")

WEB EXTENDED END

Return cHtml

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³I005SMAT  ºAutor  ³ Ricardo Dal Ponte   º Data ³  15/02/07  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Abertura do arquivo sigamat.emp                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function I005SMAT()
Local lOpen := .F. 
Local nLoop := 0

For nLoop := 1 To 5
	dbUseArea(.F.,, "SIGAMAT.EMP", "SM0")
	If !Empty(Select("SM0")) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep(100) 
Next nLoop 

If lOpen = .T. 
	dbGoTop()
		
	Do While !Eof()
	   aadd(HttpSession->PWSaEMPFIL, {SM0->M0_CODIGO,;
	                  SM0->M0_CODFIL,;
	                  Upper(substr(SM0->M0_FILIAL,1,1)) + Lower(substr(SM0->M0_FILIAL,2)),;
	                  Upper(substr(SM0->M0_NOME,1,1)) + Lower(substr(SM0->M0_NOME,2)),;
	                  "ENVNGPORTAL"+SM0->M0_CODIGO+SM0->M0_CODFIL})		
	
	   dbSkip()
	End
	
	dbSelectArea("SM0")
	dbCloseArea()
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³I005LV    ºAutor  ³ Ricardo Dal Ponte   º Data ³  14/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do Login do Usuario                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Web Function I005LV()
Local cHtml := ""
Local lLogin := .F.

WEB EXTENDED INIT cHtml

HttpSession->Mens_Login := " "

PswOrder(3)
If !PswSeek(HttpPost->txt_Senha)               
   HttpSession->Mens_Login := STR0001 //"Usuário não Cadastrado!"
   HttpSession->FocoLogin  := 1
   HttpSession->txt_Nome   := ""
   HttpSession->txt_Senha  := ""
   HttpSession->cCODMEMP := ""
   HttpSession->cCODMFIL := ""
Else
   HttpSession->CTESTE     := PswRet(1)[1,22]
   HttpSession->TQB_CDSOLI := Substr(PswRet(1)[1,1], 1, 6)
   HttpSession->TQB_NMSOLI := Substr(PswRet(1)[1,4], 1, 50)
	HttpSession->TQB_EMAIL  := Substr(PswRet(1)[1,14], 1, 50)
	HttpSession->TQB_RAMAL  := PswRet(1)[1,20]
		         
   HttpSession->txt_Nome   := PswRet(1)[1,2]
   HttpSession->txt_Senha  := HttpPost->txt_Senha
   	
	If Alltrim(HttpSession->TQB_RAMAL) = "" 
	   HttpSession->TQB_RAMAL := "0"
	EndIf
					
	HttpSession->cRamalIni := HttpSession->TQB_RAMAL
		
	lLogin := .T. 
	HttpSession->Mens_Login := STR0002 //"Acesso Autorizado!"
   HttpSession->FocoLogin  := 2

   If PswRet(1)[1][17] = .T.
		lLogin := .F. 
		HttpSession->Mens_Login := STR0003 //"Usuário BLOQUEADO!"
      HttpSession->FocoLogin  := 1
	EndIf
                                                 
   If !Empty(PswRet(1)[1][6])
      If DTOC(PswRet(1)[1][6]) < DTOC(MsDate())
		   lLogin := .F. 
		   HttpSession->Mens_Login := STR0004 //"Senha EXPIRADA!"
         HttpSession->FocoLogin  := 1
     EndIf
   EndIf
Endif	

WEB EXTENDED END

HttpSession->cCODMEMP   := ""
HttpSession->cCODMFIL   := ""
HttpSession->cENVSERVER := GetEnvServer()

Return h_MNTI0051()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IRECOVER  ºAutor  ³ Ricardo Dal Ponte   º Data ³  14/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Web Function IRECOVER()
Local cHtml := ""

WEB EXTENDED INIT cHtml

WEB EXTENDED END

HttpSession->cCODMEMP   := ""
HttpSession->cCODMFIL   := ""
HttpSession->cENVSERVER := GetEnvServer()

Return h_MNTI0051()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ILOGINOK  ºAutor  ³ Ricardo Dal Ponte   º Data ³  14/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Confirmacao de Login                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Web Function ILOGINOK()
Local cHtml := ""

WEB EXTENDED INIT cHtml 

Web Extended End      
Return W_IREDIRECT()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IREDIRECT ºAutor  ³ Ricardo Dal Ponte   º Data ³  14/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alteracao do ambiente no servidor                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Web Function IREDIRECT()
Local cHtml := ""

WEB EXTENDED INIT cHtml

cAmbiente   := HttpGet->cAmbEmp
cEnviremont := HttpGet->cAmbEnv

HttpSession->cCODMEMP := Substr(cAmbiente,12, 2)
HttpSession->cCODMFIL := Substr(cAmbiente,14, 2)

cTSTRespJob := "EMP"+HttpSession->cCODMEMP+HttpSession->cCODMFIL+"_"+cEnviremont

cSPath := GetPvProfString(cEnviremont,"SourcePath","",GetAdv97())

If Empty(cSPath)
   HttpSession->Mens_Login := STR0006+" "+cEnviremont//"Ambiente não localizado"
   HttpSession->FocoLogin  := 3

   cHtml := " <form name='FALHAAMB' method='post' action='W_IRECOVER.APW' target='_self'>"
   cHtml += " </form> "
   cHtml += " </body> "
   cHtml += " </html> "
   cHtml += " <script language='JavaScript'> "
   cHtml += " document.FALHAAMB.submit(); "
   cHtml += " </script> "

	Return cHtml
EndIf

cRespJob := GetPvProfString(cTSTRespJob,"Environment","",GetADV97())   

If Empty(cRespJob)
   HttpSession->Mens_Login := STR0007+" "+cTSTRespJob //"Working Threads não encontrada"
   HttpSession->FocoLogin  := 3
   cHtml := " <form name='FALHAWT' method='post' action='W_IRECOVER.APW' target='_self'>"
   cHtml += " </form> "
   cHtml += " </body> "
   cHtml += " </html> "
   cHtml += " <script language='JavaScript'> "
   cHtml += " document.FALHAWT.submit(); "
   cHtml += " </script> "

	Return cHtml
//	Return h_MNTI0051()
Endif	

IF !Empty(cSPath) .And. !Empty(cRespJob)
   HttpCookies->APRESPONSEJOB := cTSTRespJob

	If Empty(cHtml)
	   cHtml += " <form name='ISTART' method='post'  action='W_I005INCSS.APW' target='_self'> "
	   cHtml += " </form> "
	   cHtml += " </body> "
	   cHtml += " </html> "
	   cHtml += " <script language='JavaScript'> "
	   cHtml += " document.ISTART.submit(); "
	   cHtml += " </script> "
	EndIf
EndIf	

Web Extended End      
Return cHtml

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ I05CDSERVºAutor  ³ Ricardo Dal Ponte   º Data ³  14/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Checagem do codigo do servico                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Web Function I05CDSERV()
Local cHtml:=""
Local cCodUser := ""
Local nLen
Local cRetCdResp := "", cRetNmResp := ""
Local cCdServ := ""

HttpSession->nSaida := 2

cCdServ  := Alltrim(SubStr(HttpPost->cCdServ, 1, 6))
nLen := 6-len(cCdServ)
cCdServ := cCdServ+Space(nLen)

WEB EXTENDED INIT cHtml START "Env"

I05REFRESH()

dbSelectArea("TQ3")
dbSetOrder(1)

If dbSeek(xFilial("TQ3")+cCdServ)
   HttpSession->TQB_NMSERV := TQ3->TQ3_NMSERV
	cRetCdResp := TQ3->TQ3_CDRESP
   HttpSession->nSaida := 3
Else
   HttpSession->TQB_CDSERV := ""
   HttpSession->TQB_NMSERV := ""
   HttpSession->TQB_NOMFUN := ""
EndIf

PswOrder(2)

If !Empty(cRetCdResp)
   If PswSeek(cRetCdResp)
      cCodUser := PswRet(1)[1][1]

      cNMRESP := Alltrim(SubStr(UsrFullName(cCodUser), 1, 40))
      nLen := 40-len(cNMRESP)
      cRetNmResp := cNMRESP+Space(nLen)
   EndIf
EndIf

HttpSession->TQB_NOMFUN  := cRetNmResp

If Empty(cCdServ)
   HttpSession->TQB_CDSERV := ""
   HttpSession->TQB_NMSERV := ""
   HttpSession->TQB_NOMFUN := ""
   HttpSession->nSaida := 3
EndIf

WEB EXTENDED END

Return h_MNTI0052()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³I05REFRESHºAutor  ³ Ricardo Dal Ponte   º Data ³  19/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava conteudo da tela nas variaveis do html               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function I05REFRESH()

HttpSession->TQB_CODBEM := HttpPost->cCODBEM
HttpSession->TQB_RAMAL  := HttpPost->cRAMAL
HttpSession->TQB_DESCSS := HttpPost->cDESCSS
HttpSession->TQB_CDSERV := HttpPost->cCDSERV
//HttpSession->nSaida     := HttpPost->nSaida
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³I05CLEAR  ºAutor  ³ Ricardo Dal Ponte   º Data ³  20/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para limpar a tela de inclusao de SS                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function I05CLEAR()
HttpSession->TQB_SOLICI := ""
HttpSession->TQB_CODBEM := ""
HttpSession->TQB_NOMBEM := ""
HttpSession->TQB_CCUSTO := ""
HttpSession->TQB_NOMCUS := ""
HttpSession->TQB_CENTRA := ""
HttpSession->TQB_NOMCTR := ""
HttpSession->TQB_LOCALI := ""
HttpSession->TQB_NOMLOC := ""
HttpSession->TQB_DTABER := dDataBase 
HttpSession->TQB_HOABER := Substr(time(),1, 5)
HttpSession->TQB_DESCSS := ""
HttpSession->TQB_SOLUCA := ""
HttpSession->TQB_CDSERV := ""
HttpSession->TQB_NMSERV := ""
HttpSession->TQB_NOMFUN := ""
HttpSession->TQB_RAMAL  := HttpSession->cRamalIni

HttpSession->cCODBEM := ""
HttpSession->cCDSERV := ""
HttpSession->cDESCSS := ""
HttpSession->nSaida  := 1
HttpSession->cPESQUISA  := ""
HttpPost->cPESQUISA :=""
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ I05CDGRAVºAutor  ³ Ricardo Dal Ponte   º Data ³  19/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gravacao da Solicitacao de Servico                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Web Function I05CDGRAV()
Local cHtml:=""
LocaL cCodProSS := ""

I05REFRESH()

WEB EXTENDED INIT cHtml START "Env"

dbSelectArea("TQB")
dbSetOrder(1)

cCodProSS := GETSXENUM("TQB","TQB_SOLICI")

RecLock("TQB",.T.)
TQB->TQB_FILIAL := HttpSession->cCODMFIL
TQB->TQB_SOLICI := cCodProSS
TQB->TQB_TIPOSS := HttpSession->cTIPOSS
TQB->TQB_CODBEM := HttpSession->TQB_CODBEM
TQB->TQB_TIPOSS := HttpSession->TQB_TIPOSS
TQB->TQB_CCUSTO := HttpSession->TQB_CCUSTO
TQB->TQB_CENTRA := HttpSession->TQB_CENTRA
TQB->TQB_LOCALI := HttpSession->TQB_LOCALI

TQB->TQB_DTABER := HttpSession->TQB_DTABER
TQB->TQB_HOABER := HttpSession->TQB_HOABER
TQB->TQB_SOLUCA := "A"
TQB->TQB_RAMAL  := HttpSession->TQB_RAMAL
TQB->TQB_CDSERV := HttpSession->TQB_CDSERV
TQB->TQB_CDSOLI := HttpSession->TQB_CDSOLI
TQB->TQB_USUARI := HttpSession->TQB_CDSOLI
MsUnLock("TQB")

ConfirmSX8()

HttpSession->SOLICI := cCodProSS

dbSelectArea("TQB")
MSMM(,,,HttpSession->TQB_DESCSS,1,,,"TQB","TQB_CODMSS")
EvalTrigger() // Processa Gatilhos



/*
If TQB->TQB_SOLUCA == "A"
	DbSelectArea('SX6')
   DbsetOrder(1)
	If DbSeek(xFilial("SX6")+"MV_NGSSWRK")
	   If Alltrim(sx6->x6_conteud) == "S"
         MNTW025(TQB->TQB_SOLICI,HttpSession->cCODMEMP,HttpSession->cCODMFIL)  
   	EndIf
	Endif
EndIf
*/
WEB EXTENDED END

Return h_MNTI0053()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³I005INCSS ºAutor  ³ Ricardo Dal Ponte   º Data ³  20/12/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama tela de inclusao de SS                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMNT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Web Function I005INCSS()
Local cHtml := ""

WEB EXTENDED INIT cHtml START "Env"

I05CLEAR()

cHtml += ExecInPage("MNTI0052")

WEB EXTENDED END

Return  ""

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05CODBEM  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³20/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia do bem ou alizacao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05CODBEM(cTIPOSS)
Local cHtml:=""
Local cCODBEM:=""
Local lBEMLOC := .F.

HttpSession->nSaida := 1
HttpSession->TQB_NOMBEM  := ""
HttpSession->TQB_CCUSTO  := ""
HttpSession->TQB_NOMCUS  := ""
HttpSession->TQB_LOCALI  := ""
HttpSession->TQB_NOMLOC  := ""
HttpSession->TQB_CENTRA  := ""
HttpSession->TQB_NOMCTR  := ""

I05REFRESH()

cCODBEM :=HttpPost->cCODBEM

If HttpPost->cBEMLOC = 1
   lBEMLOC := .T.
Else
   lBEMLOC := .F.
Endif

cCODBEM  := Alltrim(SubStr(cCODBEM, 1, 16))
nLen := 16-len(cCODBEM)
cCODBEM := cCODBEM+Space(nLen)
    
lBEMLOC := .F.

HttpSession->cTIPOSS := ""

WEB EXTENDED INIT cHtml START "Env"

dbSelectArea("ST9")
dbSetOrder(1)

If dbSeek(xFilial("ST9")+cCODBEM)
   lBEMLOC := .T.
   cTIPOS:= "B"

	HttpSession->cTIPOSS  := cTIPOS

   HttpSession->TQB_NOMBEM  := NGSEEK("ST9",HttpPost->cCODBEM,1,"T9_NOME")
   HttpSession->TQB_CCUSTO  := NGSEEK("ST9",HttpPost->cCODBEM,1,"T9_CCUSTO")
   HttpSession->TQB_NOMCUS  := NGSEEK("CTT",HttpSession->TQB_CCUSTO,1,"CTT_DESC01")
   HttpSession->TQB_LOCALI  := NGSEEK("ST9",HttpPost->cCODBEM,1,"T9_LOCAL")
   HttpSession->TQB_NOMLOC  := NGSEEK("TPS",HttpSession->TQB_LOCALI,1,"TPS_NOME")
   HttpSession->TQB_CENTRA  := NGSEEK("ST9",HttpPost->cCODBEM,1,"T9_CENTRAB")
   HttpSession->TQB_NOMCTR  := NGSEEK("SHB",HttpSession->TQB_CENTRA,1,"HB_NOME")
   HttpSession->cTIPOSS := "B"
   HttpSession->nSaida := 4
Endif

IF (lBEMLOC = .F.)
   //TAF_FILIAL+TAF_MODMNT+TAF_INDCON+TAF_CODNIV
   nORDTAF := 7
   cCODBEM := HttpPost->cCODBEM

   cTIPOS := "L"

	HttpSession->cTIPOSS  := cTIPOS

   Dbselectarea("TAF")
   Dbsetorder(nORDTAF)
   If Dbseek(xFILIAL("TAF")+"X"+"2"+Substr(HttpPost->cCODBEM, 1, 3))
      If cTIPOS = "L"
         HttpSession->TQB_NOMBEM := TAF->TAF_NOMNIV
         HttpSession->TQB_CCUSTO := TAF->TAF_CCUSTO
         HttpSession->TQB_CENTRA := TAF->TAF_CENTRA 
         HttpSession->TQB_NOMCUS := NGSEEK("CTT",HttpSession->TQB_CCUSTO,1,"CTT_DESC01")
         HttpSession->TQB_NOMCTR := NGSEEK("SHB",HttpSession->TQB_CENTRA,1,"HB_NOME")
         HttpSession->nSaida := 4
         HttpSession->cTIPOSS := "L"
      Else
         HttpSession->TQB_CODBEM := ""
      Endif
   Else
      HttpSession->TQB_CODBEM := ""
   EndIf
Endif

If Empty(HttpPost->cCODBEM)
   HttpSession->TQB_NOMBEM  := ""
   HttpSession->TQB_CCUSTO  := ""
   HttpSession->TQB_NOMCUS  := ""
   HttpSession->TQB_LOCALI  := ""
   HttpSession->TQB_NOMLOC  := ""
   HttpSession->TQB_CENTRA  := ""
   HttpSession->TQB_NOMCTR  := ""
	HttpSession->cTIPOSS  := ""
EndIf

Use

WEB EXTENDED END

Return h_MNTI0052()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05FLTQ3   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³21/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Tipo de Servico                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05FLTQ3(cPESQUISA)
Local cHtml := ""

HttpSession->cPES  := cPESQUISA

WEB EXTENDED INIT cHtml START "Env"

cHtml += ExecInPage("MNTI0054")

WEB EXTENDED END

Return cHtml


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05CTQ3I   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³21/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Tipo de Servico                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05CTQ3I()

Return W_I05FLTQ3("")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05CTQ3P   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³21/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Tipo de Servico                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05CTQ3P()

Return W_I05FLTQ3(HttpPost->cPESQUISA)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05FLST9   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³22/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Bem                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05FLST9(cPESQUISA)
Local cHtml := ""

WEB EXTENDED INIT cHtml START "Env"

HttpSession->cPES  := cPESQUISA
cHtml += ExecInPage("MNTI0055")

WEB EXTENDED END

Return cHtml


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05CST9I   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³22/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Bem                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05CST9I()

Return W_I05FLST9("")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05CST9P   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³22/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Bem                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05CST9P()

Return W_I05FLST9(HttpPost->cPESQUISA)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05FLTAF   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³03/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Estrutura Organizacional                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05FLTAF(cPESQUISA)
Local cHtml := ""

WEB EXTENDED INIT cHtml START "Env"

HttpSession->cPES  := cPESQUISA
cHtml += ExecInPage("MNTI0056")

WEB EXTENDED END

Return cHtml

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05CTAFI   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³03/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Estrutura Organizacional                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05CTAFI()

Return W_I05FLTAF("")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05CTAFP   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³03/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta Estrutura Organizacional                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function I05CTAFP()

Return W_I05FLTAF(HttpPost->cPESQUISA)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05ESTR     ³ Autor ³ Ricardo Dal Ponte     ³ Data ³03/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criar TRB com a estrutura organizacional                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function I05ESTR()
Local nxFor
Local cHTML := ""
Local nModule := 4
Local sg  // Variavel incrementadora

Private aEstrutu := {}, lEstrutu := .F.
Private nLEITURA := 0
Private cProc := Space( Len( TAF->TAF_CODNIV ) ) // Codigo do Nivel da Estrutura
Private lPai     
Private cResp    := Space( Len( TAF->TAF_MAT ) ) // Responsavel
Private cNome    := ""//Space( Len( QAA->QAA_NOME ) ) // Nome do Responsavel
Private cLocal   := Space( Len( TAF->TAF_CODNIV ) ) //Codigo do Nivel da Estrurura para o Filho
Private cCodEst  := Space(03) // Codigo da Estrutura toda
Private cFolderA := "FOLDER10" // Folder Verde Fechado
Private cFolderB := "FOLDER11" // Folder Verde Aberto
Private cDesc    := Space( Len( TAF->TAF_NOMNIV ) ) //Descricao do pai da estrutura
		        	
aCampos := {}   	

aAdd(aCampos,{"CODEST"   ,"C",03,0})
aAdd(aCampos,{"CODPRO"   ,"C",03,0})
aAdd(aCampos,{"DESCRI"   ,"C",40,0})
aAdd(aCampos,{"NIVSUP"   ,"C",03,0})
aAdd(aCampos,{"RESPONS"  ,"C",06,0})
aAdd(aCampos,{"TIPO"     ,"C",01,0})
aAdd(aCampos,{"CODTIPO"  ,"C",16,0}) 
aAdd(aCampos,{"CC"       ,"C",09,0})
aAdd(aCampos,{"CENTRAB"  ,"C",06,0})
aAdd(aCampos,{"DOCFIL"   ,"C",02,0})
aAdd(aCampos,{"MODSGA"   ,"C",01,0})
aAdd(aCampos,{"MODMNT"   ,"C",01,0})
aAdd(aCampos,{"MODMDT"   ,"C",01,0})
aAdd(aCampos,{"ORDEM"    ,"C",03,0})
aAdd(aCampos,{"DELETADO" ,"C",01,0})
aAdd(aCampos,{"LEITURA"  ,"N",08,0})

cTrb1 := CriaTrab(aCampos)
cIdx1 := Substr(cTrb1,1,7)+"1"
cIdx2 := Substr(cTrb1,1,7)+"2"
cIdx3 := Substr(cTrb1,1,7)+"3"

Use (cTrb1) New Exclusive Alias TRBTAF

Index On CODEST+NIVSUP To (cIdx1)
Index On CODEST+CODPRO To (cIdx2)
Index On LEITURA To (cIdx3)
Set Index To (cIdx1),(cIdx2),(cIdx3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as colunas ( Niveis ) da estrutura                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TAF")
DbSetOrder(1)
If DbSeek(xFilial("TAF")+'001'+'000')
   cCodEst := TAF->TAF_CODEST
   cProc   := TAF->TAF_CODNIV
   cDesc   := TAF->TAF_NOMNIV
   cResp   := TAF->TAF_MAT
   QAA->(dbSeek(xFilial('QAA')+cResp))
   cNome   := QAA->QAA_NOME
   lPai    := .f.
EndIf   

aHeader := {}
aColTam := {}

For sg := 1 To 50
  aAdd(aColTam,16)
Next

For sg := 1 To 3
  aAdd(aHeader,"")
Next              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o codigo autonumerado da estrutura                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cProc := '001'

I05STRP(.F.,cProc,nModule,cCodEst)

//I05DEFSTR()
Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05STRF   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³03/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura apartir do arquivo TAF                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function I05STRP(lEnd,cPai,nMod,cCodEst)   
Local cDescri     
Private cCargo := 'LOC'

cFolderA := "FOLDER10" // Folder Verde Fechado
cFolderB := "FOLDER11" // Folder Verde Aberto

If Empty( cDesc )
   Return 
EndIf
   
If nMod == 3              
	DbSelectArea('TRBTAF')
	DbSetOrder(2)
	If DbSeek(cCodEst+TAF->TAF_CODNIV)
	   RecLock('TRBTAF',.f.)
	Else
	   RecLock('TRBTAF',.t.)
	EndIf   
	TRBTAF->CODEST  := cCodEst
	TRBTAF->CODPRO  := TAF->TAF_CODNIV
	TRBTAF->DESCRI  := cDesc
	TRBTAF->NIVSUP  := TAF->TAF_NIVSUP
	TRBTAF->RESPONS := TAF->TAF_MAT
	TRBTAF->TIPO    := TAF->TAF_INDCON
	TRBTAF->MODSGA  := TAF->TAF_MODSGA          
	TRBTAF->CC      := TAF->TAF_CCUSTO        	
	TRBTAF->CENTRAB := TAF->TAF_CENTRA        		
	TRBTAF->MODMNT  := TAF->TAF_MODMNT
	TRBTAF->MODMDT  := TAF->TAF_MODMDT
	TRBTAF->ORDEM   := TAF->TAF_ORDEM

   nLEITURA += 1
	TRBTAF->LEITURA := nLEITURA
Else
	DbSelectArea('TAF')
   DbSetOrder(nMod)
   If DbSeek(xFilial('TAF')+'X'+'000')
      DbSelectArea('TRBTAF')
      DbSetOrder(2)
      
      RecLock('TRBTAF',.t.)

      If DbSeek(cCodEst+TAF->TAF_CODNIV)
	 	   RecLock('TRBTAF',.f.)
	   Else                    
		   RecLock('TRBTAF',.t.)
	   EndIf	  

  	   TRBTAF->CODEST  := cCodEst
	   TRBTAF->CODPRO  := TAF->TAF_CODNIV
	   TRBTAF->DESCRI  := cDesc
	   TRBTAF->NIVSUP  := TAF->TAF_NIVSUP
	   TRBTAF->RESPONS := TAF->TAF_MAT
	   TRBTAF->TIPO    := TAF->TAF_INDCON
	   TRBTAF->MODSGA  := TAF->TAF_MODSGA
   	TRBTAF->CC      := TAF->TAF_CCUSTO
   	TRBTAF->CENTRAB := TAF->TAF_CENTRA
	   TRBTAF->MODMNT  := TAF->TAF_MODMNT
	   TRBTAF->MODMDT  := TAF->TAF_MODMDT
	   TRBTAF->ORDEM   := TAF->TAF_ORDEM

      nLEITURA += 1
   	TRBTAF->LEITURA := nLEITURA
	
	   cPai := TAF->TAF_CODNIV
	   If nMod == 4
	      cPaiMnt := TAF->TAF_CODNIV
	   Else
		   cPaiMdt := TAF->TAF_CODNIV
	   EndIf
	Else
	   If nMod == 4
	      cModMnt := 'X'
	      cModMdt := ''
	      cPaiMnt := cProc
	   Else
		   cModMnt := ''
	      cModMdt := 'X'
	      cPaiMdt := cProc
	   EndIf
	   DbSelectArea('TRBTAF')
      If DbSeek(cCodEst+cProc)
		   RecLock('TRBTAF',.f.)
	   Else
		   RecLock('TRBTAF',.t.)
	   EndIf
	   TRBTAF->CODEST  := cCodEst
	   TRBTAF->CODPRO  := cProc
	   TRBTAF->DESCRI  := cDesc
	   TRBTAF->NIVSUP  := '000'
	   TRBTAF->RESPONS := cResp
	   TRBTAF->TIPO    := '2'
	   TRBTAF->MODMNT  := cMODMNT
	   TRBTAF->MODMDT  := cMODMDT	

      nLEITURA += 1
   	TRBTAF->LEITURA := nLEITURA
	EndIf
EndIf	

DbSelectArea('TAF')
DbSetOrder(1)
DbSeek(xFilial('TAF')+cCodEst+cPai)
ProcRegua(RecCount())
While !TAF->(Eof()) .And. TAF->TAF_FILIAL == xFilial('TAF') .And.;
      TAF->TAF_NIVSUP == cPai
      
	   IncProc() // Incrementa regua de processamento

		If lEnd
	   	@ Prow()+1,001 PSay STR0005 //"CANCELADO PELO OPERADOR"
   	   Exit
		EndIf

	   If nMod == 3 .and. Empty( TAF->TAF_MODSGA	 )
	  	   TAF->(DbSkip())
	  	   Loop
	   EndIf	 
  	   If nMod == 4 .and. Empty( TAF->TAF_MODMNT	 )
	  	   TAF->(DbSkip())
	  	   Loop
	   EndIf	 
	   If nMod == 5 .and. Empty( TAF->TAF_MODMDT	 )
	  	   TAF->(DbSkip())
	  	   Loop
	   EndIf	 

      nRec    := Recno()
      cComp   := TAF->TAF_CODNIV
      cDescri := TAF->TAF_NOMNIV                    
      cNivSup := TAF->TAF_NIVSUP                           
      cMat    := TAF->TAF_MAT
      cIndCon := TAF->TAF_INDCON
      cCodCon := TAF->TAF_CODCON
      cModSga := TAF->TAF_MODSGA
      cModMnt := TAF->TAF_MODMNT
      cModMdt := TAF->TAF_MODMDT
      cCC     := TAF->TAF_CCUSTO
      cCT     := TAF->TAF_CENTRA
      cFilDoc := TAF->TAF_DOCFIL
      cOrdem  := TAF->TAF_ORDEM
      
      If cIndCon == '1'
      	cCargo   := 'BEM'
      	cFolderA := 'Folder5'
      	cFolderB := 'Folder6'
      ElseIf cIndCon == '2'
	      cCargo := 'LOC'
       	cFolderA := 'Folder10'
      	cFolderB := 'Folder11'       	 
      ElseIf cIndCon == '3'
	      cCargo := 'FUN'      
      	cFolderA := 'Folder14'
       	cFolderB := 'Folder15'	     
      Else              
	      cCargo := 'TAR'      
         cFolderA := 'Folder12'	     
      	cFolderB := 'Folder13'      	 
      EndIf
      
      DbSelectArea("TAF")
      If DbSeek(xFilial('TAF')+cCodEst+cComp)
			I05STRF(@lEnd,cComp,cDescri,cNivSup,cModSga,cModMnt,cModMdt,cMat,cCodCon,cIndCon,nMod,cCargo,cFolderA,cFolderB)
      Else                                                         

   	   DbSelectArea('TRBTAF')
   	   DbSetOrder(2)
   	   If DbSeek(cCodEst+cComp)
			   RecLock('TRBTAF',.f.)
		   Else
			   RecLock('TRBTAF',.t.)
		   EndIf
		 	TRBTAF->CODEST  := cCodEst
	  	 	TRBTAF->CODPRO  := cComp
		 	TRBTAF->DESCRI  := cDescri
		 	TRBTAF->NIVSUP  := cNivSup
		 	TRBTAF->RESPONS := cMat
		 	TRBTAF->TIPO    := cIndCon
   	 	TRBTAF->CC      := cCC
   	 	TRBTAF->CENTRAB := cCT
		 	TRBTAF->DOCFIL  := cFilDoc
		 	TRBTAF->MODSGA  := cModSga
		 	TRBTAF->MODMNT  := cModMnt
		 	TRBTAF->MODMDT  := cModMdt
		 	TRBTAF->ORDEM   := cOrdem

         nLEITURA += 1
      	TRBTAF->LEITURA := nLEITURA
      Endif
      
      DbSelectArea('TAF')
      DbGoto(nRec)     
      DbSkip()
End
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05STRF   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³03/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura dos filhos apartir do arquivo TAF         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function I05STRF(lEnd,cPai,cDesc,cNivSup,cModSga,cModMnt,cModMdt,cMat,cCodTipo,cTipo,nMod,cCargo,cFolderA,cFolderB)

Local nRec                           

aAlias := GetArea()

DbSelectArea('TRBTAF')
DbSetOrder(2)
If DbSeek(cCodEst+cPai)
   RecLock('TRBTAF',.f.)
Else                    
   RecLock('TRBTAF',.t.)
EndIf	  

TRBTAF->CODEST  := cCodEst
TRBTAF->CODPRO  := cPai
TRBTAF->DESCRI  := cDesc
TRBTAF->NIVSUP  := cNivSup
TRBTAF->RESPONS := cMat
TRBTAF->TIPO    := cTipo
TRBTAF->CODTIPO := cCodTipo       
TRBTAF->DOCFIL  := cFilDoc
TRBTAF->CC      := cCC    
TRBTAF->CENTRAB := cCT    
TRBTAF->MODSGA  := cModSga
TRBTAF->MODMNT  := cModMnt
TRBTAF->MODMDT  := cModMdt
TRBTAF->ORDEM   := cOrdem

nLEITURA += 1
TRBTAF->LEITURA := nLEITURA

RestArea(aAlias)	 

While !TAF->(Eof()) .And. TAF->TAF_FILIAL == xFilial('TAF') .And.;
      TAF->TAF_NIVSUP == cPai

	  IncProc() // Incrementa regua de processamento
	  
	  If lEnd
	  		@ Prow()+1,001 PSay STR0005 //"CANCELADO PELO OPERADOR"
			Exit
	  EndIf
	  
	  If nMod == 3 .and. Empty( TAF->TAF_MODSGA	 )
	  	 TAF->(DbSkip())
	  	 Loop
	  EndIf	 
  	  If nMod == 4 .and. Empty( TAF->TAF_MODMNT	 )
	  	 TAF->(DbSkip())
	  	 Loop
	  EndIf	 
	  If nMod == 5 .and. Empty( TAF->TAF_MODMDT	 )
	  	 TAF->(DbSkip())
	  	 Loop
	  EndIf	 

      nRec    := Recno()
      cComp   := TAF->TAF_CODNIV
      cDescri := TAF->TAF_NOMNIV                    
      cNivSup := TAF->TAF_NIVSUP                           
      cMat    := TAF->TAF_MAT
      cIndCon := TAF->TAF_INDCON
      cCodCon := TAF->TAF_CODCON
      cCC     := TAF->TAF_CCUSTO
      cCT     := TAF->TAF_CENTRA
      cFilDoc := TAF->TAF_DOCFIL
      cModSga := TAF->TAF_MODSGA
      cModMnt := TAF->TAF_MODMNT
      cModMdt := TAF->TAF_MODMDT
      cOrdem  := TAF->TAF_ORDEM
      
      If cIndCon == '1'
      	 cCargo   := 'BEM'
      	 cFolderA := 'Folder5'
      	 cFolderB := 'Folder6'
      ElseIf cIndCon == '2'
	     cCargo := 'LOC'
       	 cFolderA := 'Folder10'
      	 cFolderB := 'Folder11'       	 
      ElseIf cIndCon == '3'
	     cCargo := 'FUN'      
      	 cFolderA := 'Folder14'
       	 cFolderB := 'Folder15'	     
      Else              
	     cCargo := 'TAR'      
      	 cFolderA := 'Folder12'	     
      	 cFolderB := 'Folder13'      	 
      EndIf
            
      DbSelectArea("TAF")
      DbSetOrder(1)
      If DbSeek(xFilial('TAF')+cCodEst+cComp)
         I05STRF(@lEnd,cComp,cDescri,cNivSup,cModSga,cModMnt,cModMdt,cMat,cCodCon,cIndCon,,cCargo,cFolderA,cFolderB)   
      Else                                                        
   	     DbSelectArea('TRBTAF')
   	     DbSetOrder(2)
   	     If DbSeek(cCodEst+cComp)
			RecLock('TRBTAF',.f.)
		 Else                    
			RecLock('TRBTAF',.t.)
		 EndIf 	
		 
		 TRBTAF->CODEST  := cCodEst
		 TRBTAF->CODPRO  := cComp
	  	 TRBTAF->DESCRI  := cDescri
		 TRBTAF->NIVSUP  := cNivSup
	 	 TRBTAF->RESPONS := cMat
		 TRBTAF->TIPO    := cIndCon
		 TRBTAF->CODTIPO := cCodCon
		 TRBTAF->CC      := cCC    		 
		 TRBTAF->CENTRAB := cCT 
		 TRBTAF->DOCFIL  := cFilDoc
		 TRBTAF->MODSGA  := cModSga
		 TRBTAF->MODMNT  := cModMnt
		 TRBTAF->MODMDT  := cModMdt
		 TRBTAF->ORDEM   := cOrdem

       nLEITURA += 1
       TRBTAF->LEITURA := nLEITURA
      Endif                    
      DbSelectArea('TAF')       

      DbGoto(nRec)     
      DbSkip()
End
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³I05DEFSTR ³ Autor ³ Ricardo Dal Ponte     ³ Data ³22/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a pagina asp da estrutura organizacional              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function I05DEFSTR()

Return aASPESTRU



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Env       ³ Autor ³ Ricardo Dal Ponte     ³ Data ³22/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre o enviremont definido na tela de login pelo usuario    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Env()
RpcSetType(3)
RPCSetEnv(HttpSession->cCODMEMP,HttpSession->cCODMFIL,"","","MNT","",)
Return  ""