#INCLUDE "CNTA260.ch"
#include "protheus.ch"
#include "tbiconn.ch"

#DEFINE DEF_SVIGE "05" //Vigente

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    Ё CNTA260  Ё Autor Ё Marcelo Custodio      Ё Data Ё28.07.2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Rotina responsavel pela execucao das medicoes de contratos Ё╠╠
╠╠Ё          Ё do tipo automatico                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CNTA260(cExp01,cExp02,cExp03)                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ cExp01 - Codigo da Empresa                                 Ё╠╠
╠╠Ё          Ё cExp02 - Codigo da Filial                                  Ё╠╠
╠╠Ё          Ё cExp03 - Horario da execicao HH:MM / Intervalo entre as    Ё╠╠
╠╠Ё          Ё          execucoes                                         Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.             Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Main Function CNTA260(cCodEmp,cCodFil,cInterval)
Local lFail := .F.
Local lInterval := .T.
Local cEmpCod	:= ""
Local cFilCod	:= ""
Local lSched 	:= .F. 

PRIVATE lMsErroAuto := .F.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se a rotina e executada atraves de um JOB   Ё
//Ё ou pelo menu                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
If GetRemoteType() == -1//Execucao por JOB

	//Tratamento para verificar os codigos de empresa e filial
	If ValType(cCodEmp) == "A"
		cEmpCod := cCodEmp[1]
		cFilCod := cCodEmp[2]
		lSched  := .T.
	Endif
	
	If !Empty(cEmpCod) .And. !Empty(cFilCod)
		cCodEmp := cEmpCod
		cCodFil := cFilCod
	Endif

	If lSched
		//здддддддддддддддддддддддддд©
		//Ё Executa medicoes         Ё
		//юдддддддддддддддддддддддддды
		RpcSetType ( 3 )
		PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFil MODULO "GCT"
		lFail := CN260Exc(.T.)
		RESET ENVIRONMENT
	Else
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se a rotina e executada entre um intervalo  Ё
		//Ё ou em um horario estabelecido                        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lInterval := (At(":",cInterval)==0)
		
		While !KillApp() .And. !lFail
			If lInterval .Or. (LEFT( Time(), 5 ) == cInterval)
				//здддддддддддддддддддддддддд©
				//Ё Executa medicoes         Ё
				//юдддддддддддддддддддддддддды
				RpcSetType ( 3 )
				PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFil MODULO "GCT"
				lFail := CN260Exc(.T.)
				RESET ENVIRONMENT
			EndIf
			If lInterval
				Sleep(val(cInterval))
			Else
				Sleep(30000)
			EndIf
		EndDo
	EndIf
	
Else//Execucao por Menu
	If Aviso("CNTA260",OemToAnsi(STR0015),{OemToAnsi(STR0017),OemToAnsi(STR0016)}) == 1
		Processa( {|| CN260Exc(.F.) } )
	EndIf
EndIf

Return(.T.)

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    Ё CN260Exc Ё Autor Ё Marcelo Custodio      Ё Data Ё28.07.2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Executa medicoes pendentes para os contratos automaticos   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CN260Exc(lExp01)                                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ lExp01 - Executado pelo job                                Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.             Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function CN260Exc(lJob)
Local nDias    := GetNewPar( "MV_MEDDIAS", 0 )//Parametro que armazena a quantidade de dias de busca
Local lMedPend := (GetNewPar("MV_MEDPEND","1") == "1")//Parametro que informa se a rotina busca por medicoes pendentes
Local aCab     := {}//Cabecalho
Local aItem    := {}//Itens
Local cQuery   := ""
Local cNum     := ""
Local dData    := If(lJob,date(),dDataBase)//Data Atual
Local dDataI   := dData-nDias//Data de inicio
Local cTxLog   := ""//Texto do log
Local cOldMed  := ""
Local lContinua:= .T.
Local lFail    := .F.  
Local lQuery   := .F.
Local nStack 
Local cArqTrb
Local cArqTrb2

//зддддддддддддддддддддддддддддддддддддддд©
//Ё Gera historico                        Ё
//юддддддддддддддддддддддддддддддддддддддды
cTxLog := STR0018+" - "+DTOC(dData)+" - "+time()+CHR(13)+CHR(10)//"Log de execucao das medicoes automaticas"
cTxLog += Replicate("-",128)+CHR(13)+CHR(10)

//зддддддддддддддддддддддддддддддддддддддд©
//Ё Valida se o sistema foi atualizado    Ё
//юддддддддддддддддддддддддддддддддддддддды
lContinua := (CN1->(FieldPos("CN1_MEDAUT")) > 0)

