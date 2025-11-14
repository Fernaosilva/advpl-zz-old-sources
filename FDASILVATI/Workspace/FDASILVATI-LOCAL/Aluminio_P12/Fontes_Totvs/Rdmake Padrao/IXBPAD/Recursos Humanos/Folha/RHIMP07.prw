#INCLUDE "fileio.ch"
#INCLUDE "protheus.ch"
#INCLUDE "folder.ch"
#INCLUDE "tbiconn.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRHIMP07Turno    บAutor  ณRafael Luis da Silvaบ Data ณ 23/02/2010 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao dos turnos para a tabela   บฑฑ
ฑฑบ          ณTabela SR6.                                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName - Nome do Arquivo 		 				                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ27/12/2013         Daniel .A.Braga    Adicionando AllTrim nos campo de Filial ฑฑ
ฑฑ                                                                              ฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ15/06/14 3ณ Luis Trombini	   ณ  		ณ Ajuste eSocial						ฑฑ
ฑฑ11/08/2015ณ Luํs Trombini    ณ TTBOQP ณ Nova carga dos fontes de integra็ใo  	ฑฑ
ฑฑ          ณ                  ณ        ณ Logix Protheus.						ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER Function RHIMP07Turno(fName)
Local cBuffer       := ""
Local lIncluiu 		:= .F.
Local nPosIni       := 0
Local nPosFim       := 0
Local nPosFimFilial := 0
Local nCount        := 0
Local nlidos        := 0
Local Normal		:= 0
Local Descanso		:= 0
Local lEmpresaArq   := ""
Local lFilialArq    := ""
Local lEmpOrigem    := "00"
Local lFilialOrigem := "00"
Local cR6_turno 	:= ""
Local cDescErro		:= ""
Local cCompMes  	:= ""

Private aErro    	:= {}

nCount := U_RIM01Line(fName)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Numero de registros a importar                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(nCount)

FT_FUSE(fName)
FT_FGOTOP()

lExiste:= .T.
While !FT_FEOF()
	cBuffer := FT_FREADLN()
	
	nPosFimFilial := At("|", cBuffer)
	lEmpresaArq      := Substr(cBuffer, 1, nPosFimFilial - 1)
	
	nPosIni := nPosFimFilial
	cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	nPosFim := At("|", cBuffer)
	
	lFilialArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	If Empty(lFilialArq)
		lFilialArq := "  "
	EndIf
	
	
	If lEmpresaArq <> lEmpOrigem .OR. lFilialArq <> lFilialOrigem
		lExiste:= .F.
		dbSelectArea("SM0")
		dbGoTop()
		
		RpcClearEnv()
		OpenSm0Excl()
		While !Eof()
			lEmpresa:= SM0->M0_CODIGO
			lFilial := SM0->M0_CODFIL
			
			If lEmpresa =  lEmpresaArq .AND. (Empty(lFilialArq) .OR. allTrim(lFilialArq) = allTrim(lFilial))
				lExiste = .T.
				SM0->(dbSkip())
				EXIT
			EndIf
			SM0->(dbSkip())
		EndDo
		If lExiste == .T.
			RpcSetType(3)
			PREPARE ENVIRONMENT EMPRESA (lEmpresa) FILIAL (lFilial) MODULO "GPE" USER "ADMIN" FUNNAME "GPEA080"
			CHKFILE("SR6")
			CHKFILE("SRJ")
			CHKFILE("RCC")
			cCompMes := GETMV("MV_COMPMES")
			If cCompMes == "S"
				If !CompMes(@Normal,@Descanso,MesAno(dDataBase))
					Normal 	 := 0
					Descanso := 0
				EndIf
			EndIf
		Else
			lIncluiu := .F.
			cDescErro := "Turnos cujo c๓digo da empresa igual a " + AllTrim(lEmpresaArq)+'/'+ AllTrim(lFilialArq)+" nใo foram importados."
			//U_RIM01ERR(cDescErro)
			aAdd(aErro,cDescErro)
		EndIf
	EndIf
	
	If lExiste == .T.
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Incrementa a regua                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nlidos += 1
		lIncluiu := .T.
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		cR6_turno  := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
		
		DbSelectArea("SR6")
		DbSetOrder(1)
		
		If 	!DbSeek(lFilialArq + cR6_turno + Space(TamSX3("R6_TURNO")[1] - Len(cR6_turno)))
			RecLock("SR6", .T.)
			
			If 1 == nPosFimFilial
				R6_FILIAL := ""
			Else
				R6_FILIAL := lFilialArq
			EndIf
			
			If (nPosIni + 1) == nPosFim
				R6_TURNO  := ""
			Else
				R6_TURNO    := cR6_turno
			EndIf
		Else
			RecLock("SR6", .F.)
		EndIf
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		If (nPosIni + 1) == nPosFim
			R6_DESC := ""
		Else
			R6_DESC := Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1))
		EndIf
		
		If Normal <= 0
		
			nPosIni := At("|", cBuffer)
			cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
			nPosFim := At("|", cBuffer)
			
			If (nPosIni + 1) == nPosFim
				R6_HRNORMA := 0
			Else
				R6_HRNORMA := Val(Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1)))
			EndIf
		EndIf

		//------------------------Tipo de Jornada-----------------------//
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		If (nPosIni + 1) == nPosFim
			R6_TPJORN:= ""
		Else
			R6_TPJORN := Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1))
		EndIf
		
		//------------------------Descri็ใo Tipo de Jornada-----------------------//
		
		nPosIni := At("|", cBuffer)
		cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
		nPosFim := At("|", cBuffer)
		
		If (nPosIni + 1) == nPosFim
			R6_DTPJOR:= ""
		Else
			R6_DTPJOR := Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1))
		EndIf
			
		MSUnLock()
		IncProc()
	EndIf
	
	If ((lEmpOrigem <> lEmpresaArq) .OR. (lFilialOrigem <> lFilialArq))  .AND. lIncluiu == .F.
		cDescErro := "Turnos cujo c๓digo da empresa/filial igual a " + alltrim(lEmpresaArq)+'/'+alltrim(lFilialArq)+" nใo foram importados."
		//U_RIM01ERR(cDescErro)
		aAdd(aErro,cDescErro)
	EndIf
	
	FT_FSKIP()
	
	lEmpOrigem := lEmpresaArq
	lFilialOrigem  := lFilialArq
EndDo

U_RIM01ERA(aErro)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Libera o arquivo                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FT_FUSE()
Return