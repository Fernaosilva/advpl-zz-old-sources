#Include 'Protheus.ch'  
#INCLUDE "PCOA301.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออัอออออออออออออออออออออออออหออออัออออออออปฑฑ
ฑฑบPrograma  ณPCOA301       บAutorณJose Domingos Caldana Jr บDataณ22/05/13บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออฯอออออออออออออออออออออออออสออออฯออออออออนฑฑ
ฑฑบDesc.     ณ Reprocessamento de Saldos dos Cubos - MultiThreads         บฑฑ
ฑฑบ          ณ Rotina inicial com tela de parametros                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PCOA301()

Local nThread   	:= SuperGetMv("MV_PCOTHRD",.T.,2)
Local cFunction		:= "PCOA301"
Local cPerg			:= "PCA300"
Local cTitle		:= STR0002 //"Reprocessamento dos Saldos - (Multi-Threads)"
Local cDescription	:= STR0015+STR0016+AllTrim(STR(nThread))+STR0017+STR0018
						//" Este programa tem como objetivo reprocessar os saldos dos cubos de um "
                        //" determinado perํodo. Neste reprocessamento serใo utilizados at้ "
                        //" processos simultโneos. Para alterar a quantidade de processos simultโneos"
                        //" consulte o parโmetro MV_PCOTHRD. "
Local oTProces
Local bProcess		:= { |oSelf| PCOA301EXE(oSelf) }
Local cChave

DbSelectArea("AL1")
cChave := AllTrim(SM0->M0_CODIGO)+"_"+StrTran(AllTrim(xFilial("AL1"))," ","_")

If !LockByName("PCOA300"+cChave,.F.,.F.)
	Help(" ",1,"PCOA301US",,STR0001,1,0) //"Outro usuario estแ usando a rotina "
	Return
EndIf

oTProces := TNewProcess():New( cFunction, cTitle, bProcess, cDescription, cPerg, /*aInfoCustom*/,/*[lPanelAux]*/,/*[nSizePanelAux]*/,/*[cDescriAux]*/,/*[lViewExecute]*/,.T./*[lOneMeter]*/)

UnLockByName("PCOA300"+cChave,.F.,.F.)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออัอออออออออออออออออออออออออหออออัออออออออปฑฑ
ฑฑบPrograma  ณPCOA301EXE    บAutorณJose Domingos Caldana Jr บDataณ22/05/13บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออฯอออออออออออออออออออออออออสออออฯออออออออนฑฑ
ฑฑบDescriao ณReprocessamento de Saldos dos Cubos - MultiThreads          บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑบRetorno   ณ                                                            บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑบParametrosณParametros do array a Rotina:                               บฑฑ
ฑฑบ          ณ1. Objeto da Tela para manipular barra de progressใo        บฑฑ
ฑฑบ          ณ2. Indica se a rotina foi chamada por outra, por isso nใo   บฑฑ
ฑฑบ          ณ   manipula barra de prograssใo                             บฑฑ
ฑฑบ          ณ3. Parametros de execu็ใo                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PCOA301EXE(oTProces,lAuto,aConfig)

Local nThread		:= SuperGetMv("MV_PCOTHRD",.T.,2)
Local aNivel		:= {}
Local iX			:= 0
Local nZ			:= 0
Local nX			:= 0
Local aTmpDim		:= {}
Local lRet			:= .T.
Local nQtdCub		:= 0
Local dDataIni		:= ctod("  /  /  ")
Local dDataFim		:= ctod("  /  /  ")
Local cExec			:= ""
Local lExit			:= .F.
Local nKilled		:= 0
Local nHdl			:= 0
Local cMsgComp		:= ""
Local aNivelAux		:= {}
Local cChave		:= ""
Local cTpSld		:= ""
Private oGrid		:= Nil
Default lAuto		:= .F.
Default aConfig		:= {,,,,}

If nThread < 2 .Or. nThread > 30
	Help(" ",1,"PCOA301TRD",,STR0020,1,0) //"Quantidade de Thread nใo permitida."
	Return
EndIf 

If !lAuto
	aConfig[1] := MV_PAR01
	aConfig[2] := MV_PAR02
	aConfig[3] := MV_PAR03
	aConfig[4] := MV_PAR04
	aConfig[5] := IIF(MV_PAR05 == 2,"( '"+AllTrim(MV_PAR06)+"' )","")
EndIf

//saldos mensais para reprocessamento devem sempre considerar mes cheio
dDataIni := FirstDay(aConfig[3])
dDataFim := LastDay(aConfig[4])

If Len(aConfig) < 5
	cTpSld := ""
Else
	cTpSld := aConfig[5]
EndIf

