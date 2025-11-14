#INCLUDE "fileio.ch"
#INCLUDE "protheus.ch"
#INCLUDE "folder.ch"
#INCLUDE "tbiconn.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRHIMP01     บAutor  ณRafael Luis da Silva	 	   บ Data ณ 22/02/2010 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao responsavel em inicializar variaveis utilizadas pelo  		   บฑฑ
ฑฑบ          |sistema e chamar a tela de importacao/exportacao.            		   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.    		   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                             		   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                             		   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออัออออออัอออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ27/12/2013ณ Daniel .A.Braga  ณ	   ณAdicionando AllTrim no campo de Filial     บฑฑ
ฑฑบ28/08/2014ณ Luํs Trombini    ณ	   ณAjustes para cria็ใo da op็ใo de apagar as บฑฑ
ฑฑบ          ณ                  ณ	   ณtabelas migradas e inclusใo de um help pa- บฑฑ
ฑฑบ          ณ                  ณ	   ณra orienta็ใo da migra็ใo das informa็๕es  บฑฑ
ฑฑบ          ณ                  ณ	   ณdo sistema Logix						   บฑฑ
ฑฑบ12/01/2015ณ                  ณ	   ณ Ajuste na grava็ใo dos campos duplicados  บฑฑ
ฑฑบ11/08/2015ณ Luํs Trombini    ณTTBOQPณ Nova carga dos fontes de integra็ใo  	   บฑฑ
ฑฑบ          ณ                  ณ      ณ Logix Protheus.						   บฑฑ
ฑฑบ24/01/2016ณ M. Silveira      ณTUKDUJณ Ajuste para nao gerar erro caso nao existaบฑฑ
ฑฑบ          ณ                  ณ      ณ no SIGAMAT a empresa informada no arquivo.บฑฑ
ฑฑบ14/03/2016ณ M. Silveira      ณTUQTHGณ Ajuste no retorno LOG de erros da rotina  บฑฑ
ฑฑบ          ณ                  ณ      ณ p/ nao sobrepor os dados devido a quebra. บฑฑ
ฑฑบ12/04/2016ณ P. Pompeu        ณPDR_SER_RH003-234ณAdd. Migrador de Plano de Sa๚de บฑฑ
ฑฑศออออออออออฯออออออออออออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Main Function  RHIMP01()
Private cTargetDir := ""
Private cTargetExp := ""
Private cFile      := ""
Private aEmpres    := {}
Private aVerba     := {}
Private aInconsistencia := {}

//Retorna o SET EPOCH padrao do framework
If(FindFunction( "RetPadEpoch" ))
	RetPadEpoch()
EndIf

//--ABERTURA DO SIGAMAT
OpenSm0()
//DbGoTop()
PREPARE ENVIRONMENT EMPRESA (SM0->M0_CODIGO) FILIAL (SM0->M0_CODFIL)
__cInternet := Nil
SetSkinDefault()

U_RIM01Tela()

RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRIM01RetData   บAutor  ณRafael Luis da Silvaบ Data ณ 22/02/2010 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em retornar a data atual formatada para renomear 	  บฑฑ
ฑฑบ          ณo arquivo importado.			                               	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus     	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ														       	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณData Formatada                                               	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function RIM01RetData()
Local dData
Local cDia := ""
Local cMes := ""
Local cAno := ""

dData := Date()
cDia  := StrZero(Day(dData), 2)
cMes  := StrZero(Month(dData), 2)
cAno  := LTrim(Str(Year(dData)))

Return cDia + "-" + cMes + "-" + cAno + "_"



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRIM01Tela    บAutor  ณRafael F. B.        บ Data ณ 27/08/2009 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a Tela de Importacao/Exportacao                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ               			                                   	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01Tela()
Local i := 0
Local oDepartamento
Local oFuncao
Local oVerba
Local oTurno
Local oSindicato

Local oFuncionario
Local oDependente
Local oAfastamento
Local oFolpag
Local o13Sal
Local oFerias

Local oFolhaFer
Local oRescisao
Local oFolhaRes
Local oHistSal
Local oTransf
Local oCCusto
Local oItemContab
Local oBanco
Local oBeneficia
Local oVA
Local oHistPLA
Local oPLA


Local cSet
Local oFont1 := TFont():New("Arial",,013,,.T.,,,,,.F.,.F.)
Local oSay1
Local oSay10
Local oSay11
Local oSay12
Local oSay13
Local oSay14
Local oSay15
Local oSay16
Local oSay2
Local oSay3
Local oSay4
Local oSay5
Local oSay6
Local oSay7
Local oSay8
Local oSay9

Private lDepartamento:= .F.
Private lFuncao      := .F.
Private lVerba       := .F.
Private lTurno       := .F.
Private lSindicato   := .F.

Private lFuncionario := .F.
Private lDependente  := .F.
Private lAfastamento := .F.
Private lFolpag	     := .F.
Private l13Sal	     := .F.

Private lFolhaFer    := .F.
Private lRescisao    := .F.
Private lHistSal     := .F.
Private lTransf      := .F.
Private lCCusto      := .F.

Private lEvento      := .F.
Private lRelogio     := .F.
Private lCracha      := .F.
Private lBcHoras     := .F.
Private lHorario	 := .F.
Private lItemContab	:= .F.
Private lBanco	:= .F.
Private lBeneficia	:= .F.
Private lVA	:= .F.
Private lHistPLA	:= .F.
Private lPLA	:= .F.

Private lDRDepartamento:= .F.
Private lDRFuncao      := .F.
Private lDRVerba       := .F.
Private lDRTurno       := .F.
Private lDRSindicato   := .F.

Private lDRFuncionario := .F.
Private lDRDependente  := .F.
Private lDRAfastamento := .F.
Private lDRFolpag	     := .F.
Private lDR13Sal	     := .F.

Private lDRFolhaFer    := .F.
Private lDRRescisao    := .F.
Private lDRHistSal     := .F.
Private lDRTransf      := .F.
Private lDRCCusto      := .F.
Private lDRItemContab	:= .F.

Private lDREvento      := .F.
Private lDRRelogio     := .F.
Private lDRCracha      := .F.
Private lDRBcHoras     := .F.
Private lDRHorario	 := .F.

Private oMainWnd


cSet := Set(_SET_DATEFORMAT)
Set(_SET_DATEFORMAT, "dd/mm/yyyy")

aFolder := {'Cad. Bแsico/Hist๓ricos','Ponto Eletr๔nico','Exclusใo de Tabelas','Help Cadastros','Help Exclusใo'}

Define MSDialog oMainWnd Title "Integra็ใo Logix X Protheus - Importa็ใoo dados Folha de Pagamento" From 000,000 To 420, 600 Pixel
//oFolder := TFolder():New(3, 3, aFolder, aFolder, oMainWnd,,,, .T., .F., 340, 150,)  //COLUNA X LINHA

oFolder := TFolder():New(3, 3, aFolder, aFolder, oMainWnd,,,, .T., .F., 294, 170,)  //COLUNA X LINHA

