#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSM.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Main TSF  ³ Autor ³Liber De Esteban       ³ Data ³02.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa principal do Totvs SPED Fiscal                     ³±±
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
Main Function TSF() 

Local	oSpedM, oApp, oPanel
Local	cCNPJCPFLog	:=	""
Local	cCNPJEnt	:=	""
Local	cUFEnt		:=	""
Local 	cDirRec		:=	""
Local	aCNPJs		:=	{}
Local	nX			:=	0
Local   cRazaoS     := ""

PRIVATE cIdEnt		:=	""
//Variaveis do appserver.ini para indicar endereco do TSS
PRIVATE cURLTss		:=	GetSrvProfString("URLWS","")
PRIVATE cUrlFtp		:=	GetSrvProfString("URLFTP","")
PRIVATE cFtpPort	:=  GetSrvProfString("PORTFTP","21")
//Variaveis do appserver.ini para indicar endereco do Protheus para importação
PRIVATE cPtURL		:=	GetSrvProfString("PTURLWS","")
PRIVATE cPtUrlFtp	:=	GetSrvProfString("PTURLFTP","")
PRIVATE cPtFtpPort	:=  GetSrvProfString("PTPORTFTP","21")
Private  dDataini  := Stod(Space(8)), dDatafim  := Stod(Space(8))
//Variavel do appserver.ini para indicar se sera usado somente a funcao de importacao protheus, 
//dispensando a necessidade de usar o conceito de ID_ENT do TSS, e o registro da empresa como entidade
PRIVATE lOnlyPt		:=	(GetSrvProfString("onlypt","0")=="1")
SET DATE BRITISH
SET(4,"DD/MM/YYYY")	

//Cria pasta no server para downloads do FTP
If !ExistDir("\RECEIVE\")
	Makedir("\RECEIVE\")
EndIf

//Cria pasta no server arquivos de trabalho temporarios
If !ExistDir("\TEMP\")
	Makedir("\TEMP\")
EndIf

//Cria pasta no terminal para copiar arquivos temporarios S2T
If !ExistDir("C:\TSFTEMP\")
	Makedir("C:\TSFTEMP\")
EndIf
//A pasta sera apagada ao encerrar a aplicacao - DirRemove("C:\TEMPTSF\")

oSpedF	:=	FWSmallApplication():New("Totvs Sped Fiscal", "logo_sped.png", 69,37 )

If oSpedF:Login()
	
	//oSpedF:oUserLogin:bEnd := {|| CLDIRTEMP() }
	
	If lOnlyPt
		cMsg	:=	"Modo de transmissao de dados - Protheus"
		oSpedF:AddFolder("Totvs Sped Fiscal",cMsg,{|oPanel,oApp| TSF_PTO(oPanel,oApp)})
	Else
		aAux	:=	oSpedF:GetCNPJs()
		For nX := 1 To Len(aAux)
			aAdd(aCNPJs,{aAux[nX]})
		Next nX
		cMsg	:=	"Selecionar a entidade(contribuinte) responsável pelas informações tratadas nas escriturações fiscais."
		oSpedF:AddFolder("Totvs Sped Fiscal",cMsg,{|oPanel,oApp| TSF_EMP(oPanel,oApp,aCNPJs,@cIdEnt,@cCNPJEnt,@cUFEnt)})
	EndIf
	
	cMsg	:=	"Assitente de configurações"
	oSpedF:AddFolder("Parâmetros",cMsg,,{|oPanel,oApp| TSF_CFG(oPanel,oApp)})

	cMsg	:=	"Transmissão, acompanhamento e recebimento de arquivos de dispositivo legal"
	oSpedF:AddFolder("Dispositivo",cMsg,,{|oPanel,oApp| TSF_MON(oPanel,oApp,cIdEnt,cCNPJEnt,cRazaoS)})
	//oSpedF:AddFolder("Monitor",cMsg,{|oPanel,oApp| TSF_MON(oPanel,oApp,cURL,cUrlFtp,cFtpPort,cIdEnt)},{|| VerSrvTotvs(cURL,.T.,cIdEnt) })
	//oSpedF:AddFolder("Monitor",cMsg,{|oPanel,oApp| TSF_MON(oPanel,oApp,cURL,cUrlFtp,cFtpPort,cIdEnt)},{|| IIF(!VerSrvTotvs(cURL,.T.,cIdEnt),oApp:SetPanel(3),) })

	oSpedF:Activate()
Else
	oSpedF:DeActivate()
EndIf

Return

Function CLDIRTEMP()
	//Eh necessario apagar todos os arquivos antes de remover o Dir
	If !ExistDir("C:\TSFTEMP\")
		DirRemove("C:\TSFTEMP\")
	EndIf
Return NIL