//se a procedure XFILIAL nao existir no banco e nem os campos
//AKS ou AKT_NIV01.......NIV06/AKT_TPSALD nao executa por procedure
//rodando o reprocessamento padrao
//desvio para INFORMIX nao executar procedure dinamica
//reprocessar pela rotina do padrao
If !(Alltrim(Upper(TcGetDb())) == "INFORMIX")
	If AKT->(FieldPos("AKT_TPSALD")) == 0 .OR. ;
		AKT->(FieldPos("AKT_NIV01")) == 0 .OR. ;
		AKT->(FieldPos("AKT_NIV02")) == 0 .OR. ;
		AKT->(FieldPos("AKT_NIV03")) == 0 .OR. ;
		AKT->(FieldPos("AKT_NIV04")) == 0 .OR. ;
		AKT->(FieldPos("AKT_NIV05")) == 0 .OR. ;
		AKT->(FieldPos("AKT_NIV06")) == 0 .OR. ;
		AKS->(FieldPos("AKS_TPSALD")) == 0 .OR. ;
		AKS->(FieldPos("AKS_NIV01")) == 0 .OR. ;
		AKS->(FieldPos("AKS_NIV02")) == 0 .OR. ;
		AKS->(FieldPos("AKS_NIV03")) == 0 .OR. ;
		AKS->(FieldPos("AKS_NIV04")) == 0 .OR. ;
		AKS->(FieldPos("AKS_NIV05")) == 0 .OR. ;
		AKS->(FieldPos("AKS_NIV06")) == 0
		lRet := .F.
	EndIf
EndIf

If lRet
	
	aTmpDim := {}
	dbSelectArea("AL1")
	dbSeek(xFilial("AL1")+aConfig[1],.T.)
	While AL1->( ! Eof() .And. AL1_FILIAL+AL1_CONFIG <= xFilial("AL1")+aConfig[2] )
		aNivel := PcoGeraSup(AL1->AL1_CONFIG,aTmpDim)
		AADD(aNivelAux, {AL1->AL1_CONFIG, aClone(aNivel)})
		AL1->(dbSkip())
	EndDo

	cChave 	:= AllTrim(SM0->M0_CODIGO)+"_"+StrTran(AllTrim(xFilial("AL1"))," ","_") 
	nQtdCub	:= Len(aNivelAux)
	nThread	:= IIF(nThread > nQtdCub, nQtdCub, nThread) //Configura a quantidade de threads considerando a quantidade de cubos

	If !lAuto
		oTProces:SetRegua1(nQtdCub+1)
	EndIf

	nCount := 0
	Do While !LockByName("PCOA301_"+AllTrim(STR(SM0->(RECNO()))),.T.,.T.,.T.)
		AvisoTimer(STR0021 /*"Aten็ใo"*/ ,STR0022 /*" Aguardando abertura da Thread para Atualiza็ใo de Saldos."*/,{"Ok"},,;
						STR0023 /*"Reprocessamento em Uso"*/,,"PCOLOCK",5000)
		nCount++
		If nCount > 20
			Alert( STR0024 /*"Abandonando processo de reprocessamento de Saldos. Atualizar Saldo dos Cubos Novamente."*/ )
			Return
		EndIf
	EndDo
	
	UnLockByName( "PCOA301_"+AllTrim(STR(SM0->(RECNO()))), .F., .F. )
	oGrid := FWIPCWait():New("PCOA301_"+AllTrim(STR(SM0->(RECNO()))),10000)
	oGrid:SetThreads(nThread)
	oGrid:SetEnvironment(cEmpAnt,cFilAnt)
	oGrid:Start("PCOA301SLD")
	Sleep(2000)//Aguarda 2 seg para abertura da thread para nใo concorrer na cria็ใo das procedures.

	For nX := 1 To nQtdCub
		If !lAuto
			oTProces:IncRegua1(STR0009) //"Iniciando reprocessamento de saldo..."
		EndIf
		aNivel	:= aClone(aNivelAux[nX,2])
		lRet 	:= oGrid:Go(STR0010,{aNivelAux[nX,1],dDataIni,dDataFim,aNivel,cChave,cTpSld}) //"Chamando reprocessamento de saldos"
		If !lRet
			Exit
		EndIf
		Sleep(2000)//Aguarda 2 seg para abertura da thread para nใo concorrer na cria็ใo das procedures.
	Next nX

	If !lAuto
		oTProces:IncRegua1(STR0003) //"Aguardando reprocessamento de saldos..."
	EndIf

	Sleep(2500*nThread)//Aguarda todas as threads abrirem para tentar fechar

	While !lExit
		nKilled := 0
		For nZ := 1 To nQtdCub
			nHdl := FOpen("PCOA301_"+cChave+"_CB_"+aNivelAux[nZ,1], 16) 
			If nHdl >= 0
				cMsgComp += FReadStr(nHdl,100)+CRLF
				oGrid:RemoveThread(.T.)
				nKilled += 1
				FClose(nHdl)
				FErase("PCOA301_"+cChave+"_CB_"+aNivelAux[nZ,1])
			Else
				nHdl := FCreate("PCOA301_"+cChave+"_CB_"+aNivelAux[nZ,1], 16) 
				If nHdl >= 0
					oGrid:RemoveThread(.T.)
					nKilled += 1
					FClose(nHdl)
					FErase("PCOA301_"+cChave+"_CB_"+aNivelAux[nZ,1])
				EndIf
			Endif
		Next nZ

		If nKilled == nQtdCub
			Exit
		EndIf
		Sleep(3000) //Verifica a cada 3 segundos se as threads finalizaram
	EndDo

	For nZ := 1 to Len(aNivelAux)
		aNivel := aClone(aNivelAux[nZ,2])
		For iX := 1 to Len(aNivel)     // tabelas com as superiores
			If TcCanOpen(aNivel[iX][2])
				If !TcDelFile(aNivel[iX][2])
					Help(" ",1,"P301EXTB",,STR0004+aNivel[iX][2]+STR0006,1,0) //"Erro na exclusao da Tabela: "/". Excluir manualmente."
				Endif
			EndIf
		Next iX
		For iX := 1 to Len(aNivel)
			If aNivel[iX,3] <> Nil .and. TCSPExist(aNivel[iX,3])
				cExec := "DROP PROCEDURE "+aNivel[iX,3]
				If TcSqlExec(cExec) <> 0
					Help(" ",1,"P301EXPR",,STR0005+aNivel[iX,3]+STR0006,1,0) //"Erro na exclusao da Procedure: "/". Excluir manualmente."
				Endif
			EndIf
		Next iX
	Next nZ