For i := 1 To Len(oFolder:aDialogs)
	oFolder:aDialogs[i]:Ofont := oMainWnd:Ofont
Next


*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
*ณ DEFINICAO DO FOLDER               ณ
*ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

// Itens do folder Cad. Bแsico/Hist๓rico
//GROUP BOX CENTRAL LINHAXCOLUNA
@ 10, 10 To 150, 285 Of oFolder:aDialogs[1] Pixel


@ 20, 20 Checkbox oFuncao 		Var lFuncao 		Prompt "Funcao" 			Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 30, 20 Checkbox oCCusto      	Var lCCusto   		Prompt "Centro de Custo" 	Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 40, 20 Checkbox oDepartamenTo Var lDepartamento 	Prompt "Departamento" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 50, 20 Checkbox oFuncionario 	Var lFuncionario 	Prompt "Funcionแrio" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 60, 20 Checkbox oAfastamento 	Var lAfastamento 	Prompt "Afastamentos" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 70, 20 Checkbox oFolpag      	Var lFolpag      	Prompt "Folha de Pagamento" Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 80, 20 Checkbox oFolhaFer    	Var lFolhaFer 		Prompt "F้rias" 			Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 90, 20 Checkbox oTransf      	Var lTransf   		Prompt "Transfer๊ncias" 	Size 60, 7 Of oFolder:aDialogs[1] Pixel

@ 20, 100 Checkbox oSindicato 	Var lSindicato 		Prompt "Sindicato" 			Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 30, 100 Checkbox oVerba 		Var lVerba 			Prompt "Verba" 				Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 40, 100 Checkbox oTurno 		Var lTurno 			Prompt "Turno" 				Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 50, 100 Checkbox oDependente  Var lDependente  	Prompt "Dependente" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 60, 100 Checkbox oHistSal     Var lHistSal  		Prompt "Hist๓rico Salarial" Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 70, 100 Checkbox oRescisao    Var lRescisao 		Prompt "Rescis๕es" 			Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 80, 100 Checkbox O13Sal       Var l13sal    		Prompt "13ฐ Salแrio" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 90, 100 Checkbox oItemContab	Var lItemContab		Prompt "Item Contแbil" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel

@ 20, 180 Checkbox oBanco		Var lBanco			Prompt "Banco/Ag๊ncia" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 30, 180 Checkbox oBeneficia	Var lBeneficia	Prompt "Beneficiแrios" 		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 40, 180 Checkbox oVA			Var lVA			Prompt "Vale Alimenta็ใo"	Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 50, 180 Checkbox oHistPLA		Var lHistPLA		Prompt "Hist๓rico PLA"		Size 60, 7 Of oFolder:aDialogs[1] Pixel
@ 60, 180 Checkbox oPLA			Var lPLA			Prompt "Plano de Sa๚de"		Size 60, 7 Of oFolder:aDialogs[1] Pixel

// Itens do folder Ponto Eletr๔nico
//@ 10, 10 To 130, 230 Of oFolder:aDialogs[2] Pixel
@ 10, 10 To 150, 285 Of oFolder:aDialogs[2] Pixel

@ 20, 20 Checkbox oEvento		Var lEvento 		Prompt "Evento" 			Size 60, 7 Of oFolder:aDialogs[2] Pixel
@ 30, 20 Checkbox oRelogio 		Var lRelogio 		Prompt "Rel๓gio" 			Size 60, 7 Of oFolder:aDialogs[2] Pixel
@ 40, 20 Checkbox oCracha 		Var lCracha 		Prompt "Crachแ Provis๓rio" 	Size 60, 7 Of oFolder:aDialogs[2] Pixel
@ 50, 20 Checkbox oBcHoras 		Var lBcHoras 		Prompt "Banco de Horas" 	Size 60, 7 Of oFolder:aDialogs[2] Pixel
@ 60, 20 Checkbox oHorario 		Var lHorario 		Prompt "Horแrio Padrใo" 	Size 60, 7 Of oFolder:aDialogs[2] Pixel

// Itens do folder Limpeza arquivo
//GROUP BOX CENTRAL LINHAXCOLUNA
//@ 10, 10 To 130, 230 Of oFolder:aDialogs[3] Pixel
@ 10, 10 To 150, 285 Of oFolder:aDialogs[3] Pixel

@ 20, 20 Checkbox oFuncao 		Var lDRFuncao 			Prompt "Funcao" 			Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 30, 20 Checkbox oCCusto      	Var lDRCCusto   		Prompt "Centro de Custo" 	Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 40, 20 Checkbox oDepartamenTo Var lDRDepartamento 	Prompt "Departamento" 		Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 50, 20 Checkbox oFuncionario 	Var lDRFuncionario	 	Prompt "Funcionแrio" 		Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 60, 20 Checkbox oAfastamento 	Var lDRAfastamento 		Prompt "Afastamentos" 		Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 70, 20 Checkbox oFolpag      	Var lDRFolpag      		Prompt "Folha de Pagamento" Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 80, 20 Checkbox oFolhaFer    	Var lDRFolhaFer 		Prompt "F้rias" 			Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 90, 20 Checkbox oTransf      	Var lDRTransf   		Prompt "Transfer๊ncias" 	Size 60, 7 Of oFolder:aDialogs[3] Pixel

@ 20, 100 Checkbox oSindicato 	Var lDRSindicato 		Prompt "Sindicato" 			Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 30, 100 Checkbox oVerba 		Var lDRVerba 			Prompt "Verba" 				Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 40, 100 Checkbox oTurno 		Var lDRTurno 			Prompt "Turno" 				Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 50, 100 Checkbox oDependente  Var lDRDependente  		Prompt "Dependente" 		Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 60, 100 Checkbox oHistSal     Var lDRHistSal  		Prompt "Hist๓rico Salarial" Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 70, 100 Checkbox oRescisao    Var lDRRescisao 		Prompt "Rescis๕es" 			Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 80, 100 Checkbox O13Sal       Var lDR13sal    		Prompt "13ฐ Salแrio" 		Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 90, 100 Checkbox oItemContab	Var lDRItemContab		Prompt "Item Contแbil" 		Size 60, 7 Of oFolder:aDialogs[3] Pixel

@ 20, 170 Checkbox oEvento		Var lDREvento 			Prompt "Evento" 			Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 30, 170 Checkbox oRelogio 	Var lDRRelogio 			Prompt "Rel๓gio" 			Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 40, 170 Checkbox oCracha 		Var lDRCracha 			Prompt "Crachแ Provis๓rio" 	Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 50, 170 Checkbox oBcHoras 	Var lDRBcHoras			Prompt "Banco de Horas" 	Size 60, 7 Of oFolder:aDialogs[3] Pixel
@ 60, 170 Checkbox oHorario 	Var lDRHorario			Prompt "Horแrio Padrใo" 	Size 60, 7 Of oFolder:aDialogs[3] Pixel

@ 185, 20 Say "Origem:" Size 25, 20 Of oMainWnd Pixel
@ 185, 58 Msget cTargetDir Size 150, 09 Of oMainWnd Pixel
	
