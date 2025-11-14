#INCLUDE "TOTVS.CH"
#include "fileio.ch"
#Include "protheus.ch"
#Include "folder.ch"
#Include "tbiconn.ch"
#Include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบFuncao    ณRHIMP17          บAutor  ณLeandro Drumond     	บ Data ณ 22/09/2013 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao dos dados de Horarios       	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.         	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   		บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                             		    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ Data	    ณ Responsavel   ณ Chamado	ณ Descri็ใo                       	 		 ฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ 27/12/2013 ณ DanielA.Braga ณ TIEAUH      ณ Acerto nos valores monetแrios   	 	 ฑฑ
ฑฑ 	    	  ณ   	    	  ณ  			ณ Adicionando AllTrim no campo de Filial ฑฑ
ฑฑ 	    	  ณ   	    	  ณ  			ณ Adicionando mensagem quando nใo 		 ฑฑ
ฑฑ 	    	  ณ   	    	  ณ  			ณ encontra a emp/filial					 ฑฑ	
ฑฑ 15/01/2015 ณ L.Trombini 	  ณ TRHCLA		ณ Acerto na grava็ใo do total de horas   ฑฑ
ฑฑ 	    	  ณ   	    	  ณ  			ณ trabalhadas e no intervalo entre as    ฑฑ
ฑฑ 	    	  ณ   	    	  ณ  			ณ entradas e saidas p/o Horario Noturno  ฑฑ
ฑฑ 11/08/2015 ณ Luํs Trombini ณ TTBOQP 		ณ Nova carga dos fontes de integra็ใo  	 ฑฑ
ฑฑ            ณ               ณ        		ณ Logix Protheus.						 ฑฑ
ฑฑ 19/10/2015 ณ Christiane V. ณ TTOES5 		ณ Disponibiliza็ใo das fun็๕es fDelMov,	 ฑฑ
ฑฑ            ณ               ณ             ณ fConvTpDia e fGravaSPJ                 ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
07 - PJ_ENTRA1	- Primeira Entrada   22:00
08 - PJ_SAIDA1	- Saida intervalo    01:00
09 - PJ_ENTRA2 	- Retorno Intervalo  02:00
10 - PJ_SAIDA2 	- Fim do expediente  06:00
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
            
			If MsgYesNo("Apaga importa็ใo de Movimento Anterior?")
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
           	If nHrTotal < 0  
           	   nHrTotal := (fValidValue(aLinha[08]) + ( 24 - fValidValue(aLinha[07])))+(SubHoras( aLinha[10] , aLinha[9]))

           	Endif
           	   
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
			If cTpDia $ "S,N"
				If fValidValue(aLinha[08]) <= 6 
            		aAdd(aCampos,{'PJ_HRSTRAB',fValidValue(aLinha[08]) + ( 24 - fValidValue(aLinha[07])),'SPJ'})
					aAdd(aCampos,{'PJ_HRSTRA2', SubHoras( aLinha[10] , aLinha[9]),,'SPJ'})
				Else
                	aAdd(aCampos,{'PJ_HRSTRAB',SubHoras( aLinha[8] , aLinha[7]),'SPJ'})
			    	aAdd(aCampos,{'PJ_HRSTRA2',SubHoras( aLinha[10] , aLinha[9]),'SPJ'})
    			EndIf
    		EndIf	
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

/*/
