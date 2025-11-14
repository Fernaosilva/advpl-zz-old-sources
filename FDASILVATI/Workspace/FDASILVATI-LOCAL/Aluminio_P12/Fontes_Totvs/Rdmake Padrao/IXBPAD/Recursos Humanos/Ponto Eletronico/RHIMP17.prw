#INCLUDE "TOTVS.CH"
#include "fileio.ch"
#Include "protheus.ch"
#Include "folder.ch"
#Include "tbiconn.ch"
#Include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบFuncao    ณRHIMP17          บAutor  ณLeandro Drumond     บ Data ณ 22/09/2013 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao dos dados de Horarios       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ27/12/2013         Daniel .A.Braga   Chamado:TIEAUH - Acerto nos valores       ฑฑ
ฑฑ                                                      monetแrios               ฑฑ
ฑฑ										Adicionando AllTrim no campo de Filial  ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RHIMP17(fName)
Local aCampos		:= {}
Local aGrvCpo		:= {}
Local aTnoImp		:= {}
Local cBuffer       := ""
Local cEmpAux   	:= ""
Local cFilAux    	:= ""
Local cEmpSMO		:= ""
Local cFilSMO		:= ""
Local cTnoImp		:= ""
Local cDescErro		:= ""
Local cTpDia		:= ""
Local cEmpOri    	:= "##"
Local cFilOri		:= "##"
Local lIncluiu 		:= .F.
Local lDeleta 		:= .T.
Local nCount        := 0
Local nHrTot		:= 0

Private aErro := {}
Private lPicFormat  := 	(Upper(GetSrvProfString("PictFormat", "DEFAULT")) == "DEFAULT")

/*Ordem dos campos no array
01 - * - Empresa Protheus
02 - PJ_FILIAL 	- Filial Protheus
03 - PJ_TURNO 	- Escala
04 - PJ_DIA		- Dia da Semana
05 - PJ_SEMANA  - Semana
06 - PJ_TPDIA	- Tipo de Dia
07 - PJ_ENTRA1	- Primeira Entrada
08 - PJ_SAIDA1	- Saida intervalo
09 - PJ_ENTRA2 	- Retorno Intervalo
10 - PJ_SAIDA2 	- Fim do expediente
*/

nCount := U_RIM01Line(fName)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Numero de registros a importar                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(nCount)

FT_FUSE(fName)
FT_FGOTOP()

