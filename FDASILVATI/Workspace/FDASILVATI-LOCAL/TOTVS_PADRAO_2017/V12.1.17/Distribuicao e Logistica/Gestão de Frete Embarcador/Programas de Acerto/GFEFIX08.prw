#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.ch"
#Include "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"

/*-------------------------------------------------------------------                                                                            
{Protheus.doc} GFEFIX08
Acerto do código dos emitentes para a numeração própria

@author Equipe Frete Embarcador
@since 27/01/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEFIX08()
	Local cMsg := ""
	Local aAreaGU3
	Local lExec := .T.
	Local cMV_EMITMP := SuperGetMv("MV_EMITMP",.F.,"0")
	Local cMV_ERPGFE := GetMv("MV_ERPGFE")
	
	If cMV_ERPGFE != '2'
		MsgInfo("ERP integrado não é Protheus!","INFO")
		lExec := .F.
	EndIf
	
	If cMV_EMITMP == "0"
		MsgInfo("O parâmetro MV_EMITMP (Numeração Própria) deve estar igual a '1=Numeração Própria'!","INFO")
		lExec := .F.
	EndIf
	
	If lExec
		aAreaGU3 := GU3->(GetArea())
		
		dbSelectArea("GU3")
		GU3->(dbSetOrder(1))
		GU3->(dbGoTop())
		If GU3->( FieldPos("GU3_CDERP") ) == 0
			lExec := .F.
		EndIf
	
		If !lExec
			MsgInfo("Não é possível utilizar Código do Emitente com Númeração própria. (MV_EMITMP). Execute o compatibilizador GFE11I19","INFO")
		EndIf
		
		RestArea(aAreaGU3)
	EndIf
	
	If lExec
		If MsgYesNo("É de EXTREMA IMPORTÂNCIA que seja feito um Backup (Cópia) da Base antes de executar o programa de acerto GFEFIX08!"+CRLF+CRLF+" Confirmar operação?","ATENÇÃO")
			MsgRun("Aguarde Processando...","Processando",{||AtuEmit(), DlpAtu(),VarGu3(),IntSA(),IntGw0(),AtuCDDEST()})
			//AtuEmit()  //Atualiza cadastro dos emitentes ainda não integrados, exclui os emitentes que não existem no protheus
			//DlpAtu()   //Função - Duplica e Atualiza Emitentes
			//VarGu3()   //Função que varre a tabela GU3
			//IntSA()    //Realiza integração de SA1/SA2 com o GFE
			//IntGw0()   //Criar os registros correspndentes ao “de-para” de Filial e Emitente na tabela GW0
			//AtuCDDEST()//atualiza o código dos destinatários dos documentos de carga com a nota de saída do protheus
		
			GFEUFIXATU("GFEFIX08")
			MsgInfo("Operação Concluída!","INFO")
		EndIf
	EndIf	
Return()

//Atualiza Emitentes relacionados aos protheus, removendo os que não houverem ligação
Static Function AtuEmit()
	Local cQuery
	Local cAliTmp := GetNextAlias()
	Local aDelete := {}
	Local nCount  := 0
	Local oModel
	
	cQuery := "	SELECT GU3_FILIAL, GU3_CDEMIT,"
	cQuery += "		   COALESCE(( SELECT DISTINCT 1 FROM " + RetSQLName("SA4") + " SA4 WHERE SA4.A4_CGC = GU3_IDFED AND GU3_NATUR = 'J' AND SA4.D_E_L_E_T_ = '' ),2) GU3_TRANSP,"
	cQuery += "        COALESCE(( SELECT DISTINCT 1 FROM " + RetSQLName("SA4") + " SA4 WHERE SA4.A4_CGC = GU3_IDFED AND GU3_NATUR = 'F' AND SA4.D_E_L_E_T_ = '' ),2) GU3_AUTON,"
	cQuery += "        COALESCE(( SELECT DISTINCT 1 FROM " + RetSQLName("SA1") + " SA1 WHERE SA1.A1_CGC = GU3_IDFED AND SA1.D_E_L_E_T_ = '' ),2) GU3_CLIEN,"
	cQuery += "        COALESCE(( SELECT DISTINCT 1 FROM " + RetSQLName("SA2") + " SA2 WHERE SA2.A2_CGC = GU3_IDFED AND SA2.D_E_L_E_T_ = '' ),2) GU3_FORN"
	cQuery += "	 FROM " + RetSQLName("GU3") + " GU3"
	cQuery += "	WHERE GU3.D_E_L_E_T_ = '' "
	cQuery += "   AND GU3.GU3_IDFED != ''"
	cQuery += "   AND GU3.GU3_CDERP  = ''"
	cQuery += "   AND GU3.GU3_CDCERP = ''"
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliTmp,.T.,.T.)
	
	dbSelectArea("GU3")
	GU3->(dbSetOrder(1))
	
	(cAliTmp)->(dbGoTop())
	While (cAliTmp)->(!Eof())
		If GU3->(dbSeek((cAliTmp)->GU3_FILIAL+(cAliTmp)->GU3_CDEMIT))
			RecLock("GU3",.F.)
				GU3->GU3_TRANSP := cValToChar((cAliTmp)->GU3_TRANSP)
				GU3->GU3_AUTON 	:= cValToChar((cAliTmp)->GU3_AUTON)
				GU3->GU3_CLIEN 	:= cValToChar((cAliTmp)->GU3_CLIEN)
				GU3->GU3_FORN 	:= cValToChar((cAliTmp)->GU3_FORN)
				GU3->GU3_EMFIL	:= A030CLIFIL(GU3->GU3_IDFED)
			GU3->( MsUnlock() )
			
			If GU3->GU3_TRANSP == "2" .And. GU3->GU3_AUTON == "2" .And. ;
			   GU3->GU3_CLIEN == "2"  .And. GU3->GU3_FORN == "2" .And. ;
			   GU3->GU3_EMFIL == "2"
				aAdd(aDelete, {GU3->GU3_FILIAL,GU3->GU3_CDEMIT})
			EndIf	
		EndIf
		
		(cAliTmp)->(dbSkip())
	EndDo
	
	(cAliTmp)->(dbCloseArea())
	
	If Len(aDelete) > 0
		dbSelectArea("GU3")
		GU3->(dbSetOrder(1))
	
		For nCount := 1 To Len(aDelete)
			If GU3->( dbSeek(aDelete[nCount][1]+aDelete[nCount][2]) )
				oModel := FWLoadModel("GFEA015")
				oModel:SetOperation( MODEL_OPERATION_DELETE )
				
				// Tenta excluir o emitente no GFE
				If oModel:Activate()
		    		If oModel:VldData()
		    			oModel:CommitData()
		    		EndIf
		    	EndIf
		    	
		    	oModel:DeActivate()
		    	oModel:Destroy()
		    	
		    	FreeObj(oModel)
	    	EndIf 
		Next nCount
	EndIf
Return

Static Function DlpAtu()

	//**************************************************
	//****** Função - Duplica e Atualiza Emitentes *****
	//**************************************************/
	
	//a.	Percorrer todos os Emitentes de Transporte (GU3) da base de dados que sejam simultaneamente 
	//FORNECEDOR e CLIENTE (GU3_FORN == “1=SIM” .AND. GU3_CLIEN == “1=SIM”) e realizar as seguintes ações:
	//1.	Atribuir GU3_CLIEN == “2=NAO”
	//2.	Duplicar o registro, atribuir o código (GU3_CDEMIT) usando a função GETSXENUM e GU3_CLIEN == “1=SIM”
	
	Local cQuery := ''
	Local cNewCdEmit := ''
	Local cObs := ''
	Local aAreaGU3
	Local cAliGU31 := GetNextAlias()
	Local aAreaSAX
	Local nNexist := 0
	Local oModelGU3
	
	//Carrega as tabelas para uso da função Posicione
	dbSelectarea("SA1")
	dbSelectarea("SA2")
	dbSelectarea("SA4")
	
	//Selecionando os registros que são simultaneamente FORNECEDOR e CLIENTE
	cQuery := "SELECT GU3_CDEMIT, GU3_NMEMIT, GU3_NMFAN, GU3_NMABRV, GU3_NATUR, GU3_CDGREM, "
	cQuery += "GU3_DTNASC, GU3_DTIMPL, GU3_ORIGEM, GU3_SIT, GU3_EMFIL, GU3_TRANSP, '1', '2', GU3_AUTON, "
	cQuery += "GU3_ENDER, GU3_COMPL, GU3_BAIRRO, GU3_CEP, GU3_NRCID, GU3_IDFED, GU3_TPTRIB, GU3_CONICM, GU3_IE, "
	cQuery += "GU3_ORGEXP, GU3_IM, GU3_CXPOS, GU3_EMAIL, GU3_CONISS, GU3_FONE1, GU3_RAMAL1, GU3_FONE2, GU3_RAMAL2, "
	cQuery += "GU3_FAX, GU3_RAMALF, GU3_WSITE, GU3_MVTERC, GU3_CATTRP, GU3_MODAL, GU3_FRCOMB, GU3_ANTT, GU3_INSS, "
	cQuery += "GU3_NRDEP, GU3_CDEMFT, GU3_MAXDOC, GU3_AGRDOC, GU3_ACOCO, GU3_PFCALC, GU3_PFFIL, GU3_PFUF, GU3_PFCLAS, "
	cQuery += "GU3_PFTPFR, GU3_PFNORM, GU3_PFCPVL, GU3_PFCPIC, GU3_PFDEV, GU3_PFREDE, GU3_PFREEN, GU3_PFSERV, "
	cQuery += "GU3_ENTOBR, GU3_CALCVC, GU3_PRAZO, GU3_ACAOVC, GU3_TPFREQ, GU3_DBAS1, GU3_DBAS2, GU3_DBAS3, GU3_DBAS4, "
	cQuery += "GU3_DBAS5, GU3_SEGUN, GU3_TERCA, GU3_QUARTA, GU3_QUINTA, GU3_SEXTA, GU3_ICMPRE, GU3_APUICM, "
	cQuery += "GU3_APUISS, GU3_CAUTPF, GU3_SBTRIB, GU3_CTE, R_E_C_N_O_ AS GU3_RECNO, " //ISNULL(CONVERT(VARCHAR(1024),CONVERT(VARBINARY(1024),GU3_OBS)),'')
	cQuery += "GU3_CXEDI, GU3_FATAUT, GU3_CDGRED, GU3_CDGRGL, GU3_EDICTE "
	//cQuery += " from " + RetSqlName("GU3") + " where GU3_FORN = '1' AND GU3_CLIEN = '1' AND GU3_FILIAL = '"+xFilial("GU3")+"' AND GU3_ORIGEM = '2' "
	cQuery += " FROM " + RetSqlName("GU3") + " WHERE GU3_FORN = '1' AND GU3_CLIEN = '1' AND GU3_FILIAL = '"+xFilial("GU3")+"' AND GU3_CDERP = '' AND GU3_CDCERP = '' "
	cQuery += " AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliGU31,.T.,.T.)
	
	TCSetField(cAliGU31,"GU3_DTNASC","D",8,0)
	TCSetField(cAliGU31,"GU3_DTIMPL","D",8,0)
	
	(cAliGU31)->(dbGoTop())
	While (cAliGU31)->(!Eof())
		nNexist := 0

		//Certifica que existe na SA1 e SA2
		aAreaSAX := SA1->(GetArea())
		If Empty( Posicione("SA1",3,xFilial("SA1")+(cAliGU31)->GU3_IDFED,"A1_COD") )
			nNexist++
		EndIf
		RestArea(aAreaSAX)
		aAreaSAX := SA2->(GetArea())
		If Empty( Posicione("SA2",3,xFilial("SA2")+(cAliGU31)->GU3_IDFED,"A2_COD") )
			nNexist++
		EndIf
		RestArea(aAreaSAX)
		
		//Se não existe, abandona
		If nNexist > 0
			(cAliGU31)->(DbSkip())
			Loop
		EndIf
		
		//Begin Transaction
		
		cNewCdEmit := GETSXENUM('GU3','GU3_CDEMIT')
		ConfirmSX8()
		cNewCdEmit := SubStr(cNewCdEmit,6,TamSx3("GU3_CDEMIT")[1])
		
		aAreaGU3 := GU3->(GetArea())
		
		dbSelectArea("GU3")
		GU3->( dbSetOrder(1) )
		While GU3->( dbSeek( xFilial("GU3") + cNewCdEmit ) )
			cNewCdEmit := GETSXENUM('GU3','GU3_CDEMIT')
			ConfirmSX8()
			cNewCdEmit := SubStr(cNewCdEmit,6,TamSx3("GU3_CDEMIT")[1])	
			GU3->( dbSkip() )
		EndDo
		
		//Posiciona no registro da GU3 para pegar o valor do MEMO
	   GU3->(dbGoTo((cAliGU31)->GU3_RECNO))
	   cObs := GU3->GU3_OBS
	   
	   RestArea(aAreaGU3)
	   
	   oModelGU3 := FWLoadModel("GFEA015")
	   	oModelGU3:SetOperation( MODEL_OPERATION_INSERT )
		oModelGU3:Activate()
		
		
		//RecLock('GU3', .T.) //Trava Tabela para Gravação
		 oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_FILIAL', xFilial("GU3") ) //GU3->GU3_FILIAL   := xFilial("GU3") 
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CDEMIT', cNewCdEmit ) //GU3->GU3_CDEMIT   := cNewCdEmit   
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_NMEMIT', (cAliGU31)->GU3_NMEMIT ) //GU3->GU3_NMEMIT   := (cAliGU31)->GU3_NMEMIT   
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_NMFAN', (cAliGU31)->GU3_NMFAN ) //GU3->GU3_NMFAN    := (cAliGU31)->GU3_NMFAN    
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_NMABRV', (cAliGU31)->GU3_NMABRV ) // GU3->GU3_NMABRV   := (cAliGU31)->GU3_NMABRV   
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_NATUR', (cAliGU31)->GU3_NATUR ) //GU3->GU3_NATUR    := (cAliGU31)->GU3_NATUR
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CDGREM', (cAliGU31)->GU3_CDGREM ) //GU3->GU3_CDGREM   := (cAliGU31)->GU3_CDGREM
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_DTNASC', (cAliGU31)->GU3_DTNASC ) //GU3->GU3_DTNASC   := (cAliGU31)->GU3_DTNASC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_DTIMPL', (cAliGU31)->GU3_DTIMPL ) //GU3->GU3_DTIMPL   := (cAliGU31)->GU3_DTIMPL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ORIGEM', (cAliGU31)->GU3_ORIGEM ) //GU3->GU3_ORIGEM   := (cAliGU31)->GU3_ORIGEM
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_SIT', (cAliGU31)->GU3_SIT ) //GU3->GU3_SIT      := (cAliGU31)->GU3_SIT
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_EMFIL', (cAliGU31)->GU3_EMFIL ) //GU3->GU3_EMFIL    := (cAliGU31)->GU3_EMFIL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_TRANSP', '2' ) //GU3->GU3_TRANSP   := (cAliGU31)->GU3_TRANSP
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CLIEN', '1' ) //GU3->GU3_CLIEN    := '1'
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_FORN', '2' ) //GU3->GU3_FORN     := '2'
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_AUTON', '2' ) //GU3->GU3_AUTON    := (cAliGU31)->GU3_AUTON
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ENDER', Alltrim((cAliGU31)->GU3_ENDER) ) //GU3->GU3_ENDER    := (cAliGU31)->GU3_ENDER
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_COMPL', (cAliGU31)->GU3_COMPL ) //GU3->GU3_COMPL    := (cAliGU31)->GU3_COMPL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_BAIRRO', (cAliGU31)->GU3_BAIRRO ) //GU3->GU3_BAIRRO   := (cAliGU31)->GU3_BAIRRO
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CEP', (cAliGU31)->GU3_CEP ) //GU3->GU3_CEP      := (cAliGU31)->GU3_CEP
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_NRCID', (cAliGU31)->GU3_NRCID ) //GU3->GU3_NRCID    := (cAliGU31)->GU3_NRCID
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_IDFED', (cAliGU31)->GU3_IDFED ) //GU3->GU3_IDFED    := (cAliGU31)->GU3_IDFED
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_TPTRIB', (cAliGU31)->GU3_TPTRIB ) //GU3->GU3_TPTRIB   := (cAliGU31)->GU3_TPTRIB
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CONICM', (cAliGU31)->GU3_CONICM ) //GU3->GU3_CONICM   := (cAliGU31)->GU3_CONICM
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_IE', (cAliGU31)->GU3_IE ) //GU3->GU3_IE       := (cAliGU31)->GU3_IE
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ORGEXP', (cAliGU31)->GU3_ORGEXP ) //GU3->GU3_ORGEXP   := (cAliGU31)->GU3_ORGEXP
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_IM', (cAliGU31)->GU3_IM ) //GU3->GU3_IM       := (cAliGU31)->GU3_IM
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CXPOS', (cAliGU31)->GU3_CXPOS ) //GU3->GU3_CXPOS    := (cAliGU31)->GU3_CXPOS
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_EMAIL', (cAliGU31)->GU3_EMAIL ) //GU3->GU3_EMAIL    := (cAliGU31)->GU3_EMAIL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CONISS', (cAliGU31)->GU3_CONISS ) //GU3->GU3_CONISS   := (cAliGU31)->GU3_CONISS
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_FONE1', (cAliGU31)->GU3_FONE1 ) //GU3->GU3_FONE1    := (cAliGU31)->GU3_FONE1
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_RAMAL1', (cAliGU31)->GU3_RAMAL1 ) //GU3->GU3_RAMAL1   := (cAliGU31)->GU3_RAMAL1
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_FONE2', (cAliGU31)->GU3_FONE2 ) //GU3->GU3_FONE2    := (cAliGU31)->GU3_FONE2
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_RAMAL2', (cAliGU31)->GU3_RAMAL2 ) //GU3->GU3_RAMAL2   := (cAliGU31)->GU3_RAMAL2
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_FAX', (cAliGU31)->GU3_FAX ) //GU3->GU3_FAX      := (cAliGU31)->GU3_FAX
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_RAMALF', (cAliGU31)->GU3_RAMALF ) //GU3->GU3_RAMALF   := (cAliGU31)->GU3_RAMALF
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_WSITE', (cAliGU31)->GU3_WSITE ) //GU3->GU3_WSITE    := (cAliGU31)->GU3_WSITE
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_MVTERC', (cAliGU31)->GU3_MVTERC ) //GU3->GU3_MVTERC   := (cAliGU31)->GU3_MVTERC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CATTRP', (cAliGU31)->GU3_CATTRP ) //GU3->GU3_CATTRP   := (cAliGU31)->GU3_CATTRP
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_MODAL', (cAliGU31)->GU3_MODAL ) //GU3->GU3_MODAL    := (cAliGU31)->GU3_MODAL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_FRCOMB', (cAliGU31)->GU3_FRCOMB ) //GU3->GU3_FRCOMB   := (cAliGU31)->GU3_FRCOMB
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ANTT', (cAliGU31)->GU3_ANTT ) //GU3->GU3_ANTT     := (cAliGU31)->GU3_ANTT
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_INSS', (cAliGU31)->GU3_INSS ) //GU3->GU3_INSS     := (cAliGU31)->GU3_INSS
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_NRDEP', (cAliGU31)->GU3_NRDEP ) //GU3->GU3_NRDEP    := (cAliGU31)->GU3_NRDEP
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CDEMFT', (cAliGU31)->GU3_CDEMFT ) //GU3->GU3_CDEMFT   := (cAliGU31)->GU3_CDEMFT
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_MAXDOC', (cAliGU31)->GU3_MAXDOC ) //GU3->GU3_MAXDOC   := (cAliGU31)->GU3_MAXDOC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_AGRDOC', (cAliGU31)->GU3_AGRDOC ) //GU3->GU3_AGRDOC   := (cAliGU31)->GU3_AGRDOC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ACOCO', (cAliGU31)->GU3_ACOCO ) //GU3->GU3_ACOCO    := (cAliGU31)->GU3_ACOCO
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFCALC', (cAliGU31)->GU3_PFCALC ) //GU3->GU3_PFCALC   := (cAliGU31)->GU3_PFCALC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFFIL', (cAliGU31)->GU3_PFFIL ) //GU3->GU3_PFFIL    := (cAliGU31)->GU3_PFFIL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFUF', (cAliGU31)->GU3_PFUF ) //GU3->GU3_PFUF     := (cAliGU31)->GU3_PFUF
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFCLAS', (cAliGU31)->GU3_PFCLAS ) //GU3->GU3_PFCLAS   := (cAliGU31)->GU3_PFCLAS
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFTPFR', (cAliGU31)->GU3_PFTPFR ) //GU3->GU3_PFTPFR   := (cAliGU31)->GU3_PFTPFR
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFNORM', (cAliGU31)->GU3_PFNORM ) //GU3->GU3_PFNORM   := (cAliGU31)->GU3_PFNORM
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFCPVL', (cAliGU31)->GU3_PFCPVL ) //GU3->GU3_PFCPVL   := (cAliGU31)->GU3_PFCPVL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFCPIC', (cAliGU31)->GU3_PFCPIC ) //GU3->GU3_PFCPIC   := (cAliGU31)->GU3_PFCPIC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFDEV', (cAliGU31)->GU3_PFDEV ) //GU3->GU3_PFDEV    := (cAliGU31)->GU3_PFDEV
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFREDE', (cAliGU31)->GU3_PFREDE ) //GU3->GU3_PFREDE   := (cAliGU31)->GU3_PFREDE
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFREEN', (cAliGU31)->GU3_PFREEN ) //GU3->GU3_PFREEN   := (cAliGU31)->GU3_PFREEN
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PFSERV', (cAliGU31)->GU3_PFSERV ) //GU3->GU3_PFSERV   := (cAliGU31)->GU3_PFSERV
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ENTOBR', (cAliGU31)->GU3_ENTOBR ) //GU3->GU3_ENTOBR   := (cAliGU31)->GU3_ENTOBR
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CALCVC', (cAliGU31)->GU3_CALCVC ) //GU3->GU3_CALCVC   := (cAliGU31)->GU3_CALCVC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_PRAZO', (cAliGU31)->GU3_PRAZO ) //GU3->GU3_PRAZO    := (cAliGU31)->GU3_PRAZO
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ACAOVC', (cAliGU31)->GU3_ACAOVC ) //GU3->GU3_ACAOVC   := (cAliGU31)->GU3_ACAOVC
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_TPFREQ', (cAliGU31)->GU3_TPFREQ ) //GU3->GU3_TPFREQ   := (cAliGU31)->GU3_TPFREQ
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_DBAS1', (cAliGU31)->GU3_DBAS1 ) //GU3->GU3_DBAS1    := (cAliGU31)->GU3_DBAS1
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_DBAS2', (cAliGU31)->GU3_DBAS2 ) //GU3->GU3_DBAS2    := (cAliGU31)->GU3_DBAS2
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_DBAS3', (cAliGU31)->GU3_DBAS3 ) //GU3->GU3_DBAS3    := (cAliGU31)->GU3_DBAS3
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_DBAS4', (cAliGU31)->GU3_DBAS4 ) //GU3->GU3_DBAS4    := (cAliGU31)->GU3_DBAS4
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_DBAS5', (cAliGU31)->GU3_DBAS5 ) //GU3->GU3_DBAS5    := (cAliGU31)->GU3_DBAS5
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_SEGUN', (cAliGU31)->GU3_SEGUN ) //GU3->GU3_SEGUN    := (cAliGU31)->GU3_SEGUN
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_TERCA', (cAliGU31)->GU3_TERCA ) //GU3->GU3_TERCA    := (cAliGU31)->GU3_TERCA
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_QUARTA', (cAliGU31)->GU3_QUARTA ) //GU3->GU3_QUARTA   := (cAliGU31)->GU3_QUARTA
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_QUINTA', (cAliGU31)->GU3_QUINTA ) //GU3->GU3_QUINTA   := (cAliGU31)->GU3_QUINTA
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_SEXTA', (cAliGU31)->GU3_SEXTA ) //GU3->GU3_SEXTA    := (cAliGU31)->GU3_SEXTA
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_ICMPRE', (cAliGU31)->GU3_ICMPRE ) //GU3->GU3_ICMPRE   := (cAliGU31)->GU3_ICMPRE
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_APUICM', (cAliGU31)->GU3_APUICM ) //GU3->GU3_APUICM   := (cAliGU31)->GU3_APUICM
	   // oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_APUISS', (cAliGU31)->GU3_APUISS ) //GU3->GU3_APUISS   := (cAliGU31)->GU3_APUISS
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CAUTPF', (cAliGU31)->GU3_CAUTPF ) //GU3->GU3_CAUTPF   := (cAliGU31)->GU3_CAUTPF
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_SBTRIB', (cAliGU31)->GU3_SBTRIB ) //GU3->GU3_SBTRIB   := (cAliGU31)->GU3_SBTRIB
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CTE', (cAliGU31)->GU3_CTE ) //GU3->GU3_CTE      := (cAliGU31)->GU3_CTE
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_OBS', cObs ) //GU3->GU3_OBS      := cObs
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CXEDI', (cAliGU31)->GU3_CXEDI ) //GU3->GU3_CXEDI    := (cAliGU31)->GU3_CXEDI
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_FATAUT', (cAliGU31)->GU3_FATAUT ) //GU3->GU3_FATAUT   := (cAliGU31)->GU3_FATAUT
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CDGRED', (cAliGU31)->GU3_CDGRED ) //GU3->GU3_CDGRED   := (cAliGU31)->GU3_CDGRED
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_CDGRGL', (cAliGU31)->GU3_CDGRGL ) //GU3->GU3_CDGRGL   := (cAliGU31)->GU3_CDGRGL
	    oModelGU3:LoadValue( 'GFEA015_GU3', 'GU3_EDICTE', (cAliGU31)->GU3_EDICTE ) //GU3->GU3_EDICTE   := (cAliGU31)->GU3_EDICTE
	  	//MsUnLock() //Destrava Tabela para Gravação
	  	//GU3->(DbCommit())
	
		If oModelGU3:VldData()
	
			oModelGU3:CommitData()
		else 
			GFEConout("Error", "Erro na gravação dos dados : " + oModelGU3:GetErrorMessage()[6])
		EndIf
		oModelGU3:Deactivate()
		
	//oModelGU3:Destroy()
		
		aAreaGU3 := GU3->(GetArea())
		dbSelectArea("GU3")
		GU3->(dbSetOrder(1))
		GU3->(dbSeek(xFilial("GU3")+PadR((cAliGU31)->GU3_CDEMIT,TamSx3("GU3_CDEMIT")[1]) ))
		If GU3->(!Eof()) .And. GU3->GU3_FILIAL == xFilial("GU3");
							.And. GU3->GU3_CDEMIT == PadR((cAliGU31)->GU3_CDEMIT,TamSx3("GU3_CDEMIT")[1])
							
			Reclock('GU3', .F.)
				GU3->GU3_CLIEN := '2'
			MsUnlock()
			
		EndIf
		RestArea(aAreaGU3)
		
		//End Transaction
		                                                                                                                                                                                                                                                                                                                                                                                                     
		(cAliGU31)->(DbSkip())
	EndDo
	
	(cAliGU31)->(dbCloseArea())
	