// Itens do folder Limpeza arquivo
//GROUP BOX CENTRAL LINHAXCOLUNA
//@ 10, 10 To 130, 230 Of oFolder:aDialogs[4] Pixel
@ 10, 10 To 150, 285 Of oFolder:aDialogs[4] Pixel

// @ 10,20 say oSay1 PROMPT "Para um bom funcionamento do Migrador, verificar se o arquivo valida_empresas_protheus.unl" 		 	OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 15,20  say oSay1  PROMPT "1- Verifique se o arquivo valida_empresas_protheus.unl, contem apenas as empresas a serem tratadas" 	OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 25,20  say oSay2  PROMPT "2- Rode o migrador de acordo com a ordem indicada abaixo, para eliminar as inconsistencias por "	OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 35,20  say oSay3  PROMPT "Falta de informa็๕es, ordem de migra็ใo dos cadastros:" 											OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 45,20  say oSay4  PROMPT "1 - Cadastro de Fun็ใo  / 2 - Sindicato  /  3 - Centro de Custo /  4 - Verba 			" 	 		OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 55,20  say oSay5  PROMPT "5 - Departamento  /  6 - Turno  /  7 - Item Contแbil  /  8 - Funcionarios" 	 						OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 65,20  say oSay6  PROMPT "9 - Dependentes  /  10 - Afastamentos  /  11 - Hist. Salarial  /  12 - Folha Pgto" 					OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 75,20  say oSay7  PROMPT "13 - Rescis๕es  /  14 - F้rias  /  15 - 13ฐ Salario  /  16 - Transfer๊ncias" 		 				OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 85,20  say oSay8  PROMPT "Obs.: Para uma nova importa็ใo dos Cadastros Basicos, caso o sistema encontre uma informa็ใo ja " 	OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 95,20  say oSay9  PROMPT "cadatrada o sistema ira alterar os dados de acordo com novo arquivo." 								OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 105,20 say oSay10 PROMPT "Obs.: Para uma nova importa็ใo dos Movimentos de F้rias,13ฐSal. e Rescisใo o sistema ira apagar" 	OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 115,20 say oSay11 PROMPT "apagar a filial que esta sendo migrada novamente." 													OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 125,20 say oSay12 PROMPT "Obs.: Para migra o movimento de folha, o sistema ira perguntar se apaga o movimento, em caso de"	OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
@ 135,20 say oSay13 PROMPT "de Substitui็ใo confirmar, nใo confirmar em caso de continua็ใo de importa็ใo de varios arquivos" 	OF oFolder:aDialogs[4] COLORS 0, 16777215 PIXEL
	

// Itens do folder Limpeza arquivo
//GROUP BOX CENTRAL LINHAXCOLUNA
//@ 10, 10 To 130, 230 Of oFolder:aDialogs[5] Pixel
@ 10, 10 To 150, 285 Of oFolder:aDialogs[5] Pixel

@ 15,20 say oSay1 PROMPT "Para utiliza็ใo da Exclusใo de Tabelas, verifique se o arquivo valida_empresas_protheus.unl;" 		OF oFolder:aDialogs[5] COLORS 0, 16777215 PIXEL
@ 25,20 say oSay2 PROMPT "contenha apenas a empresa que tera as tabelas a serem excluidas.  "								  	OF oFolder:aDialogs[5] COLORS 0, 16777215 PIXEL                      
@ 45,20 say oSay3 PROMPT "A Nova Op็ใo Exclusใo de Tabelas tem finalidade de Apagar a Tabela selecionada para uma nova " 		OF oFolder:aDialogs[5] COLORS 0, 16777215 PIXEL
@ 55,20 say oSay4 PROMPT "importa็ใo, eliminando toda e qualquer informa็ใo importada anteriormente."						 	OF oFolder:aDialogs[5] COLORS 0, 16777215 PIXEL
@ 75,20 say oSay5 PROMPT "Obs.: Para a exclusใo dos arquivos de Movimentos de F้rias,13ฐSalario e Rescisใo ้ obrigatoria" 		OF oFolder:aDialogs[5] COLORS 0, 16777215 PIXEL
@ 85,20 say oSay6 PROMPT " a limpeza do movimento de Folha de Pagamento.										" 			 	OF oFolder:aDialogs[5] COLORS 0, 16777215 PIXEL
   

Define SButton From 185, 208 Type 14 Enable Of oMainWnd Action (U_RIM01OpenImp())

@ 200, 20 Button "Ok" Size 30, 10 Pixel Of oMainWnd Action (U_RIM01Importar())
@ 200, 55 Button "Cancela" Size 30, 10 Pixel Of oMainWnd Action (oMainWnd:End())



Activate MSDialog oMainWnd Centered


Set(_SET_DATEFORMAT, cSet)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRIM01OpenFile  บAutor  ณRafael Luis da Silvaบ Data ณ 22/02/2010 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel por definir o tipo de arquivo a ser selecionado 	  บฑฑ
ฑฑบ          ณe por abrir uma caixa de selecao para procurar o arquivo.    	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus     	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ               			                                   	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                           	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01OpenImp()
Local cType := ""