While !FT_FEOF()
	cBuffer := FT_FREADLN()

	aLinha := {}
	aLinha := Separa(cBuffer,"|") //Distribui os itens no array

	cEmpAux   := aLinha[1]

	cFilAux   := aLinha[2]

	If Empty(cFilAux)
		cFilAux := "  "
	EndIf

	If cEmpAux <> cEmpOri .or. cFilAux <> cFilOri
		If !Empty(aGrvCpo)
			fGrvSPJ(aGrvCpo)
			aGrvCpo := {}
		EndIf

		lExiste:= .F.
		dbSelectArea("SM0")
		dbGoTop()

		OpenSm0Excl()

		While ! Eof()
			cEmpSMO := SM0->M0_CODIGO
			cFilSMO := SM0->M0_CODFIL

			If cEmpSMO == cEmpAux .AND. (Empty(cFilAux) .OR. allTrim(cFilAux) == allTrim(cFilSMO))
				lExiste = .T.
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo

		If lExiste == .T.
			RpcClearEnv()
			RpcSetType(3)
			PREPARE ENVIRONMENT EMPRESA (cEmpSMO) FILIAL (cFilSMO) MODULO "GPE" USER "ADMIN" FUNNAME "GPEA250"
			CHKFILE("SR6")
			CHKFILE("SPJ")

			SRV->(DbSetOrder(1))
            
			If lDeleta
				fDelMov('SPJ')  //Exclui todos os registros
				lDeleta := .F.
			EndIf
		Else
			lIncluiu := .F.
			cDescErro := "Empresa: " + AllTrim(cEmpAux) + ' - Filial: ' + AllTrim(cFilAux) + " - nใo encontrada. Registros de Horแrio nใo foram importados."
			aAdd(aErro,cDescErro)
		EndIf
	EndIf

	If lExiste == .T.

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Incrementa a regua                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lIncluiu := .T.

		cTnoImp	 := aLinha[3] + Space(TAMSX3('R6_TURNO')[1]-Len(aLinha[3]))

		If !(SR6->(DbSeek(xFilial("SR6")+cTnoImp)))
			If !Empty(aTnoImp)
				If aScan(aTnoImp,  { |x|  X[1]+X[2]+X[3] == cEmpAux + cFilAux + cTnoImp }) == 0
					aAdd(aTnoImp, {cEmpAux,cFilAux,cTnoImp})
				EndIf
			Else
				aAdd(aTnoImp,{cEmpAux,cFilAux,cTnoImp})
			EndIf
			lIncluiu := .F.
		EndIf

		If lIncluiu
           	aCampos 	:= {}
           	nHrTotal	:= SomaHoras(SubHoras( aLinha[8] , aLinha[7] ) , SubHoras( aLinha[10] , aLinha[9] ) ) 
           	cTpDia		:= fConvTpDia(aLinha[6])
           	
			aAdd(aCampos,{'PJ_FILIAL',xFilial('SPJ'),'SPJ'})
			aAdd(aCampos,{'PJ_TURNO',cTnoImp,'SPJ'})
			aAdd(aCampos,{'PJ_DIA',AllTrim(Str(Val(aLinha[4])+1)),'SPJ'})//No logix o domingo eh "0" e o sabado "6", enquanto no Protheus eh "1" e "7" respectivamente.
			aAdd(aCampos,{'PJ_SEMANA',StrZero(Val(aLinha[5]),2),'SPJ'}) 
			aAdd(aCampos,{'PJ_TPDIA',cTpDia,'SPJ'})
			aAdd(aCampos,{'PJ_ENTRA1',fValidValue(aLinha[07]),'SPJ'})
			aAdd(aCampos,{'PJ_SAIDA1',fValidValue(aLinha[08]),'SPJ'})
			aAdd(aCampos,{'PJ_ENTRA2',fValidValue(aLinha[09]),'SPJ'})
			aAdd(aCampos,{'PJ_SAIDA2',fValidValue(aLinha[10]),'SPJ'})
			aAdd(aCampos,{'PJ_HRTOTAL',nHrTotal,'SPJ'})			
			aAdd(aCampos,{'PJ_HORMENO',5,'SPJ'}) //DEFAULT
			aAdd(aCampos,{'PJ_HORMAIS',5,'SPJ'}) //DEFAULT
			aAdd(aCampos,{'PJ_TPEXT',If(cTpDia == "C","3",(If(cTpDia=="D","2","1"))),'SPJ'})
			aAdd(aCampos,{'PJ_TPEXTN',If(cTpDia == "C","7",(If(cTpDia=="D","6","5"))),'SPJ'})

			aAdd(aGrvCpo,aCampos)

		EndIf

	EndIf

	IncProc()

	FT_FSKIP()

	cEmpOri  := cEmpAux
	cFilOri  := cFilAux

EndDo

If !Empty(aGrvCpo)
	fGrvSPJ(aGrvCpo)
EndIf

If !Empty(aTnoImp)
	aSort( aTnoImp ,,, { |x,y| x[1]+x[2]+X[3] < y[1]+Y[2]+Y[3] } )
	For nCount := 1 to Len(aTnoImp)
		cDescErro := "Turno: " + AllTrim(aTnoImp[nCount,1]) + '/' + AllTrim(aTnoImp[nCount,2]) + '/' + AllTrim(aTnoImp[nCount,3]) + " - nใo encontrado. Registros de Horแrio nใo foram importados."
		aAdd(aErro,cDescErro)
	Next nCount
EndIf

U_RIM01ERA(aErro)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Libera o arquivo                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FT_FUSE()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfGrvSPJ   บAutor  ณLeandro Drumond     บ Data ณ  22/09/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava os dados na tabela SPJ.      			              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGrvSPJ(aCampos)
Local aArea		:= GetArea()
Local aIniPad	:= {}
Local cCpoAtu	:= "PJ_FILIAL*PJ_TURNO*PJ_DIA*PJ_TPDIA*PJ_ENTRA1*PJ_ENTRA2*PJ_SAIDA1*PJ_SAIDA2*PJ_HRTOTAL*PJ_HORMENO*PJ_HORMAIS*" //Campos que nao devem utilizar inicializador padrao
Local cAlias	:= 'SPJ'
Local lFound	:= .F.
Local nX 		:= 0
Local nY		:= 0
Local nHorTot	:= 0 

dbSelectArea("SX3")
SX3->(DbSetOrder(1))
dbSeek(cAlias)

While ! Eof() .and. (X3_ARQUIVO == cAlias)
	If !(X3_CAMPO $ cCpoAtu) .and. X3USO(X3_USADO) .and. !Empty(X3_RELACAO)
		aAdd(aIniPad,{X3_CAMPO,X3_RELACAO,cAlias})
	EndIf
	DbSkip()
EndDo

DbSelectArea(cAlias)