Return Nil

//******************************************************
//****** Varre a tabela GU3 - Att SA1,SA2,SA4
//****** Realiza o relacionamento de todos os registros que possuam a tabela GU3 como chave estrangeira
//******************************************************/
Static Function VarGu3()
	Local cNewCdEmit := ''
	Local cCdEmitAnt := ''
	Local aAreaGU3
	Local aAreaSAX
	Local nNexist := 0
	
	dbSelectArea("GU3")
	GU3->(dbSetOrder(2))
	GU3->(dbGoTop())
	GFEConout("INFO", "Segunda parte Emitente: " + GU3->GU3_CDEMIT)
	dbSelectArea("SA4")
	dbSelectArea("SA2")
	dbSelectArea("SA1")
	While GU3->(!Eof())
		nNexist := 0
		If IIF(!Empty(GU3->GU3_FILIAL), GU3->GU3_FILIAL == cFilAnt, .T.)
		
			If !Empty(GU3->GU3_IDFED)
		
				//Certifica que existe na SA1 ou SA2 ou SA4
				aAreaSAX := SA1->(GetArea())
				If Empty( Posicione("SA1",3,xFilial("SA1")+GU3->GU3_IDFED,"A1_COD") )
					nNexist++
				EndIf
				RestArea(aAreaSAX)
			
				aAreaSAX := SA2->(GetArea())
				If Empty( Posicione("SA2",3,xFilial("SA2")+GU3->GU3_IDFED,"A2_COD") )
					nNexist++
				EndIf
				RestArea(aAreaSAX)
		
				aAreaSAX := SA4->(GetArea())
				If Empty( Posicione("SA4",3,xFilial("SA4")+GU3->GU3_IDFED,"A4_COD") )
					nNexist++
				EndIf
				RestArea(aAreaSAX)
				
				//Se não existe, abandona
				If nNexist == 3
					GU3->(dbSkip())
					Loop
				EndIf
			EndIf
			
			//If GU3->GU3_ORIGEM == '2' .And. iif( AjustFil(), .T., (GU3->GU3_CLIEN == '1' .OR. GU3->GU3_FORN == '1') )
			
			// OBS:
			// Foi tirada essa função AjustFil() pois o sistema não pode permitir que um mesmo emitente seja
			// cliente e fornecedor ao mesmo tempo. Esta situação estava ocorrendo apenas para casos de emitentes que eram filial GU3_EMFIL=1)
			// ---------
			//If Iif( AjustFil(), .T., (GU3->GU3_CLIEN == '1' .OR. GU3->GU3_FORN == '1') )
			
			If GU3->GU3_CLIEN == '1' .OR. GU3->GU3_FORN == '1'
			
				GFEConout("INFO", "Emitente entrou na validacao: " + GU3->GU3_CDEMIT)
		
				Begin Transaction
			
				GFEConout("INFO", "Entrou na transacao")
			
				cCdEmitAnt := GU3->GU3_CDEMIT
			
				If Len(AllTrim(GU3->GU3_CDEMIT)) != 9
				
					aAreaGU3 := GU3->(GetArea())
			   
					cNewCdEmit := GETSXENUM('GU3','GU3_CDEMIT')
					ConfirmSX8()
					cNewCdEmit := SubStr(cNewCdEmit,6,TamSx3("GU3_CDEMIT")[1])
				
					//Verifica se o Código GU3_CDEMIT retornado do GETSXENUM já existe
					GU3->( dbSeek( xFilial("GU3") + cNewCdEmit ) )
					While GU3->(!EOF()) .And. GU3->GU3_FILIAL == xFilial("GU3");
											.And. AllTrim(GU3->GU3_CDEMIT) == AllTrim(cNewCdEmit)
					
						cNewCdEmit := GETSXENUM('GU3','GU3_CDEMIT')
						ConfirmSX8()
						cNewCdEmit := SubStr(cNewCdEmit,6,TamSx3("GU3_CDEMIT")[1])	
						GU3->(dbSkip())
					EndDo
					
					//Retorna para o registro
					RestArea(aAreaGU3)
					
					RecLock('GU3', .F.) //Trava Tabela para Atualização de Registro
				   		GU3->GU3_CDEMIT := cNewCdEmit 
					MsUnlock()
				Else
				   	cNewCdEmit := cCdEmitAnt
			   		cCdEmitAnt := GU3->GU3_IDFED
				   	
			   		If Empty(cCdEmitAnt) //buscar cod loja do SA1 ou SA2
				   		cCdEmitAnt := AllTrim(GU3->GU3_CDERP) + AllTrim(GU3->GU3_CDCERP)
			   		EndIf
				EndIf
				
				If GU3->GU3_FORN == '1' //Fornecedor
				
					DbSelectArea("SA2")
					SA2->(DbSetOrder(3))
					If !Empty(GU3->GU3_IDFED) .And. SA2->(dbSeek(xFilial("SA2")+GU3->GU3_IDFED))
						
						If Empty(GU3->GU3_CDERP)
							RecLock("GU3",.F.)
								GU3->GU3_CDERP  := SA2->A2_COD
								GU3->GU3_CDCERP := SA2->A2_LOJA
							MsUnlock()
						EndIf
						
					ElseIf Empty(GU3->GU3_IDFED)
						
						SA2->(DbSetOrder(2))
						If SA2->(dbSeek(xFilial("SA2")+PadR(GU3->GU3_NMEMIT,TamSx3("A2_NOME")[1]) ))
						
							If Empty(GU3->GU3_CDERP)
								RecLock("GU3",.F.)
									GU3->GU3_CDERP  := SA2->A2_COD
									GU3->GU3_CDCERP := SA2->A2_LOJA
								MsUnlock()
							EndIf
							
						EndIf
						
					EndIf
					
				ElseIf GU3->GU3_CLIEN == '1' //Cliente
					
					If GU3->GU3_AUTON == '1' .OR. GU3->GU3_TRANSP == '1' //Transportador ou Autônomo
						RecLock("GU3",.F.)
							GU3->GU3_TRANSP  := '2'
							GU3->GU3_AUTON := '2'
						MsUnlock()
					EndIf
					
					DbSelectArea("SA1")
					SA1->(DbSetOrder(3))
					If !Empty(GU3->GU3_IDFED) .And. SA1->(dbSeek(xFilial("SA1")+GU3->GU3_IDFED))
					
						If Empty(GU3->GU3_CDERP)
							RecLock("GU3",.F.)
								GU3->GU3_CDERP  := SA1->A1_COD
								GU3->GU3_CDCERP := SA1->A1_LOJA
							MsUnlock()
						EndIf
						
					ElseIf Empty(GU3->GU3_IDFED)
					
						SA1->(DbSetOrder(5))
						If SA1->(dbSeek(xFilial("SA1")+PadR(GU3->GU3_NMFAN,TamSx3("A1_NREDUZ")[1]) ))
						
							If Empty(GU3->GU3_CDERP)
								RecLock("GU3",.F.)
									GU3->GU3_CDERP  := SA1->A1_COD
									GU3->GU3_CDCERP := SA1->A1_LOJA
								MsUnlock()
							EndIf
							
						EndIf
						
					EndIf
				EndIf
				
				//Cliente pode ser Fornecedor e Transportador ou Cliente e Transportador
				If (GU3->GU3_TRANSP == '1' .OR. GU3->GU3_AUTON == '1') .And. !Empty(AllTrim(StrTran(GU3->GU3_IDFED, "0", "")))//Transportador ou Autônomo
				
					DbSelectArea("SA4")
					SA4->(DbSetOrder(3))
					If !Empty(GU3->GU3_IDFED) .And. SA4->(dbSeek(xFilial("SA4")+GU3->GU3_IDFED))
					
						If Empty(GU3->GU3_CDTERP)
							RecLock("GU3",.F.)
								GU3->GU3_CDTERP := SA4->A4_COD
							MsUnlock()
						EndIf
						
					ElseIf Empty(GU3->GU3_IDFED)
					
						SA4->(DbSetOrder(2))
						If SA4->(dbSeek(xFilial("SA4")+PadR(GU3->GU3_NMEMIT,TamSx3("A4_NOME")[1]) ))
						
							If Empty(GU3->GU3_CDTERP)
								RecLock("GU3",.F.)
									GU3->GU3_CDTERP := SA4->A4_COD
								MsUnlock()
							EndIf
							
						EndIf
						
					EndIf
				EndIf
				
				If Empty(cCdEmitAnt) //buscar cod loja do SA1 ou SA2
				   	cCdEmitAnt := AllTrim(GU3->GU3_CDERP)+AllTrim(GU3->GU3_CDCERP)
				EndIf
		
				If !Empty(cNewCdEmit)
					GFEConout("INFO", "Relacionamentos refeitos para o Emitente DE: " + cCdEmitAnt + ", PARA: " + cNewCdEmit)
					//c.	Refazer o relacionamento
					If GU3->GU3_FORN == '1'//Fornecedor 
						//GU3 *********
						RefRel('GU3','GU3_CDEMFT',cCdEmitAnt,cNewCdEmit)
					
						//GU8 *********
						RefRel('GU8','GU8_CDPROP',cCdEmitAnt,cNewCdEmit)
					
						//GUC *********
						RefRel('GUC','GUC_CDEMIT',cCdEmitAnt,cNewCdEmit)
						RefRel('GUC','GUC_EMICOM',cCdEmitAnt,cNewCdEmit)
					
						
						//GUN *********
						RefRel('GUN','GUN_CDTRP',cCdEmitAnt,cNewCdEmit)
						 
						//GUU *********
						RefRel('GUU','GUU_CDTRP',cCdEmitAnt,cNewCdEmit)
					
						//GUZ *********
						RefRel('GUZ','GUZ_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
						//GV1 *********
						RefRel('GV1','GV1_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
						//GV6 *********
						RefRel('GV6','GV6_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
						//GV7 *********
						RefRel('GV7','GV7_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
						//GV8 *********
						RefRel('GV8','GV8_CDEMIT',cCdEmitAnt,cNewCdEmit)
						
						//GV9 *********
						RefRel('GV9','GV9_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
						//GVA *********
						RefRel('GVA','GVA_CDEMIT',cCdEmitAnt,cNewCdEmit)
						RefRel('GVA','GVA_EMIVIN',cCdEmitAnt,cNewCdEmit)
						
						//GVB *********
						RefRel('GVB','GVB_CDEMIT',cCdEmitAnt,cNewCdEmit)
						
						//GVL *********
						RefRel('GVL','GVL_CDEMIT',cCdEmitAnt,cNewCdEmit)
						
						//GW2 *********
						RefRel('GW2','GW2_CDPROP',cCdEmitAnt,cNewCdEmit)
						
						//GW3 *********
						RefRel('GW3','GW3_EMISDF',cCdEmitAnt,cNewCdEmit)
						RefRel('GW3','GW3_EMIFAT',cCdEmitAnt,cNewCdEmit)
					
						//GW4 *********
						RefRel('GW4','GW4_EMISDF',cCdEmitAnt,cNewCdEmit)
						
						//GW6 *********
						RefRel('GW6','GW6_EMIFAT',cCdEmitAnt,cNewCdEmit)
						
						//GW7 *********
						RefRel('GW7','GW7_EMIFAT',cCdEmitAnt,cNewCdEmit)
					
						//GWA *********
						RefRel('GWA','GWA_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
						//GWD *********
						RefRel('GWD','GWD_CDTRP',cCdEmitAnt,cNewCdEmit)
					
						//GWF *********
						RefRel('GWF','GWF_EMIRED',cCdEmitAnt,cNewCdEmit)
						RefRel('GWF','GWF_TRANSP',cCdEmitAnt,cNewCdEmit)
						
						//GWJ *********
						RefRel('GWJ','GWJ_CDTRP',cCdEmitAnt,cNewCdEmit)
						RefRel('GWJ','GWJ_EMIFAT',cCdEmitAnt,cNewCdEmit)
						
						//GWM *********
						RefRel('GWM','GWM_CDTRP',cCdEmitAnt,cNewCdEmit)
						
						//GWN *********
						RefRel('GWN','GWN_CDTRP',cCdEmitAnt,cNewCdEmit)
					
						//GWU *********
						RefRel('GWU','GWU_CDTRP',cCdEmitAnt,cNewCdEmit)
						
						//GWV *********
						RefRel('GWV','GWV_CDEMIT',cCdEmitAnt,cNewCdEmit)
						
						//GX3 *********
						RefRel('GX3','GX3_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
						//GXG *********
						RefRel('GXG','GXG_EMISDF',cCdEmitAnt,cNewCdEmit)
					
						//GXI *********
						RefRel('GXI','GXI_EMIFAT',cCdEmitAnt,cNewCdEmit)
					
						//GXJ *********
						RefRel('GXJ','GXJ_EMISDF',cCdEmitAnt,cNewCdEmit)
					
						//GXL *********
						RefRel('GXL','GXL_CDTRP',cCdEmitAnt,cNewCdEmit)
						
						//GUY *********
						RefRel('GUY','GUY_CDEMIT',cCdEmitAnt,cNewCdEmit)
					EndIf
				
					//Primeiro GU3 encontrado
					//GUN *********
					RefRel('GUN','GUN_CDREM',cCdEmitAnt,cNewCdEmit)
					RefRel('GUN','GUN_CDDEST',cCdEmitAnt,cNewCdEmit)
					
					//GV8 *********
					RefRel('GV8','GV8_CDREM',cCdEmitAnt,cNewCdEmit)
					RefRel('GV8','GV8_CDDEST',cCdEmitAnt,cNewCdEmit)
					
					//GVM *********
					RefRel('GVM','GVM_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
					//GW1 *********
					RefRel('GW1','GW1_EMISDC',cCdEmitAnt,cNewCdEmit)
					RefRel('GW1','GW1_CDREM',cCdEmitAnt,cNewCdEmit)
					RefRel('GW1','GW1_CDDEST',cCdEmitAnt,cNewCdEmit)
					
					
					//GW3 *********
					RefRel('GW3','GW3_CDREM',cCdEmitAnt,cNewCdEmit)
					RefRel('GW3','GW3_CDDEST',cCdEmitAnt,cNewCdEmit)
					
					//GW4 *********
					RefRel('GW4','GW4_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GW8 *********
					RefRel('GW8','GW8_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GWB *********
					RefRel('GWB','GWB_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GWF *********
					RefRel('GWF','GWF_EMIREM',cCdEmitAnt,cNewCdEmit)
					RefRel('GWF','GWF_EMIDES',cCdEmitAnt,cNewCdEmit)
					RefRel('GWF','GWF_EMIPAG',cCdEmitAnt,cNewCdEmit)
					
					//GWG *********
					RefRel('GWG','GWG_CDEMIT',cCdEmitAnt,cNewCdEmit)
					
					//GWH *********
					RefRel('GWH','GWH_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GWL *********
					RefRel('GWL','GWL_EMITDC',cCdEmitAnt,cNewCdEmit)
					
					//GWM *********
					RefRel('GWM','GWM_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GWU *********
					RefRel('GWU','GWU_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GWW *********
					RefRel('GWW','GWW_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GXA *********
					RefRel('GXA','GXA_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GXG *********
					RefRel('GXG','GXG_CDREM',cCdEmitAnt,cNewCdEmit)
					RefRel('GXG','GXG_CDDEST',cCdEmitAnt,cNewCdEmit)
					
					//GXH *********
					RefRel('GXH','GXH_EMISDC',cCdEmitAnt,cNewCdEmit)
					
					//GXL *********
					RefRel('GXL','GXL_EMISDC',cCdEmitAnt,cNewCdEmit)
				EndIf
				GFEConout("INFO", "Final da Transacao")
				End Transaction
		
			GFEConout("INFO", 'EMIT--------------->'+cCdEmitAnt+' "'+AllTrim(GU3->GU3_NMEMIT)+'" agora é '+AllTrim(cNewCdEmit))
			GFEConout("INFO", 'com COD:'+GU3->GU3_CDERP+' LOJA:'+GU3->GU3_CDCERP)
			EndIf
		EndIf
		
		GU3->(DbSkip())	
	End
	
Return Nil

//***************************************************
//***** Realiza integração de SA1/SA2 com o GFE *****
//***************************************************/
Static Function IntSA()
	Local cAliSAX := GetNextAlias()
	Local cQuery := ''
	
	//Cliente
	cQuery := "select A1_CGC From " + RetSqlName('SA1')+" where D_E_L_E_T_ = '' AND A1_FILIAL = '"+xFilial("SA1")+"' group by A1_CGC"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliSAX,.T.,.T.)
	
	DbSelectArea(cAliSAX)
	(cAliSAX)->(DbGoTop())
	While (cAliSAX)->(!Eof())
	
		dbSelectArea("SA1")
		SA1->(dbSetOrder(3))
		SA1->(dbSeek(xFilial("SA1")+(cAliSAX)->A1_CGC))
		While SA1->(!Eof()) .And. SA1->A1_FILIAL == xFilial("SA1");
								.And. AllTrim(SA1->A1_CGC) == AllTrim((cAliSAX)->A1_CGC)
			
			OMSM011IPG("SA1") //Atualiza o Cliente na GU3
			
			SA1->(dbSkip())
		EndDo
		
		(cAliSAX)->(dbSkip())
	End
	
	(cAliSAX)->(dbCloseArea())
	cAliSAX := GetNextAlias()
	
	//Forncedor
	cQuery := "select A2_CGC From " + RetSqlName('SA2')+" where D_E_L_E_T_ = '' AND A2_FILIAL = '"+xFilial("SA2")+"' group by A2_CGC"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliSAX,.T.,.T.)
	
	DbSelectArea(cAliSAX)
	(cAliSAX)->(dbGoTop())
	While !(cAliSAX)->(Eof())
	
		dbSelectArea('SA2')
		SA2->(dbSetOrder(3))
		SA2->(dbSeek(xFilial("SA2")+(cAliSAX)->A2_CGC))
		While SA2->(!Eof()) .And. SA2->A2_FILIAL == xFilial("SA2");
								.And. AllTrim(SA2->A2_CGC) == AllTrim((cAliSAX)->A2_CGC)
		   	   	
			OMSM011IPG("SA2") //Atualiza o Fornecedor na GU3
			
			SA2->(dbSkip())
		EndDo
		
		(cAliSAX)->(dbSkip())
	EndDo
	
	(cAliSAX)->(dbCloseArea())
	
Return Nil

//***************************************************
//***** E.	Criar os registros correspndentes ao “de-para” de Filial e Emitente na tabela GW0 *****
//***************************************************/
Static Function IntGw0()

	dbSelectArea("GW0")
	GW0->(dbsetOrder(1))
	GW0->( dbSeek( Space(TamSx3("GW0_FILIAL")[1])+"FILIALEMIT" ) )
	While GW0->(!Eof()) .And. GW0->GW0_FILIAL == Space(TamSx3("GW0_FILIAL")[1]);
							.And. AllTrim(GW0->GW0_TABELA) == "FILIALEMIT"
	
		dbSelectArea("GU3")
		GU3->(dbsetOrder(11))
		GU3->(dbSeek( xFilial("GU3")+PadR(GW0->GW0_CHAR01,TamSx3("GU3_IDFED")[1]) ))
		If GU3->(!Eof()) .And. GU3->GU3_FILIAL == xFilial("GU3");
							.And. GU3->GU3_IDFED == PadR(GW0->GW0_CHAR01,TamSx3("GU3_IDFED")[1])
							
			RecLock("GW0",.F.)
				GW0->GW0_CHAR01 := GU3->GU3_CDEMIT
			MsUnLock()
		EndIf	
		
		GW0->(dbSkip())
	End
	
Return Nil

//***************************************************
//***** F.	Atualiza os códigos de destinatário dos documentos de carga com os clientes das notas de saída 
//			do Erp Protheus, buscando o emissor por filial
//***************************************************/
Static Function AtuCDDEST()
	Local cQuery := ""
	Local aAreaSM0 := SM0->( GetArea() )
	Local cFilAtu := cFilAnt
	DbSelectArea("SM0")
	SM0->(DbGoTop())
	While SM0->( !Eof() )
			cQuery := ""
			cQuery += "Update " + RetSqlName("GW1")
			cQuery += "		Set GW1_CDDEST = GU3_CDEMIT"		
			cQuery += "  		FROM " + RetSqlName("SF2") + " SF2"
			cQuery += " 		INNER JOIN " + RetSqlName("GW1") + " GW1 ON GW1.GW1_NRDC = SF2.F2_DOC"
			cQuery += "  				      AND GW1.GW1_SERDC = SF2.F2_SERIE"
			cQuery += "					  AND GW1.GW1_EMISDC = '" + OMSM011COD(,,,.T.,FWCodFil()) + "'"
			cQuery += "					  AND GW1.GW1_FILIAL = SF2.F2_FILIAL"
			cQuery += "					  AND EXISTS ("
			cQuery += "					  SELECT X5_DESCRI" 
			cQuery += "					    FROM " + RetSqlName("SX5")
			cQuery += "					   WHERE X5_TABELA = 'MQ' AND X5_CHAVE IN (SF2.F2_TIPO, SF2.F2_TIPO+'S')" 
			cQuery += "					   AND X5_DESCRI LIKE GW1.GW1_CDTPDC+'%')"
			cQuery += "		INNER JOIN " + RetSqlName("GU3") + " GU3 "
			cQuery += "						ON ( F2_TIPO IN('D','B')"
			cQuery += "					   AND GU3.GU3_CDERP = SF2.F2_CLIENTE"
			cQuery += "					   AND GU3.GU3_CDCERP = SF2.F2_LOJA"
			cQuery += "					   AND GU3.GU3_FORN = '1'		)"
			cQuery += "					    OR (F2_TIPO NOT IN('D','B') "
			cQuery += "					   AND GU3.GU3_CDERP = SF2.F2_CLIENTE"
			cQuery += "					   AND GU3.GU3_CDCERP = SF2.F2_LOJA"
			cQuery += "					   AND GU3.GU3_CLIEN = '1'		)"
			cQuery += "		WHERE SF2.D_E_L_E_T_ = '' AND GW1.D_E_L_E_T_ = '' AND GU3.D_E_L_E_T_ = ''"
			TCSQLExec(cQuery)
		SM0->( DbSkip() )
	EndDo
	RestArea( aAreaSM0 )
	cFilAnt := cFilAtu
Return Nil

//******************************
// Função de UpDate
//******************************
Static Function RefRel(cTabela, cNomCampo, cCdEmitAnt, cNewCdEmit)
	Local cQuery
	
	cQuery = "UPDATE " + RetSqlName(cTabela) + " SET " + cNomCampo + " = '" + cNewCdEmit + "' WHERE "
	cQuery += cNomCampo + " = '" + cCdEmitAnt + "' AND D_E_L_E_T_ <> '*'"
	
	TCSQLExec(cQuery)

	GFEConout("INFO", cTabela+' -> '+cNomCampo+' = '+cCdEmitAnt+' ('+AllTrim(cNewCdEmit)+')')
Return Nil



//******************************
// Ajusta os campos quando emitente é filial
//******************************

Static Function AjustFil()
	Local aAreaSAX
	Local lRet := .F.
	
	If GU3->GU3_EMFIL == '1'
		// Cliente ----------------------------
		aAreaSAX := SA1->(GetArea())
		DbSelectArea("SA1")
		SA1->(DbSetOrder(3))
		If SA1->(dbSeek(xFilial("SA1")+GU3->GU3_IDFED))
			RecLock("GU3",.F.)
				GU3->GU3_CLIEN := '1'
			MsUnlock()
			lRet := .T.
		EndIf
		RestArea(aAreaSAX)
		
		// Fornecedor -------------------------		
		aAreaSAX := SA2->(GetArea())
		DbSelectArea("SA2")
		SA2->(DbSetOrder(3))
		If SA2->(dbSeek(xFilial("SA2")+GU3->GU3_IDFED))
			RecLock("GU3",.F.)
				GU3->GU3_FORN := '1'
			MsUnlock()
			lRet := .T.
		EndIf
		RestArea(aAreaSAX)
		
		// Transportador ----------------------
		aAreaSAX := SA4->(GetArea())
		DbSelectArea("SA4")
		SA4->(DbSetOrder(3))
		If !Empty(GU3->GU3_IDFED) .And. SA4->(dbSeek(xFilial("SA4")+GU3->GU3_IDFED))
			RecLock("GU3",.F.)
				If GU3->GU3_NATUR == 'F'
					GU3->GU3_AUTON := '1'
				ElseIf GU3->GU3_NATUR == 'J'
					GU3->GU3_TRANSP := '1'
				Endif
			MsUnlock()
			lRet := .T.
		EndIf	
		RestArea(aAreaSAX)	
		
	EndIf

Return lRet