EndIf

Aviso(IIf(lRet,STR0007,STR0008),cMsgComp, {"Ok"})

oGrid:RemoveThread(.T.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPCOA301SLD บAutor  ณMicrosiga           บ Data ณ  04/25/13   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Rotina executado em MultiThread para reprocessamento       บฑฑ
ฑฑบ          ณ  os saldo do Cubo                                           บฑฑ  
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PCOA301SLD(cParm,aParam)

Local lRet 		:= .F.
Local cCubo		:= aParam[1]  
Local dDataIni	:= aParam[2] 
Local dDataFim	:= aParam[3]
Local aNivel 	:= aParam[4]
Local cChave	:= aParam[5]
Local cTpSld	:= aParam[6]
Local nHdl 
Local cStart	:= ""
Local cEnd      := ""

If !FindFunction('P300CALLPROC')
	Conout(STR0019) //"Programa PCOA300 desatualizado. Atualize-o e execute o reprocessamento novamente."
	Return .F.
EndIf

nHdl := FCreate("PCOA301_"+cChave+"_CB_"+cCubo, 16) 

If nHdl >= 0
	cStart := DTOC(Date())+" "+Time()
	Conout( "PCOA301 -> "+STR0011+cChave+" "+STR0014+AllTrim(Str(ThreadID()))+" STARTED ["+cStart+"] "+STR0012+cCubo+STR0013+DTOC(dDataIni)+" a "+DTOC(dDataFIm) ) //"Filial: " //" Thread: "//"Cubo: " "/" Periodo 
	fWrite(nHdl, UPPER(STR0012)+cCubo+" STARTED ["+cStart+"]")
	dbSelectArea("AL1")
	AL1->(dbSetOrder(1))
	If AL1->(dbSeek(xFilial("AL1")+cCubo))
		//Verifica se a estrutura do cubo existe	
		dbSelectArea("AKW") 
		AKW->(dbSetOrder(1))
		If AKW->(dbSeek(xFilial("AKW")+cCubo))
		    //Verifica se o cubo estแ liberado
			If AL1->(dbRLock())							
				PcoCubeStatus("2")	//Bloquear o cubo com RecLock() para ninguem atualiza-lo durante o processamento			
				If P300CallProc(aNivel,dDataIni,dDataFim,cTpSld)					
					lRet := .T.
				EndIf
				
				dbSelectArea("AL1")
				//libera o lock do registro referente ao cubo gerencial
		   		PcoCubeStatus("1")		
				AL1->(dbRUnlock())	
							
			EndIf
		EndIf
	EndIf	
	
	cEnd := DTOC(Date())+" "+Time()
	
	If lRet		
		Conout("PCOA301 -> "+STR0011+cChave+" "+STR0014+AllTrim(Str(ThreadID()))+" END   ["+cEnd+"] "+STR0012+cCubo+" OK") //"Filial: " //" Thread: "//"Cubo: "
		fWrite(nHdl," END ["+cEnd+"] - OK")
	Else
		Conout("PCOA301 -> "+STR0011+cChave+" "+STR0014+AllTrim(Str(ThreadID()))+" END   ["+cEnd+"] "+STR0012+cCubo+" FAILED") //"Filial: " //" Thread: "//"Cubo: "
    	fWrite(nHdl," END ["+cEnd+"] - FAILED")
    EndIf
    
	FClose(nHdl)

EndIf
	
Return lRet