For nY := 1 to Len(aCampos)

	lFound := DbSeek(aCampos[nY,1,2]+aCampos[nY,2,2]+aCampos[nY,4,2]+aCampos[nY,3,2])
		
	RecLock(cAlias,!lFound)
	
	For nX := 1 to Len(aCampos[nY])
		&(aCampos[nY,nX,1]) := aCampos[nY,nX,2]
	Next nX
	
	If !lFound
		For nX := 1 to Len(aIniPad)
			If !(AllTrim(aIniPad[nX,1]) $ "PJ_TPEXTN")
				&(aIniPad[nX,1]) := InitPad(aIniPad[nX,2])
			EndIf
		Next nX
	EndIf
	
	MsUnLock()

Next nY

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfDelMov   บAutor  ณLeandro Drumond     บ Data ณ  22/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga os dados da SRD.			                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fDelMov(cAlias)
Local cQuery := ''

cQuery := " DELETE FROM " + InitSqlName(cAlias) + " "

TcSqlExec( cQuery )

TcRefresh( InitSqlName(cAlias) )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfConvTpDiaบAutor  ณLeandro Drumond     บ Data ณ  20/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica qual o tipo de dia.		                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fConvTpDia(cTipoDia)
Local cRet := ""

Do Case
	Case cTipoDia == "N" 
		cRet := "S"
	Case cTipoDia == "C"
		cRet := "C"
	Case cTipoDia == "F"
		cRet := "N"
	Case cTipoDia == "R"
		cRet := "D"