cType      := '*.unl'
cTargetDir := cGetFile(cType, "Selecione a pasta contendo os arquivos", , cTargetDir, .T., GETF_NETWORKDRIVE + GETF_LOCALHARD + GETF_LOCALFLOPPY + 128, .F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRIM01Importar  บAutor  ณRafael Luis da Silvaบ Data ณ 27/08/2009 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณFaz as Devidas Validacoes e Importa os Dados dos Arquivos.   	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus     	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ               			                                   	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                        		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01Importar()
Local cDesc  := ""
Local cSTR 	 := ""
Local nI := 0
Local nX := 0
Local aAux := {}
Local bMakeLog		:= { || NIL }

Private aLogTitle := {}
//Inicializa o Array de Inconsistencias a ser apresentada no final do processo
aInconsistencia = {}

if oFolder:noption = 1 .or. oFolder:noption = 2

	If MsgYesNo("Confirma a importa็ใo?")
    	If  !lDepartamento  .AND. !lFuncao      .AND. !lVerba       .AND.;
        	!lTurno         .AND. !lSindicato   .AND. !lFuncionario	.AND.;
        	!lDependente    .AND. !lAfastamento .AND. !lFolpag	    .AND.;
        	!l13Sal	        .AND. !lFolhaFer    .AND. !lRescisao    .AND.;
        	!lHistSal       .AND. !lTransf      .AND. !lCCusto      .AND.;
        	!lEvento        .AND. !lRelogio     .AND. !lCracha      .AND.;
        	!lBcHoras       .AND. !lHorario 	.AND. !lItemContab .AND. !lBanco;
        	.AND. !lBeneficia .And. !lVA .And. !lHistPLA .And. !lPLA
			MsgAlert("Informe a tabela a ser Importada!", "Aviso")
			Return
		EndIf

		If Empty(cTargetDir)
			MsgAlert("Informe a pasta dos arquivo a serem importados!", "Aviso")
			Return
		EndIf

		cFile :=  cTargetDir + "valida_empresas_protheus.unl"

		If U_RIM01ProcImp(cFile, 1)
			If U_RIM01EMP(cFile)
				If lFuncao
					cFile := cTargetDir + "cargo_logix.unl"
					U_RIM01ProcImp(cFile, 2)
				EndIf

				If lCCusto
					cFile := cTargetDir + "ccusto_logix.unl"
					U_RIM01ProcImp(cFile, 3)
				EndIf

				If lDepartamento
					cFile := cTargetDir + "unidade_funcional_logix.unl"
					U_RIM01ProcImp(cFile, 4)
				EndIf

				If lSindicato
					cFile := cTargetDir + "sindicato_logix.unl"
					U_RIM01ProcImp(cFile, 5)
				EndIf

				If lVerba
					cFile := cTargetDir + "evento_logix.unl"
					U_RIM01ProcImp(cFile, 6)
				EndIf

				If lTurno
					cFile := cTargetDir + "escala_logix.unl"
					U_RIM01ProcImp(cFile, 7)
				EndIf

				If lFuncionario
					cFile := cTargetDir + "funcionario_logix.unl"
					U_RIM01ProcImp(cFile, 8)
				EndIf

				If lDependente
					cFile := cTargetDir + "dependente_logix.unl"
					U_RIM01ProcImp(cFile, 9)
				EndIf

				If lAfastamento
					cFile := cTargetDir + "afastamento_logix.unl"
					U_RIM01ProcImp(cFile, 10)
				EndIf

				If lHistSal
					cFile := cTargetDir + "historico_salarial_logix.unl"
					U_RIM01ProcImp(cFile, 11)
				EndIf

				If lFolpag
					cFile := cTargetDir + "folha_pagto_logix.unl"
					U_RIM01ProcImp(cFile, 12)
				EndIf

				If lTransf
					cFile := cTargetDir + "transferencias_logix.unl"
					U_RIM01ProcImp(cFile, 13)
				EndIf

				If lRescisao
					cFile := cTargetDir + "rescisao_logix.unl"
					U_RIM01ProcImp(cFile, 14)
				EndIf

				If lFolhaFer
					cFile := cTargetDir + "ferias_logix.unl"
					U_RIM01ProcImp(cFile, 15)
				EndIf

				If l13Sal
					cFile := cTargetDir + "13_salario_logix.unl"
					U_RIM01ProcImp(cFile, 16)
				EndIf

				If lHorario
					cFile := cTargetDir + "horarios_logix.unl"
					U_RIM01ProcImp(cFile, 17)
				EndIf

				IF lEvento
					cFile := cTargetDir + "ocorrencias_logix.unl"
					U_RIM01ProcImp(cFile, 21)
				ENDIF

				IF lRelogio
					cFile := cTargetDir + "relogio_logix.unl"
					U_RIM01ProcImp(cFile, 18)
				ENDIF

				IF lCracha
					cFile := cTargetDir + "cracha_provisorio_logix.unl"
					U_RIM01ProcImp(cFile, 19)
				ENDIF

				IF lBcHoras
					cFile := cTargetDir + "banco_horas_logix.unl"
					U_RIM01ProcImp(cFile, 20)
				ENDIF
	
				IF lItemContab
					cFile := cTargetDir + "area_linha_negocio_logix.unl"
					U_RIM01ProcImp(cFile, 22)
				ENDIF
				
				IF lBanco
					cFile := cTargetDir + "banco_agencia_logix.unl"
					U_RIM01ProcImp(cFile, 24)
				ENDIF
								
				if(lBeneficia)
					cFile := cTargetDir + "pensionista_logix.unl"
					U_RIM01ProcImp(cFile, 25)
				endIf
				
				if(lVA)
					cFile := cTargetDir + "alimentacao_logix.unl"
					U_RIM01ProcImp(cFile, 26)
				endIf
				
				if(lHistPLA)
					cFile := cTargetDir + "rhu_rend_isen_saud.unl"
					U_RIM01ProcImp(cFile, 27)
				endIf
				
				if(lPLA)
					cFile := cTargetDir + "plano_saude_logix.unl"
					U_RIM01ProcImp(cFile, 28)
				endIf

				//IMPRIME O RELATORIO DE INCONSISTENCIAS PARA IMPRIMIR O RELATORIO
				If Len(aInconsistencia) > 0
					If !Empty( aInconsistencia )
						__cInternet := NIL

						//Exibe alerta caso nao sido possivel encontrar empresa no SIGAMAT apresenta as inconsistencias
						If Type("nModulo") == "U"
							cDesc := 'As seguintes empresas nใo existem no Protheus!'+Chr(13)
							For nI := 1 To Len(aInconsistencia)
								cDesc := cDesc + aInconsistencia[nI]+Chr(13)
							Next
							Alert(cDesc, "Erro")
						Else
							If ( MsgNoYes('Ocorreram Inconsist๊ncias durante o Processo de Importa็ใo. Deseja consultar o LOG ?'   , 'Inconsist๊ncias'  ) )
								//"Log de Ocorrencias"

								//Tratamento para retirar a quebra da linha do array para que a linha do erro nao saia sobreposta no LOG
								cSTR := "ABCDEFGHIJKLMNOPQRSTUVWXYZ12334567890!|@#$%จ&*()_+-={}[]^~<>,.:;/? "
								For nI := 1 To Len(aInconsistencia)
									For nX := 1 To Len(aInconsistencia[nI])
										cDesc += If( UPPER(SubStr(aInconsistencia[nI],nX,1)) $ cSTR, SubStr(aInconsistencia[nI],nX,1), " ")
									Next nX
									aAdd( aAux, cDesc )
									cDesc := ""
								Next nI
								aInconsistencia := aClone( aAux )
								
								bMakeLog := { || fMakeLog(  {aInconsistencia} , {'Inconsist๊ncias'} , NIL , .T. , "RHIMP01", NIL,"G","L",NIL,.F.) }
								MsAguarde( bMakeLog , 'Inconsist๊ncias da Importa็ใo.' )
							EndIf
						EndIf
					EndIf
				EndIf
			Else
				cDesc := 'As seguintes empresas nใo existem no Protheus!'+Chr(13)
				For nI := 1 To Len(aInconsistencia)
					cDesc := cDesc + aInconsistencia[nI]+Chr(13)
				Next
				Alert(cDesc, "Erro")
			EndIf
		EndIf
	EndIf
Elseif oFolder:noption = 3

	If MsgYesNo("Confirma a Limpeza de Tabelas?")
    	If  !lDRDepartamento  .AND. !lDRFuncao      .AND. !lDRVerba        	.AND.;
        	!lDRTurno         .AND. !lDRSindicato   .AND. !lDRFuncionario 	.AND.;
        	!lDRDependente    .AND. !lDRAfastamento .AND. !lDRFolpag	    .AND.;
        	!lDR13Sal	      .AND. !lDRFolhaFer    .AND. !lDRRescisao    	.AND.;
        	!lDRHistSal       .AND. !lDRTransf      .AND. !lDRCCusto      	.AND.;
        	!lDREvento        .AND. !lDRRelogio     .AND. !lDRCracha      	.AND.;
        	!lDRBcHoras       .AND. !lDRHorario 	.AND. !lDRItemContab	 

			MsgAlert("Informe a tabela a ser Apagada!", "Aviso") 
			Return
		EndIf
		
		If Empty(cTargetDir)
			MsgAlert("Informe a pasta do arquivo de empresas a serem Apagados!", "Aviso")
			Return
		EndIf
		
		cFile :=  cTargetDir + "valida_empresas_protheus.unl"

		If U_RIMDR01Proc(cFile, 1)
				If lDRFuncao
					U_RIMDR01Proc(cFile, 2)
				EndIf

				If lDRCCusto
					U_RIMDR01Proc(cFile, 3)
				EndIf

				If lDRDepartamento
					U_RIMDR01Proc(cFile, 4)
				EndIf

				If lDRSindicato
					U_RIMDR01Proc(cFile, 5)
				EndIf

				If lDRVerba
					U_RIMDR01Proc(cFile, 6)
				EndIf

				If lDRTurno
					U_RIMDR01Proc(cFile, 7)
				EndIf

				If lDRFuncionario
					U_RIMDR01Proc(cFile, 8)
				EndIf

				If lDRDependente
					U_RIMDR01Proc(cFile, 9)
				EndIf

				If lDRAfastamento
					U_RIMDR01Proc(cFile, 10)
				EndIf

				If lDRHistSal
					U_RIMDR01Proc(cFile, 11)
				EndIf

				If lDRFolpag
					U_RIMDR01Proc(cFile, 12)
				EndIf

				If lDRTransf
					U_RIMDR01Proc(cFile, 13)
				EndIf

				If lDRRescisao
					U_RIMDR01Proc(cFile, 14)
				EndIf

				If lDRFolhaFer
					U_RIMDR01Proc(cFile, 15)
				EndIf

				If lDR13Sal
					U_RIMDR01Proc(cFile, 16)
				EndIf

				If lDRHorario
					U_RIMDR01Proc(cFile, 17)
				EndIf

				IF lDREvento
					U_RIMDR01Proc(cFile, 21)
				ENDIF

				IF lDRRelogio
					U_RIMDR01Proc(cFile, 18)
				ENDIF

				IF lDRCracha
					U_RIMDR01Proc(cFile, 19)
				ENDIF

				IF lDRBcHoras
					U_RIMDR01Proc(cFile, 20)
				ENDIF
	
				IF lDRItemContab
					U_RIMDR01Proc(cFile, 22)
				ENDIF

				//IMPRIME O RELATORIO DE INCONSISTENCIAS PARA IMPRIMIR O RELATORIO
				If Len(aInconsistencia) > 0
					If !Empty( aInconsistencia )
						__cInternet := NIL
						//Aten็ใo
						If ( MsgNoYes('Ocorreram Inconsist๊ncias durante o Processo de Importa็ใo. Deseja consultar o LOG ?'   , 'Inconsist๊ncias'  ) )
							//"Log de Ocorrencias"
							bMakeLog := { || fMakeLog(  {aInconsistencia} , {'Inconsist๊ncias'} , NIL , .T. , "RHIMP01", NIL,"G","L",NIL,.F.) }
							MsAguarde( bMakeLog , 'Inconsist๊ncias da Importa็ใo.' )
						EndIf
					EndIf
				EndIf
			Else
				cDesc := 'As seguintes empresas nใo existem no Protheus!'+Chr(13)
				For nI := 1 To Len(aInconsistencia)
					cDesc := cDesc + aInconsistencia[nI]+Chr(13)
				Next
				Alert(cDesc, "Erro")
			EndIf
		EndIf
	EndIf
//Endif	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณU_RIM01Line บAutor  ณRafael F. B.        บ Data ณ 27/08/2009 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a contagem de linhas do Arquivo a ser processado         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcNomeFile - Nome do Arquivo               			       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณnLines - Quantidade de Linhas do Arquivo                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01Line(cNomeFile)
Local nLines := 0

If File(cNomeFile)
	FT_FUSE(cNomeFile)
	FT_FGOTOP()
	While !FT_FEOF()
		nLines++
		FT_FSKIP()
	EndDo
	FT_FUSE()
EndIf

Return(nLines)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRIM01ProcImp   บAutor  ณRafael Luis da Silvaบ Data ณ 22/02/2010 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Importar os Arquivos.                  		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo			                   	          บฑฑ
ฑฑบ          ณnOpcao - IdentIficacao do Aquivo a ser Importado.            	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                             	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01ProcImp(fName, nOpcao)
Local cNovoNome := ""
Local cDescErro := ""

Local nHandle

nHandle := FOpen(fName, 68)

If nHandle == -1
	cDescErro := "Arquivo " + fName + " nใo Localizado na pasta para importa็ใo "
	//Aadd(aInconsistencia, cDescErro)
	Alert(cDescErro)
	Return .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa a regua de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcao <> 1
	cNovoNome := cTargetDir + RIM01RetData()
EndIf

Do Case
	Case nOpcao == 2
		Processa({|| U_RHIMP02Funcao(fName)}, "Processando Fun็๕es...")
		cNovoNome += "cargo_logix.unl"

	Case nOpcao == 3
		Processa({|| U_RHIMP03CCusto(fName)}, "Processando Centro de Custo...")
		cNovoNome += "ccusto_logix.unl"

	Case nOpcao == 4
		Processa({|| U_RHIMP04Depto(fName)}, "Processando Departamentos...")
		cNovoNome += "unidade_funcional_logix.unl"

	Case nOpcao == 5
		Processa({|| U_RHIMP05Sindicato(fName)}, "Processando Sindicatos...")
		cNovoNome += "sindicato_logix.unl"

	Case nOpcao == 6
		Processa({|| U_RHIMP06Verba(fName)}, "Processando Verbas...")
		cNovoNome += "evento_logix.unl"

	Case nOpcao == 7
		Processa({|| U_RHIMP07Turno(fName)}, "Processando Turnos...")
		cNovoNome += "escala_logix.unl"

	Case nOpcao == 8       //necessario colocar o nome da funcao desta forma, pois o protheus identIfica soh as 10 primeiras posicoes
		Processa({|| U_RHIMP08Mat(fName)}, "Processando Funcionแrios...")
		cNovoNome += "funcionario_logix.unl"

	Case nOpcao == 9       //necessario colocar o nome da funcao desta forma, pois o protheus identIfica soh as 10 primeiras posicoes
		Processa({|| U_RHIMP09Dependente(fName)}, "Processando Dependentes...")
		cNovoNome += "dependente_logix.unl"

	Case nOpcao == 10
		Processa({|| U_RHIMP10Afast(fName)}, "Processando Afastamentos...")
		cNovoNome += "afastamento_logix.unl"

	Case nOpcao == 11
		Processa({|| U_RHIMP11(fName)}, "Processando Hist๓rico Salarial...")
		cNovoNome += "historico_salarial_logix.unl"

	Case nOpcao == 12
		Processa({|| U_RHIMP12(fName)}, "Processando Folha de Pagamento...")
		cNovoNome += "folha_pagto_logix.unl"

	Case nOpcao == 13
		Processa({|| U_RHIMP13(fName)}, "Processando Transfer๊ncias...")
		cNovoNome += "transferencias_logix.unl

	Case nOpcao == 14
		Processa({|| U_RHIMP14(fName)}, "Processando Rescis๕es...")
		cNovoNome += "rescisao_logix.unl"

	Case nOpcao == 15
		Processa({|| U_RHIMP15(fName)}, "Processando Folha F้rias...")
		cNovoNome += "ferias_logix.unl"

	Case nOpcao == 16
		Processa({|| U_RHIMP16(fName)}, "Processando 13ฐ Salแrio...")
		cNovoNome += "13_salario_logix.unl"

    Case nOpcao == 17
		Processa({|| U_RHIMP17(fName)}, "Processando Horแrio Padrใo...")
 		cNovoNome += "horarios_logix.unl

	Case nOpcao == 18
   		Processa({|| U_RHIMP18Relogio(fName)}, "Processando  Rel๓gio...")
   		cNovoNome += "relogio_logix.unl

    Case nOpcao == 19
 		Processa({|| U_RHIMP19Cracha(fName)}, "Processando  Crachแ Provis๓rio...")
 		cNovoNome += "cracha_provisorio_logix.unl

 	Case nOpcao == 20
 		Processa({|| U_RHIMP20BCHoras(fName)}, "Processando  Banco de Horas...")
 		cNovoNome += "banco_horas_logix.unl

	Case nOpcao == 21
		Processa({|| U_RHIMP17Ocorren(fName)}, "Processando Evento...")
		cNovoNome += "ocorrencias_logix.unl
	
	Case nOpcao == 22
		Processa({|| U_RHIMP22ItemContab(fName)}, "Processando  Item Contแbil...")
		cNovoNome += "area_linha_negocio_logix.unl"
	
	Case nOpcao == 24
		Processa({|| U_RHIMP24(fName)}, "Processando Banco/Ag๊ncia...")
		cNovoNome += "banco_agencia_logix.unl"
	
	Case nOpcao == 25
		Processa({|| U_RHIMP25(fName)}, "Processando Beneficiแrios...")
		cNovoNome += "pensionista_logix.unl"
	Case nOpcao == 26
		Processa({|| U_RHIMP26(fName)}, "Processando Vale Refei็ใo...")
		cNovoNome += "alimentacao_logix.unl"
	Case nOpcao == 27
		Processa({|| U_RHIMP27({fName,cTargetDir + "vdp_dpara_geral.unl"})}, "Processando Hist๓rico PLA...")
		cNovoNome += "rhu_rend_isen_saud.unl"
	Case nOpcao == 28
		Processa({|| U_RHIMP28(fName)}, "Processando Plano de Sa๚de...")
		cNovoNome += "plano_saude_logix.unl"
End Case

	FClose(nHandle)
	FRename(fName, cNovoNome)
RETURN .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRIMDR01Proc    บAutor  ณLuis a. Trombini    บ Data ณ 16/07/2014 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Apagar tabelas importadas                		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo			                   	          บฑฑ
ฑฑบ          ณnOpcao - IdentIficacao do Aquivo a ser Importado.            	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                             	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIMDR01Proc(fName, nOpcao)
Local cNovoNome := ""
Local cDescErro := ""

Local nHandle

nHandle := FOpen(fName, 68)

If nHandle == -1
	cDescErro := "Arquivo " + fName + " nใo Localizado na pasta para Limpeza "
	//Aadd(aInconsistencia, cDescErro)
	Alert(cDescErro)
	Return .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa a regua de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//If nOpcao <> 1
//	cNovoNome := cTargetDir + RIM01RetData()
//EndIf

Do Case
	Case nOpcao == 2
		Processa({|| U_RDR01EMP(fName,"SRJ")}, "Apagando Arquivo de Fun็๕es...")
		cNovoNome += "cargo_logix.unl"

	Case nOpcao == 3
		Processa({|| U_RDR01EMP(fName,"CTT")}, "Apagando Arquivo de Centro de Custo...")
		cNovoNome += "ccusto_logix.unl"

	Case nOpcao == 4
		Processa({|| U_RDR01EMP(fName,"SQB")}, "Apagando Arquivo deDepartamentos...")
		cNovoNome += "unidade_funcional_logix.unl"

	Case nOpcao == 5
		Processa({|| U_RDR01EMP(fName,"RCE")}, "Apagando Arquivo de Sindicatos...")
		cNovoNome += "sindicato_logix.unl"

	Case nOpcao == 6
		Processa({|| U_RDR01EMP(fName,"SRV")}, "Apagando Arquivo de Verbas...")
		cNovoNome += "evento_logix.unl"

	Case nOpcao == 7
		Processa({|| U_RDR01EMP(fName,"SR6")}, "Apagando Arquivo de Turnos...")
		cNovoNome += "escala_logix.unl"

	Case nOpcao == 8       //necessario colocar o nome da funcao desta forma, pois o protheus identIfica soh as 10 primeiras posicoes
		Processa({|| U_RDR01EMP(fName,"SRA")}, "Apagando Arquivo de Funcionแrios...")
		cNovoNome += "funcionario_logix.unl"

	Case nOpcao == 9       //necessario colocar o nome da funcao desta forma, pois o protheus identIfica soh as 10 primeiras posicoes
		Processa({|| U_RDR01EMP(fName,"SRB")}, "Apagando Arquivo de Dependentes...")
		cNovoNome += "dependente_logix.unl"

	Case nOpcao == 10
		Processa({|| U_RDR01EMP(fName,"SR8")}, "Apagando Arquivo de Afastamentos...")
		cNovoNome += "afastamento_logix.unl"

	Case nOpcao == 11
		Processa({|| U_RDR01EMP(fName,"SR3")}, "Apagando Arquivo de Hist๓rico Salarial...")
		Processa({|| U_RDR01EMP(fName,"SR7")}, "Apagando Arquivo de Hist๓rico Salarial...")
		cNovoNome += "historico_salarial_logix.unl"

	Case nOpcao == 12
		Processa({|| U_RDR01EMP(fName,"SRC")}, "Apagando Arquivo de Folha de Pagamento...")
		Processa({|| U_RDR01EMP(fName,"SRD")}, "Apagando Arquivo de Folha de Pagamento...")
		cNovoNome += "folha_pagto_logix.unl"

	Case nOpcao == 13
		Processa({|| U_RDR01EMP(fName,"SRE")}, "Apagando Arquivo de Transfer๊ncias...")
		cNovoNome += "transferencias_logix.unl

	Case nOpcao == 14
		Processa({|| U_RDR01EMP(fName,"SRG")}, "Apagando Arquivo de Rescis๕es...")
		Processa({|| U_RDR01EMP(fName,"SRR")}, "Apagando Arquivo de Rescis๕es...")
		Processa({|| U_RDR01EMP(fName,"RFY")}, "Apagando Arquivo de Rescis๕es...")
		cNovoNome += "rescisao_logix.unl"

	Case nOpcao == 15
		Processa({|| U_RDR01EMP(fName,"SRF")}, "Apagando Arquivo de F้rias...")
		Processa({|| U_RDR01EMP(fName,"SRR")}, "Apagando Arquivo de F้rias...")
		Processa({|| U_RDR01EMP(fName,"SRH")}, "Apagando Arquivo de F้rias...")
		cNovoNome += "ferias_logix.unl"

	Case nOpcao == 16
		Processa({|| U_RDR01EMP(fName,"SRD")}, "Apagando Arquivo de 13ฐ Salแrio...")
		cNovoNome += "13_salario_logix.unl"

    Case nOpcao == 17
		Processa({|| U_RDR01EMP(fName,"SPJ")}, "Apagando Arquivo de Horแrio Padrใo...")
 		cNovoNome += "horarios_logix.unl

	Case nOpcao == 18
   		Processa({|| U_RDR01EMP(fName,"SP0")}, "Apagando Arquivo de Rel๓gio...")
   		cNovoNome += "relogio_logix.unl

    Case nOpcao == 19
 		Processa({|| U_RDR01EMP(fName,"SPE")}, "Apagando Arquivo deCrachแ Provis๓rio...")
 		cNovoNome += "cracha_provisorio_logix.unl

 	Case nOpcao == 20
 		Processa({|| U_RDR01EMP(fName,"SPI")}, "Apagando Arquivo de Banco de Horas...")
 		cNovoNome += "banco_horas_logix.unl

	Case nOpcao == 21
		Processa({|| U_RDR01EMP(fName,"SP9")}, "Apagando Arquivo de Evento...")
		cNovoNome += "ocorrencias_logix.unl
	
	Case nOpcao == 22
		Processa({|| U_RDR01EMP(fName,"CTD")}, "Apagando Arquivo de  Item Contแbil...")
		cNovoNome += "area_linha_negocio_logix.unl"

End Case

	FClose(nHandle)
	FRename(fName, cNovoNome)
RETURN .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    RIM01ERR        บAutor  ณEdna Dalfovo        บ Data ณ 06/09/2012  บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณAdiciona mensagens de inconsist๊ncias na variแvel aInconsistenciaบฑฑ
ฑฑบ                                                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01ERR(cDescErro)

 aAdd(aInconsistencia, cDescErro)

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    RIM01ERA        บAutor  ณEdna Dalfovo        บ Data ณ 01/04/2013  บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณAdiciona mensagens de inconsist๊ncias na variแvel aInconsistenciaบฑฑ
ฑฑบ                                                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01ERA(aDescErro)

Aeval(aDescErro, { |x| Aadd(aInconsistencia, x)  } )

RETURN



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    RIM01EMP        บAutor  ณEdna Dalfovo        บ Data ณ 06/09/2012  บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณValida as empresas do arquivo de valida็ใo                       บฑฑ
ฑฑบ                                                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01EMP(fName)
Local cBuffer       := ""
Local lEmpresaLog   := ""
Local lEmpresaArq   := ""
Local lFilialArq    := ""
Local lEmpOrigem    := "00"
Local lFilialOrigem := "00"
Local lValid        := .T.
PRIVATE aErro       := {}

nCount := U_RIM01Line(fName)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Numero de registros a importar                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(nCount)

FT_FUSE(fName)
FT_FGOTOP()

While !FT_FEOF()
	cBuffer := FT_FREADLN()

	nPosFimFilial := At("|", cBuffer)
	lEmpresaLog      := Substr(cBuffer, 1, nPosFimFilial - 1)


	nPosIni := nPosFimFilial
	cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	nPosFim := At("|", cBuffer)

	lEmpresaArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

	nPosIni := At("|", cBuffer)
	cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	nPosFim := At("|", cBuffer)

	lFilialArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

	If lEmpresaArq <> lEmpOrigem .OR. lFilialArq <> lFilialOrigem
		lExiste:= .F.
		dbSelectArea("SM0")
		dbGoTop()

		RpcClearEnv()
		OpenSm0()
		While ! Eof()
			lEmpresa:= SM0->M0_CODIGO
			lFilial := SM0->M0_CODFIL

			If lEmpresa =  lEmpresaArq .AND.  allTrim(lFilialArq) = allTrim(lFilial)
				lExiste = .T.
				SM0->(dbSkip())
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		If lExiste == .F.
			lValid := .F.
			cDescErro := " Logix Empresa: "+ AllTrim(lEmpresaLog)+" Protheus Empresa/Filial: " + AllTrim(lEmpresaArq)+"/"+ AllTrim(lFilialArq)
			//U_RIM01ERR(cDescErro)
			aAdd(aErro,cDescErro)
		EndIf
	EndIf
	lEmpOrigem := lEmpresaArq
	lFilialOrigem := lFilialArq

	FT_FSKIP()
	IncProc()
ENDDO
U_RIM01ERA(aErro)

Return lValid



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    |RIM01MVC        บAutor  ณEdna Dalfovo        บ Data ณ 06/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณImportacao dos dados						                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ						 						                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RIM01MVC( cAlias, aCampos,cModel,cDesc,cChave,cGetModel)

Local oModel, oAux, oStruct
Local nI 		:= 0
Local nPos 		:= 0
Local lRet 		:= .T.
Local aAux 		:= {}
Local cDescErro := ""
Local nTamP 	:= 0
Local nTamE 	:= 0
PRIVATE aErro := {}
dbSelectArea(cAlias)
dbSetOrder(1)

// Aqui ocorre o instโnciamento do modelo de dados (Model)
// Neste exemplo instanciamos o modelo de dados do fonte COMP011_MVC
// que ้ a rotina de manuten็ใo de compositores/interpretes
oModel := FWLoadModel( cModel )
// Temos que definir qual a opera็ใo deseja: 3 – Inclusใo / 4 – Altera็ใo / 5 - Exclusใo

If !DbSeek(xFilial(cAlias) + aCampos[2,2])
	oModel:SetOperation( 3 )
Else
   	oModel:SetOperation( 4 )
EndIf

// Antes de atribuirmos os valores dos campos temos que ativar o modelo
oModel:Activate()
// Instanciamos apenas referentes เs dados
oAux := oModel:GetModel(cGetModel)//'GPEA340_RCE')
// Obtemos a estrutura de dados
oStruct := oAux:GetStruct()
aAux := oStruct:GetFields()

For nI := 1 To Len( aCampos )
	If oModel:GetOperation() == 4
 		If aCampos[nI,1] $ IndexKey()
   			Loop
       	EndIf
    EndIf
    // Verifica se os campos passados existem na estrutura do modelo
    If ( nPos := aScan(aAux,{|x| AllTrim( x[3] )== AllTrim(aCampos[nI][1]) } ) ) > 0
    // ศ feita a atribui็ใo do dado ao campo do Model
    	If !( lAux := oModel:SetValue (cGetModel, aCampos[nI][1], aCampos[nI][2]) )
     		// Caso a atribui็ใo nใo possa ser feita, por algum motivo (valida็ใo, por exemplo)
    		// o m้todo SetValue retorna .F.
            aErro1 := oModel:GetErrorMessage()
            cDescErro := cDesc + '. Erro '+AllToChar( aErro1[6] ) +' campo "'+AllToChar( aErro1[4] )+'" valor "'+AllToChar(aCampos[nI][2])+'".'
            If AllToChar(aErro1[5]) = 'FWNOWIDTH'
               nTamP := TAMSX3(aCampos[nI,1])
               nTamE := LEN(aCampos[nI,2])
               cDescErro := cDescErro + ' Tam. Protheus:' + ALLTRIM(AllToChar(nTamP[1])) + ' Tam. Sist. Ext:'+ ALLTRIM(AllToChar(nTamE)) + '.'
            EndIf
            aAdd(aErro, cDescErro)
            lRet := .F.
            Exit
      	Else
            lRet := .T.
        EndIf
	EndIf
Next nI

//     // A estrutura do vetor com erro ้:
//     // [1] identificador (ID) do formulแrio de origem
//     // [2] identificador (ID) do campo de origem
//     // [3] identificador (ID) do formulแrio de erro
//     // [4] identificador (ID) do campo de erro
//     // [5] identificador (ID) do erro
//     // [6] mensagem do erro
//     // [7] mensagem da solu็ใo
//     // [8] Valor atribuํdo
//     // [9] Valor anterior
//     //AutoGrLog( "Id do formulแrio de origem:" + ' [' + AllToChar( aErro[1] ) + ']' )
//     //AutoGrLog( "Id do campo de origem: " + ' [' + AllToChar( aErro[2] ) + ']' )
//     //AutoGrLog( "Id do formulแrio de erro: " + ' [' + AllToChar( aErro[3] ) + ']' )
//     //AutoGrLog( "Id do campo de erro: " + ' [' + AllToChar( aErro[4] ) + ']' )
//     //AutoGrLog( "Id do erro: " + ' [' + AllToChar( aErro[5] ) + ']' )
//     //AutoGrLog( "Mensagem do erro: " + ' [' + AllToChar( aErro[6] ) + ']' )
//     //AutoGrLog( "Mensagem da solu็ใo: " + ' [' + AllToChar( aErro[7] ) + ']' )
//     //AutoGrLog( "Valor atribuํdo: " + ' [' + AllToChar( aErro[9] ) + ']' )
//     //AutoGrLog( "Valor anterior: " + ' [' + AllToChar( aErro[9] ) + ']' )
//     //MostraErro()
If lRet
	If (lRet := oModel:VldData() )
		oModel:CommitData()
	EndIf
EndIf

// Desativamos o Model
oModel:DeActivate()

U_RIM01ERA(aErro)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMostraErroบAutor  ณValdir/Sandro       บ Data ณ  12/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMostra erros do processo automatico ********.log na Tela    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function RHMostraErro(cPath,cNome)
Local oDlg
Local cMemo
Local cFile    :=""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|"
Local oFont
Local cStartPath := GetSrvProfString("Startpath","")
Local nLin := 0
Local nX   := 0

cPath := If(cPath = Nil, "", cPath)
cNome := If(cNome = Nil, __cFileLog, cNome)
cMemo :=MemoRead(cNome)

	DEFINE FONT oFont NAME "Courier New" SIZE 5,0   //6,15

	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont
		Private aReturn:= {"STR0059", 1,"STR0060", 1, 2, 1, "",1 }

		SetPrint(,cNome,nil ,"STR0061",cNome,'','',.F.,"",.F.,"M")
		If nLastKey <> 27
	   		SetDefault(aReturn,"")
	   		nLinha:= MLCount(oMemo,132)
	        For nX:= 1 To nLinha
				nLin++
				If nLin > 80
					nLin := 1
					@ 00,00 PSAY AvalImp(132)
				Endif
				@ nLin,000 PSAY Memoline(oMemo,132,nX)
	        Next nX
			Set device to Screen
			MS_FLUSH()
		EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    RDR01EMP        บAutor  ณLuis Trombini        บ Data ณ 17/07/2014 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณValida as empresas, para limpeza das tabelas                     บฑฑ
ฑฑบ                                                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RDR01EMP(fName,calias)
Local cBuffer       := ""
Local lEmpresaLog   := ""
Local lEmpresaArq   := ""
Local lFilialArq    := ""
Local lEmpOrigem    := "00"
Local lFilialOrigem := "00"
Local lValid        := .T.
Local mEmpAnt       := "00"
PRIVATE aErro       := {}

nCount := U_RIM01Line(fName)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Numero de registros a importar                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(nCount)

FT_FUSE(fName)
FT_FGOTOP()

While !FT_FEOF()
	cBuffer := FT_FREADLN()

	nPosFimFilial := At("|", cBuffer)
	lEmpresaLog      := Substr(cBuffer, 1, nPosFimFilial - 1)


	nPosIni := nPosFimFilial
	cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	nPosFim := At("|", cBuffer)

	lEmpresaArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

	nPosIni := At("|", cBuffer)
	cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	nPosFim := At("|", cBuffer)

	lFilialArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

	If lEmpresaArq <> lEmpOrigem .OR. lFilialArq <> lFilialOrigem
		lExiste:= .F.
		dbSelectArea("SM0")
		dbGoTop()

		RpcClearEnv()
		OpenSm0Excl()
		While ! Eof()
			lEmpresa:= SM0->M0_CODIGO
			lFilial := SM0->M0_CODFIL

			If lEmpresa =  lEmpresaArq .AND.  allTrim(lFilialArq) = allTrim(lFilial)
				lExiste = .T.
				SM0->(dbSkip())
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		If lExiste == .F.
			lValid := .F.
			cDescErro := " Logix Empresa: "+ AllTrim(lEmpresaLog)+" Protheus Empresa/Filial: " + AllTrim(lEmpresaArq)+"/"+ AllTrim(lFilialArq)
			//U_RIM01ERR(cDescErro)
			aAdd(aErro,cDescErro)
		EndIf
	EndIf
	lEmpOrigem := lEmpresaArq
	lFilialOrigem := lFilialArq
	
    if lExiste .and. mEmpAnt <> lEmpresaArq
        RpcSetType(3)
        PREPARE ENVIRONMENT EMPRESA (lEmpresa) FILIAL (lFilial) MODULO "GPE" USER "ADMIN"  
    	CHKFILE(cAlias)  	
        tcsqlexec("TRUNCATE TABLE " + RetSqlname(cAlias))    
    Endif 
	FT_FSKIP()
	IncProc()
ENDDO
U_RIM01ERA(aErro)

Return lValid
        