If lContinua
	nTotMed := nTotEnc := 0
	nStack := GetSX8Len()
	
	If lJob
		ConOut(STR0001)//"Verificando mediГУes pendentes"
		ConOut(STR0002 + time())
	Else
		IncProc(STR0001 + " - " + DTOC(dData))
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддд©
	//Ё Filtra parcelas de contratos automaticos Ё
	//Ё pendentes para a data atual              Ё
	//юдддддддддддддддддддддддддддддддддддддддддды
	cArqTrb	:= CriaTrab( nil, .F. )
	cQuery := "SELECT CNF.CNF_COMPET,CNF.CNF_CONTRA,CNF.CNF_REVISA,CNA.CNA_NUMERO,CNF.CNF_PARCEL,CN9.CN9_FILIAL,CN9.CN9_NUMERO FROM " + RetSQLName("CNF") + " CNF, " + RetSQLName("CNA") + " CNA, "+ RetSQLName("CN9") +" CN9, "+ RetSQLName("CN1") +" CN1 WHERE "
	cQuery += "CNF.CNF_FILIAL = '"+ xFilial("CNF") +"' AND "
	cQuery += "CNA.CNA_FILIAL = '"+ xFilial("CNA") +"' AND "
	cQuery += "CN9.CN9_FILIAL = '"+ xFilial("CN9") +"' AND "
	cQuery += "CN1.CN1_FILIAL = '"+ xFilial("CN1") +"' AND "
	cQuery += "CNF.CNF_NUMERO = CNA.CNA_CRONOG AND "
	cQuery += "CNF.CNF_CONTRA = CNA.CNA_CONTRA AND "
	cQuery += "CNF.CNF_REVISA = CNA.CNA_REVISA AND "
	cQuery += "CNF.CNF_CONTRA = CN9.CN9_NUMERO AND "
	cQuery += "CNF.CNF_REVISA = CN9.CN9_REVISA AND "
	cQuery += "CN9.CN9_TPCTO  = CN1.CN1_CODIGO AND "
	cQuery += "CN1.CN1_MEDAUT = '1' AND "
	cQuery += "CN9.CN9_SITUAC = '"+ DEF_SVIGE +"' AND "
	cQuery += "CNF.CNF_PRUMED >= '"+ DTOS(dDataI) +"' AND "
	cQuery += "CNF.CNF_PRUMED <= '"+ DTOS(dData) +"' AND "
	cQuery += "CNF.CNF_SALDO  > 0 AND "
	cQuery += "CNA.CNA_SALDO  > 0 AND "
	cQuery += "CNF.D_E_L_E_T_ = ' ' AND "
	cQuery += "CNA.D_E_L_E_T_ = ' ' AND "
	cQuery += "CN1.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )

	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .T., .T. )
    	
	While !(cArqTrb)->(Eof())
		DbSelectArea("CN9")
		DbSetOrder(1)
		CN9->(dbSeek(xFilial("CN9")+(cArqTrb)->CN9_NUMERO+"ZZZ",.T.))
		CN9->(dbSkip(-1))
		If AllTrim(CN9->CN9_SITUAC) == '09'
			(cArqTrb)->(DbSkip())
			Loop
		EndIf
		
		//Valida se mediГao jА foi gerada
		BeginSQL Alias "CNDTMP"
			SELECT CND.CND_NUMMED
			FROM 	%Table:CND% CND
			WHERE	CND.CND_FILIAL = %xFilial:CND% AND CND.CND_CONTRA = %Exp:(cArqTrb)->CN9_NUMERO% AND CND.CND_NUMERO = %Exp:(cArqTrb)->CNA_NUMERO% AND
					CND.CND_PARCEL = %Exp:(cArqTrb)->CNF_PARCEL% AND CND.%NotDel%
		EndSQL
		
		If !CNDTMP->(EOF())
			CNDTMP->(dbCloseArea())	
			(cArqTrb)->(dbSkip())
			Loop
		EndIf
		
		CNDTMP->(dbCloseArea())
					
		lContinua := .T.  
		lQuery    := .T.
		
		aCab := {}
		cNum := CriaVar("CND_NUMMED")
		aAdd(aCab,{"CND_CONTRA",(cArqTrb)->CNF_CONTRA,NIL})
		aAdd(aCab,{"CND_REVISA",(cArqTrb)->CNF_REVISA,NIL})
		aAdd(aCab,{"CND_COMPET",(cArqTrb)->CNF_COMPET,NIL})
		aAdd(aCab,{"CND_NUMERO",(cArqTrb)->CNA_NUMERO,NIL})
		aAdd(aCab,{"CND_NUMMED",cNum,NIL})
		If !Empty(CND->( FieldPos( "CND_PARCEL" ) ))
			aAdd(aCab,{"CND_PARCEL",(cArqTrb)->CNF_PARCEL,NIL})
		EndIf
		
		If lJob
			ConOut(STR0003 + " - " + aCab[5,2])
			ConOut(STR0004 + " - " + (cArqTrb)->CNF_CONTRA)
			ConOut(STR0005 + " - " + (cArqTrb)->CNA_NUMERO)
			ConOut(STR0006 + " - " + aCab[3,2])
		Else
			IncProc(STR0003 + " - " + aCab[5,2])
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Executa rotina automatica para gerar as medicoes Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды
		CNTA120(aCab,aItem,3,.F.)
		If !lMsErroAuto
			cTxLog += STR0019+" - "+aCab[5,2]+CHR(13)+CHR(10)//"Medicao gerada com sucesso"
			cTxLog += STR0004+" - "+(cArqTrb)->CNF_CONTRA+CHR(13)+CHR(10)
			cTxLog += STR0022+" - "+(cArqTrb)->CN9_FILIAL+CHR(13)+CHR(10)			
			cTxLog += STR0005+" - "+(cArqTrb)->CNA_NUMERO+CHR(13)+CHR(10)
			cTxLog += STR0006+" - "+aCab[3,2]+CHR(13)+CHR(10)
			If lJob
				ConOut(STR0007+aCab[5,2]+STR0008)
			EndIf
			nTotMed++
		Else
	  		cOldMed := aCab[5,2]
			If lMedPend
				//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Quando houver erro na inclusao pesquisa medicoes  Ё
				//Ё verificando se existe algum registro nao encerradoЁ
				//юддддддддддддддддддддддддддддддддддддддддддддддддддды		
				cArqTrb2	:= CriaTrab( nil, .F. )
				cQuery := "SELECT CND.CND_NUMMED,CND.CND_COMPET,CND.CND_NUMERO FROM "+ RetSQLName("CND") +" CND WHERE "
				cQuery += "CND.CND_FILIAL = '"+ xFilial("CND") +"' AND "
				cQuery += "CND.CND_CONTRA = '"+ (cArqTrb)->CNF_CONTRA +"' AND "
				cQuery += "CND.CND_REVISA = '"+ (cArqTrb)->CNF_REVISA +"' AND "
				cQuery += "CND.CND_COMPET = '"+ (cArqTrb)->CNF_COMPET +"' AND "
				cQuery += "CND.CND_DTFIM  = '        ' AND "
				cQuery += "CND.D_E_L_E_T_ = ' '"
				
				cQuery := ChangeQuery( cQuery )
				
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb2, .T., .T. )
				
				If !(cArqTrb2)->(Eof())				
					//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Substitui medicao para encerramento               Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддды
					aCab[3,2] := (cArqTrb2)->CND_COMPET
					aCab[4,2] := (cArqTrb2)->CND_NUMERO
					aCab[5,2] := (cArqTrb2)->CND_NUMMED
					lContinua := .T.
					lMsErroAuto:= .F.
				Else
					lContinua := .F.
				EndIf
				
				(cArqTrb2)->(dbCloseArea())
			Else
				lContinua := .F.
			EndIf
			                           
			//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Gera log de execucao                              Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддды
			cTxLog += STR0009+" - "+cOldMed+CHR(13)+CHR(10)
			If lContinua
				cTxLog += STR0021+" - "+aCab[5,2]+CHR(13)+CHR(10)
			EndIf
			cTxLog += STR0004+" - "+(cArqTrb)->CNF_CONTRA+CHR(13)+CHR(10)
			cTxLog += STR0022+" - "+(cArqTrb)->CN9_FILIAL+CHR(13)+CHR(10)			
			cTxLog += STR0005+" - "+(cArqTrb)->CNA_NUMERO+CHR(13)+CHR(10)
			cTxLog += STR0006+" - "+aCab[3,2]+CHR(13)+CHR(10)
			If !lContinua
				cTxLog += Replicate("-",128)+CHR(13)+CHR(10)
			EndIf

			If lJob
				ConOut(STR0009 + aCab[5,2])
			EndIf

			//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorna controle de numeracao                     Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддды
			While GetSX8Len() > nStack
				RollBackSX8()
			EndDo
		EndIf
		
		If lContinua
			If lJob
				ConOut(STR0010 + aCab[5,2])
			Else
				IncProc(STR0010 + aCab[5,2])
			EndIf
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Executa rotina automatica para encerrar as medicoes Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
			CNTA120(aCab,aItem,6,.F.)
			If !lMsErroAuto
				cTxLog += STR0020+CHR(13)+CHR(10)//"Medicao encerrada com sucesso"
				cTxLog += Replicate("-",128)+CHR(13)+CHR(10)
				If lJob
					ConOut(STR0007+aCab[5,2]+STR0011)
				EndIf
				nTotEnc++
			Else
				cTxLog += STR0012+CHR(13)+CHR(10)
				cTxLog += Replicate("-",128)+CHR(13)+CHR(10)
				If lJob
					ConOut(STR0012+aCab[5,2])
				EndIf
			EndIf
		EndIf
		
		(cArqTrb)->(dbSkip())
	EndDo
	
	(cArqTrb)->(dbCloseArea())
	
	If lJob
		ConOut(STR0013 + time())
	EndIf
	cTxLog += STR0013 + time()
Else
	If lJob
		ConOut(STR0014)
	Else
		Aviso("CNTA260",STR0014,{"Ok"})
	EndIf
	lFail := .T.
	cTxLog += STR0014
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa ponto de entrada apos a gravacao da mediГЦo automАtica   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("CNT260GRV")
	ExecBlock("CNT260GRV",.F.,.F.)
EndIf

If lQuery
	//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Executa gravacao do arquivo de historico          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддды
	MemoWrite(Criatrab(,.f.)+".LOG",cTxLog)
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Emite alerta com o log do processamento           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддды
	MEnviaMail("041",{cTxLog})
EndIf

Return lFail