EndCase

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    RHIMP17Ocorren   บAutor  ณEdna Dalfovoบ Data ณ 08/02/2013 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao das funcoes para a tabela  บฑฑ
ฑฑบ          ณSP9.			                                                    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 	   				                   	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER Function RHIMP17Ocorren(fName)
 Local cBuffer       := ""
 LOCAL lIncluiu 		   := .F.
 Local nPosIni       := 0
 Local nPosFim       := 0
 Local nPosFimFilial := 0
 Local nCount        := 0
 Local nlidos        := 0
 Local cEmpresaArq   := ""
 LOCAL cFilialArq    := ""
 LOCAL cEmpOrigem    := "00"
 LOCAL cFilialOrigem := "00"
 LOCAL cP9_Ocorren	  := ""
 LOCAL cP9_FILIAL    := ""
 LOCAL cP9_DESC      := ""
 LOCAL cP9_Codfol    := ""
 LOCAL cDescErro		   := ""
 PRIVATE aErro       := {}

 nCount := U_RIM01Line(fName)

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Numero de registros a importar                                      ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 ProcRegua(nCount)

 FT_FUSE(fName)
 FT_FGOTOP()

 lExiste:= .T.
 While !FT_FEOF()
    IncProc()
    cBuffer := FT_FREADLN()

	   nPosFimFilial := At("|", cBuffer)
	   cEmpresaArq      := Substr(cBuffer, 1, nPosFimFilial - 1)

    nPosIni := nPosFimFilial
    cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
    nPosFim := At("|", cBuffer)

	   cFilialArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	   If Empty(cFilialArq)
	      cFilialArq := "  "
    EndIf

    IF cEmpresaArq <> cEmpOrigem .OR. cFilialArq <> cFilialOrigem
       lExiste:= .F.
    	  dbSelectArea("SM0")
       dbGoTop()

       RpcClearEnv()
       OpenSm0Excl()
       While ! Eof()
          lEmpresa:= SM0->M0_CODIGO
          lFilial := SM0->M0_CODFIL

          IF lEmpresa =  cEmpresaArq .AND. (Empty(cFilialArq) .OR. cFilialArq = lFilial)
             lExiste = .T.
             SM0->(dbSkip())
             EXIT
          ENDIF
          SM0->(dbSkip())
       ENDDO
       IF lExiste == .T.
          RpcSetType(3)
          PREPARE ENVIRONMENT EMPRESA (lEmpresa) FILIAL (lFilial) MODULO "PON" USER "ADMIN" FUNNAME "PONA100"
          CHKFILE("SRV")
       ELSE
          lIncluiu := .F.
          cDescErro := "Ocorr๊ncia cujo c๓digo da empresa igual a " + AllTrim(cEmpresaArq)+'/'+ AllTrim(cFilialArq)+" nใo foram importados."
			       //U_RIM01ERR(cDescErro)
			       aAdd(aErro,cDescErro)
       ENDIF

   ENDIF

    IF lExiste == .T.

       //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	    	 //ณ Incrementa a regua                                                  ณ
		     //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	    	 nlidos += 1
       lIncluiu := .T.

   	   nPosIni := At("|", cBuffer)
   	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
   	   nPosFim := At("|", cBuffer)

   	   cP9_Ocorren := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

	   	  nPosIni := At("|", cBuffer)
	   	  cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   	  nPosFim := At("|", cBuffer)

	   	  If (nPosIni + 1) == nPosFim
	         	cP9_DESC:= ""
	   	  ELSE
	   	     cP9_DESC:= Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1))
   	      aTam := TAMSX3("P9_DESC")
          IF aTam[1] < length(cP9_DESC)
            cDescErro := "Ocorr๊ncia: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cP9_Ocorren)+" - Nใo foi importado para a tabela. Alterar o tamanho do campo descri็ใo no Configurador. Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1))))) + "."
			         //U_RIM01ERR(cDescErro)
			         aAdd(aErro,cDescErro)
			       ELSE


            nPosIni := At("|", cBuffer)
	   	       cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   	       nPosFim := At("|", cBuffer)

            cP9_Codfol:=Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

            DbSelectArea("SRV")
  		        DbSetOrder(1)
  		        //Verifica se o evento enviado no arquivo possui cadastro no sistema protheus, ou se o evento estแ nulo
  		        //Caso uma dessas centensas sejam verdadeiras o registro ้ carregado e inserido na tabela.
            IF 	(DbSeek(cFilialArq + cP9_Codfol + Space(TamSX3("RV_COD")[1] - Len(cP9_Codfol)))) .OR. Empty(cP9_Codfol)


  	   	         DbSelectArea("SP9")
  		            DbSetOrder(1)

 	    	         If 	!DbSeek(cFilialArq + cP9_Ocorren + Space(TamSX3("P9_CODIGO")[1] - Len(cP9_Ocorren)))
 	                 	RecLock("SP9", .T.)

 		                 IF 1 == nPosFimFilial
     	                	cP9_FILIAL := ""
 	                 	ELSE
   	                 		cP9_FILIAL := cFilialArq
 		                 EndIf

 	    	         Else
 	                 	RecLock("SP9", .F.)
 	    	         EndIf

                P9_FILIAL := cP9_FILIAL
                P9_CODIGO := cP9_Ocorren
                P9_DESC   := cP9_DESC
                P9_CODFOL := cP9_Codfol

                nPosIni := At("|", cBuffer)
	   	           cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   	           nPosFim := At("|", cBuffer)

                If (nPosIni + 1) == nPosFim
                   P9_TIPOCOD:=""
                Else
                   P9_TIPOCOD:=Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
                ENDIF

                nPosIni := At("|", cBuffer)
	   	           cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   	           nPosFim := At("|", cBuffer)

                If (nPosIni + 1) == nPosFim
                   P9_DESCDSR:=""
                Else
                   P9_DESCDSR:=Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
                ENDIF

                nPosIni := At("|", cBuffer)
	   	           cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   	           nPosFim := At("|", cBuffer)

                If (nPosIni + 1) == nPosFim
                   P9_CLASEV:=""
                Else
                   P9_CLASEV:=Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
                ENDIF

                nPosIni := At("|", cBuffer)
	   	           cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   	           nPosFim := At("|", cBuffer)

                If (nPosIni + 1) == nPosFim
                   P9_BHORAS:=""
                Else
                   P9_BHORAS:=Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
                ENDIF


                P9_IDPON := CriaVar("P9_IDPON")
                P9_BHNDE := CriaVar("P9_BHNDE")
                P9_BHNATE := CriaVar("P9_BHNATE")
                P9_BHPERC := CriaVar("P9_BHPERC")
                P9_BHAGRU := CriaVar("P9_BHAGRU")
                P9_BHAVAL := CriaVar("P9_BHAVAL")
                P9_PBH := CriaVar("P9_PBH")
                P9_PFOL := CriaVar("P9_PFOL")
                P9_DIVERGE := CriaVar("P9_DIVERGE")
                P9_EVECONT := CriaVar("P9_EVECONT")


 	          ELSE
                cDescErro := "Evento: "+AllTrim(cEmpresaArq)+'/'+AllTrim(cFilialArq)+'/'+alltrim(cP9_Codfol)+" - Verba nใo cadastrada no cadastro de Verbas (SRV)."
			             //U_RIM01ERR(cDescErro)
			            aAdd(aErro,cDescErro)
 	          ENDIF

            MSUnLock()
	           IncProc()
      			 ENDIF
	   	  ENDIF

    ENDIF

    IF ((cEmpOrigem <> cEmpresaArq) .OR. (cFilialOrigem <> cFilialArq))  .AND. lIncluiu == .F.
	   	    cDescErro := "Eventos cujo c๓digo da empresa/filial igual a " + alltrim(cEmpresaArq)+'/'+alltrim(cFilialArq)+" nใo foram importados."
	   	    //U_RIM01ERR(cDescErro)
	   	    aAdd(aErro,cDescErro)
	   ENDIF

    FT_FSKIP()

    cEmpOrigem := cEmpresaArq
    cFilialOrigem  := cFilialArq
  ENDDO
  U_RIM01ERA(aErro)
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Libera o arquivo                                                    ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  FT_FUSE()

RETURN
