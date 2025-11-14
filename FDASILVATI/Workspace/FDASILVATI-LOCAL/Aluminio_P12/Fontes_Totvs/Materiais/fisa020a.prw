#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |CfgCertPfx³ Autor ³ Roberto Souza         ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Função que converte e grava certificados formato .pfx.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CfgCertPfx(cID_ENT,cCertificate,cPASSWORD,cMsg,cUso) 

	Local aInfo     := {}
	Local cArqPFX   := ""
	Local cArqCert  := ""
	Local cLocalFile:= ""
	Local cExtFile  := ""
	Local cRegistro := ""
	Local nHandle   := 0
	Local nAt1      := 0
	Local nAt2      := 0	
	Local cDir      := IIf(IsSrvUnix(),"/certs/", "\certs\")
	Local cXml      := ""
	Local cCert     := ""
	Local cCertAll  := ""	
	Local cRootPath := StrTran(GetSrvProfString("RootPath","")+IIf(!IsSrvUnix(),"\","/"),IIf(!IsSrvUnix(),"\\","//"),IIf(!IsSrvUnix(),"\","/"))
	Local cErro     := ""
	Local dDataIni  := Date()
	Local dDataFim  := Date()
	Local lBreak    := .F.
	Local lRetorno  := .T.	
	Local bErro     := ErrorBlock({|e| lBreak := .T. })	
	Local cNewFunc  := ""
    Default cUso    := "P"
	cCertificate:= FsLoadTXT(cCertificate)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o ambiente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRootPath  := StrTran(cRootPath,IIf(!IsSrvUnix(),"\\","//"),IIf(!IsSrvUnix(),"\","/"))

	cMSG := ""
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If Empty(cID_ENT)
		Aviso("NFD","002 - Codigo de entidade em branco",{"Ok"})
		lRetorno := .F.
	EndIf
	If Empty(cCertificate) .Or. Empty(cPassword)
		Aviso("NFD","003 - Certificado, Privatekey ou Senha em branco não permitido",{"Ok"})
		lRetorno := .F.
	EndIf
	If PadR(GetBuild(),12) <  "7.00.080307A" .And. IsSrvUnix()
		Aviso("NFD","004 - PFX não aceito em servidor Linux para esta versão de binário",{"Ok"})
		lRetorno := .F.	
	EndIf
	If lRetorno
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Extração dos certificados                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MakeDir(cDir)
		If PadR(GetBuild(),12) <  "7.00.080307A"
			Begin Sequence
				cArqPFX := cDir+cUso+cID_ENT+"_pfx.pfx"
				nHandle := FCreate(cArqPFX)
				If !nHandle > 0
					Break					
				EndIf
				If !(fWrite(nHandle,cCertificate) == Len(cCertificate) .And. FClose(nHandle))
					Break
				EndIf
				cMSG +="Certificado (PFX)- Ok"+CRLF
				cNewFunc := "PFXCa2PEM"
				If !Empty(&cNewFunc.(cArqPFX,cPassWord))
					Break
				EndIf
				cArqCert := cDir+cUso+cID_ENT+"_ca.pem"
				FErase(cArqCert)
				FRename(cArqPFX+"_ca.pem",cArqCert)
				cCert    := MemoRead(cArqCert)
				If Len(cCert)>0
				    cMSG +="Autoridades certificadoras convertidas para formato apache - Ok"+CRLF
				Else
					cMSG +="Autoridades certificadoras ausentes ou senha inválida"+CRLF
				EndIf				
				cNewFunc := "PFXCert2PEM"
				If !Empty(&cNewFunc.(cArqPFX,cPassWord))
					Break
				EndIf
				cArqCert := cDir+cUso+cID_ENT+"_cert.pem"
				FErase(cArqCert)
				FRename(cArqPFX+"_cert.pem",cArqCert)
				cCert := MemoRead(cArqCert)			    
				If "CERTIFICATE"$cCert
				    cMSG +="Certificado convertido para formato apache - Ok"+CRLF
				Else
					cMSG +="Certificado não convertido"+CRLF
					Break
				EndIf
				cNewFunc := "PFXKey2PEM"
				If !Empty(&cNewFunc.(cArqPFX,cPassWord))
					Break
				EndIf
				cArqCert := cDir+cUso+cID_ENT+"_key.pem"
				FErase(cArqCert)
				FRename(cArqPFX+"_key.pem",cArqCert)
				cCert    := MemoRead(cArqCert)
				If "PRIVATE KEY"$cCert
				    cMSG +="PrivateKey convertida para formato apache - Ok"+CRLF
				Else
					cMSG +="PrivateKey - não reconhecido"+CRLF
					Break
				EndIf
                cCert := MemoRead(cDir+cUso+cID_ENT+"_cert.pem")
                nAt1 := At(Upper("friendlyName:"),Upper(cCert))
                If nAt1 <> 0
	                nAt2 := At(Chr(10),SubStr(cCert,nAt1))
					cMSG += "Certificado registrado para a empresa: "+SubStr(cCert,nAt1+14,nAt2-15)
				EndIf
			Recover
				FErase(cDir+cUso+cID_ENT+"_cert.pem")
				FErase(cDir+cUso+cID_ENT+"_key.pem")
				If Empty(cArqPfx)
					cMSG := "Falha de gravação. Verifique os direitos de acesso ao diretório do Totvs Services"
				Else
					cMSG +="Password - Invalida"+CRLF
					cMSG += CRLF
					cMSG += "Certificado não registrado!!!"
				EndIf
				lRetorno := .F.
				SetSoapFault("TOTVS SPED Services",cMSG)
			End Sequence
		Else
			Begin Sequence
				FErase(cDir+cUso+cID_ENT+"_pfx.pfx")
				FErase(cDir+cUso+cID_ENT+"_all.pem")
				FErase(cDir+cUso+cID_ENT+"_ca.pem")
				FErase(cDir+cUso+cID_ENT+"_cert.pem")
				FErase(cDir+cUso+cID_ENT+"_key.pem")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava o Certificado pfx recebido                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				cArqPFX := cDir+cUso+cID_ENT+"_pfx.pfx"
				nHandle := FCreate(cArqPFX)
				If !nHandle > 0
					Break
				EndIf
				If !(fWrite(nHandle,cCertificate) == Len(cCertificate) .And. FClose(nHandle))
					Break
				EndIf
				cMSG +="Certificado (PFX)- Ok"+CRLF
  ³				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Analisa ha presença das autoridades certificadoras                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cArqCert   := cDir+cUso+cID_ENT+"_ca.pem"
				cNewFunc := "PFXCa2PEM"
				&cNewFunc.(cArqPFX,cArqCert,@cErro,cPassWord)
				If !Empty(cErro)
					cMSG += cErro
					Break
				EndIf
				cCert := MemoRead(cArqCert)
				cCertAll := cCert
				If Len(cCert)>0
				    cMSG +="Autoridades certificadoras convertidas para formato apache - Ok"+CRLF
				Else
					cMSG +="Autoridades certificadoras ausentes ou senha inválida"+CRLF
					Break
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Extrai o certificado digital                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cArqCert   := cDir+cUso+cID_ENT+"_cert.pem"
				cNewFunc := "PFXCert2PEM"
				&cNewFunc.(cArqPFX,cArqCert,@cErro,cPassWord)					
				If !Empty(cErro)
					cMSG += cErro
					Break
				EndIf
				cCert    := MemoRead(cArqCert)
				cCertAll := cCert + cCertAll
				If "CERTIFICATE"$cCert
				    cMSG +="Certificado convertido para formato apache - Ok"+CRLF
				Else
					cMSG +="Certificado não convertido"+CRLF
					Break
				EndIf
				MemoWrite(cDir+cUso+cID_ENT+"_all.pem",cCertAll)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Extrai a Private Key                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cArqCert   := cDir+cUso+cID_ENT+"_key.pem"
				cNewFunc := "PFXKey2PEM"
				&cNewFunc.(cArqPFX,cArqCert,@cErro,cPassWord)
				If !Empty(cErro)
					Break
				EndIf
				cCert    := MemoRead(cArqCert)
				If "PRIVATE KEY"$cCert
				    cMSG +="PrivateKey convertida para formato apache - Ok"+CRLF
				Else
					cMSG +="PrivateKey - não reconhecido"+CRLF
					Break
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Analisa as informacoes do certificado digital                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNewFunc  := "PfxInfo"
				aInfo := &cNewFunc.(cArqPFX,cPassWord)
				If Len(aInfo) > 0 .And. Len(aInfo[1])>=5
					dDataIni := Ctod(SubStr(aInfo[1][4],5,2)+"/"+SubStr(aInfo[1][4],3,2)+"/20"+SubStr(aInfo[1][4],1,2))
					dDataFim := Ctod(SubStr(aInfo[1][5],5,2)+"/"+SubStr(aInfo[1][5],3,2)+"/20"+SubStr(aInfo[1][5],1,2))
					cRegistro:= aInfo[1][2]
					If At("/CN=",cRegistro) >= 0
						cRegistro:= SubStr(cRegistro,At("/CN=",cRegistro)+4)
					EndIf
					cMSG +="Registrado para: "+cRegistro+CRLF
					cMSG +="Validade de "+Dtoc(dDataIni)+" ate "+Dtoc(dDataFim)+CRLF
					If dDataFim < Date()
						cMSG +="Certificado vencido"+CRLF
						Break
					EndIf
				EndIf
				If !lBreak								
					cPassWord := Encode64(cPassWord)				
					If !PutMV("MV_PSW_A1",cPassWord)
						RecLock("SX6",.T.)
						SX6->X6_FIL     := xFilial( "SX6" )
						SX6->X6_VAR     := "MV_PSW_A1"
						SX6->X6_TIPO    := "C"
						SX6->X6_DESCRIC := "Password Certificado A1 PFX."
						MsUnLock()
						PutMV("MV_PSW_A1",cPassWord)
					EndIf
					
				EndIf
			Recover
				FErase(cDir+cUso+cID_ENT+"_pem.pem")
				FErase(cDir+cUso+cID_ENT+"_all.pem")
				FErase(cDir+cUso+cID_ENT+"_ca.pem")
				FErase(cDir+cUso+cID_ENT+"_cert.pem")
				FErase(cDir+cUso+cID_ENT+"_key.pem")
				If Empty(cArqPfx)
					cMSG := "Falha de gravação. Verifique os direitos de acesso ao diretório do Totvs Services"
				Else
					cMSG += CRLF
					cMSG += "Certificado não registrado!!!"
				EndIf
				lRetorno := .F.

			End Sequence
		EndIf			
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Recupera a integridade da rotina                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	FErase(cDir+cUso+cID_ENT+"_pfx.pfx")
	ErrorBlock(bErro)	
	Return(lRetorno)
	
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FsLoadTxt ³ Autor ³Eduardo Riera          ³ Data ³24.10.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de leitura de arquivo texto para anexar ao layout    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExC1: Arquivo texto                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Nome do arquivo texto com path                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FsLoadTXT(cFileImp)

Local cTexto     := ""
Local cNewFile   := ""
Local cExt       := "" 
Local cStartPath := GetSrvProfString("StartPath","")
Local nHandle    := 0
Local nTamanho   := 0
cStartPath := StrTran(cStartPath,"/","\")
cStartPath +=If(Right(cStartPath,1)=="\","","\")

CpyT2S(cFileImp,cStartPath)
SplitPath(cFileImp,/*cDrive*/,/*cPath*/, @cNewFile,cExt)
cNewFile := cNewFile+cExt

nHandle := FOpen(cNewFile)
nTamanho := Fseek(nHandle,0,FS_END)
FSeek(nHandle,0,FS_SET)
FRead(nHandle,@cTexto,nTamanho)
FClose(nHandle)
FErase(cNewFile)

Return(cTexto)
