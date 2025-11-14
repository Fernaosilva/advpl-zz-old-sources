#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Rcomw09  ºAutor  ³ Valdir Faria       º Data ³  Nov/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Job de envio das SCs em aberto      .                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown - MR - Inntecnet                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±³Fernando Avelar³07/12/12³ Criacao de parametro para inclusao de e-mais ³±±
±±³               ³        ³ para recebimento das SCs em aberto. CH 258784³±±
±±³Fernando Avelar³15/02/13³ Incluir coluna de SC importada e remover fil ³±±
±±³               ³        ³ tro da mesma para tipo N. CH 259230          ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function Rcomw09(aParams, oProcess)

If ValType(aParams) == 'A'
	_lViaMenu := .f.
	WfPrepEnv(aParams[1], aParams[2])
	cFilAnt := aParams[2]
	CHKFILE("PB3")
	CHKFILE("SC1")
	CHKFILE("SX6")
	OkProc(aParams)
Else
	_lViaMenu := .t.
	aParams := { cEmpAnt, cFilAnt }
	Processa( { || OkProc(aParams) }, 'Processando Solicitações...' )
EndIf

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OkProc   ºAutor  ³ Valdir Faria       º Data ³  Nov/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento do programa.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rcomw09.prw                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function OkProc(aParams)

Local _cNumero
Local  _nStart    := 0
Local _lProcesso  := .f.
Local _aTipoProd  := &(GETMV("CE_TPPROD"))
Local _nHoras     := GETMV("CE_HORASSC")
Local _diasSC     := GETMV("CE_DIASSC")
Local _dParaFrente:= GETMV("CE_DTSC") // DATA PARA INICIAR A SC
Local _cMailScOpen:= GETMV("CE_MAILSCA")

DbSelectArea("SY1")
DbsetOrder(1)
DbSeek(xFilial("SY1"))

_nx1 := 0

While !EOF() .and. SY1->Y1_FILIAL=xFilial("SY1")
	_nStart:=0
	If Select("TRC9") > 0
		DbSelectArea("TRC9")
		DbcloseArea("TRC9")
	EndIf
	
	if _nx1 > 0
		return
	else
		_nx1 := _nx1 + 1
	endif
	
	_cQ9 := " SELECT '  ' AS TROK, SC1.R_E_C_N_O_ AS NREC, SC1.C1_EMISSAO, SC1.C1_NUM, SC1.C1_ITEM, SC1.C1_FILIAL,SC1.C1_LIBERAD,SC1.C1_DATALIB, SC1.C1_IMPORT, SC1.C1_CC, "+Chr(13)+Chr(10)
	_cQ9 += " SC1.C1_PRODUTO, SC1.C1_QUANT, SC1.C1_UM, SC1.C1_UM, SC1.C1_DATPRF, SC1.C1_USER, SC1.C1_DESCRI, SC1.C1_CEULTHO "+Chr(13)+Chr(10)
	_cQ9 += " FROM  "+RetSqlName("SC1")+" SC1 "+Chr(13)+Chr(10)
	_cQ9 += " WHERE SC1.C1_FILIAL      =  '"+xFilial("SC1")+"'  "+Chr(13)+Chr(10)
	_cQ9 += " AND   SC1.C1_EMISSAO     >= '"+DTOS(_dParaFrente)+"'             "+Chr(13)+Chr(10)
	_cQ9 += " AND C1_RESIDUO = ' ' "
	_cQ9 += " AND C1_QUJE = 0 "
	_cQ9 += " AND C1_COTACAO IN( ' ','IMPORT') "
	_cQ9 += " AND C1_APROV IN(' ','L','B')"
	//	_cQ9 += " AND C1_IMPORT <> 'N'" // Fernando Avelar - 15/02/2013 - Chamado 259230
	_cQ9 += " AND   SC1.D_E_L_E_T_     =  ' '             "+Chr(13)+Chr(10)
	_cQ9 += " ORDER BY C1_FILIAL, C1_NUM, C1_ITEM "
	
	memoWrite("qrywkf.sql", _cQ9)
	
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQ9),"TRC9",.F.,.T.)
	
	_lSC      := .f.	
	_cEmcompr := _cMailScOpen //Fernando Avelar - 07/12/2012 - Chamado 258784
	
	DbSelectArea("TRC9")
	DbGoTop()
	
	While !Eof()
		If TRC9->C1_LIBERAD = 'S'  // parametro pela emisso ou pela liberação
			_dDataPar:=TRC9->C1_DATALIB
		Else
			_dDataPar:=TRC9->C1_EMISSAO
		Endif
		
		_nxdias := (DDATABASE-STOD(_dDataPar))
		
		If ( (DDATABASE-STOD(_dDataPar) )<_diasSC) //.OR.( !Empty(TRC9->C1_CEULTHO).and._nHoras>=U_FCALHORWF(TRC9->C1_CEULTHO))			
			DbSelectArea("TRC9")
			DbSkip()
			Loop
		Endif
		_cNumero  := TRC9->C1_NUM
		_lProcesso:= .t.
		
		DbSelectArea("TRC9")
		If !_lSC
			_lSC := .t.
			oProcess:= TWFProcess():New( "000005", "SCs EM ABERTO" )
			oProcess:NewVersion(.T.)
			oProcess:NewTask( "RELAÇÃO DE SCs EM ABERTO", "\WORKFLOW\HTML\SCEMABERTO.HTM" )
			oHtml   := oProcess:oHTML
			/*** Preenche os dados do cabecalho ***/
			oHtml:ValByName( "C1_FILIAL" , SM0->M0_FILIAL  )
			oHtml:ValByName( "C1_EMISSAO", dtoc(ddatabase)   )
		Endif
		_cAgora:=U_fAgoraWF()
		DbSelectArea("SC1")
		DbSetOrder(1)
		If DbSeek(xFilial("SC1")+TRC9->C1_NUM+TRC9->C1_ITEM)
			If Reclock("SC1",.f.)
				SC1->C1_CEULTHO:=_cAgora
				DbUnlock()
			Endif
		Endif
		
		DbSelectArea("TRC9")
		_nStart ++
		AAdd( (oHtml:ValByName( "it.datprf" )),SC1->C1_EMISSAO)    // A PEDIDO DO LUIS DE CEZAR FOI TROCADO PARA EMISSAO
		aAdd( (oHtml:ValByName( "it.solicitante"   )), Left( USRRETNAME( TRC9->C1_USER ),15 )    )
		AAdd( (oHtml:ValByName( "it.status" )),IF(TRC9->C1_LIBERAD="S","Aprovado",""))    // A PEDIDO DO LUIS DE CEZAR FOI incluido
		aAdd( (oHtml:ValByName( "it.item"   )), TRC9->C1_NUM+'/'+TRC9->C1_ITEM    )
		aAdd( (oHtml:ValByName( "it.produto")), TRC9->C1_PRODUTO )
		aAdd( (oHtml:ValByName( "it.descri" )), TRC9->C1_DESCRI )
		aAdd( (oHtml:ValByName( "it.um"     )), TRC9->C1_UM )
		aAdd( (oHtml:ValByName( "it.quant"  )), TRANSFORM( TRC9->C1_QUANT,'@R 999999.99' ) )
		//AAdd( (oHtml:ValByName( "it.cc"     )), TRC9->C1_CC)
		AAdd( (oHtml:ValByName( "it.import"     )), TRC9->C1_IMPORT) // Fernando Avelar - 15/02/2013 - Chamado 259230
		
		DbSelectArea('TRC9')
		DbSkip()
	EndDo
	If _lSC
		ConOut('SC_AB :: ENVIANDO SC '+_cNumero+' PARA '+_cEmCompr)
		oProcess:cTo      := _cEmCompr
		oProcess:cSubject := "Solicitações de Compras em aberto!"
		oProcess:cCC:=nil		
		*---------------------------------------------------------------*
		*Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta *
		*---------------------------------------------------------------*
		oProcess:cBCC := GetMv("CE_WFCBCC")
		*---------------------------------------------------------------*		
		oProcess:Start()
		oProcess:Finish()		
	EndIf
	
	If Select("TRC9") > 0
		DbSelectArea("TRC9")
		DbcloseArea("TRC9")
	EndIf
	
	If !_lProcesso
		ConOut('Nao Houve Processamento '+SY1->Y1_COD)
	Else
		ConOut('E-Mails Enviados: '+Str(_nStart)+" do "+SY1->Y1_COD)
	EndIf
	DbSelectArea("SY1")
	DbSkip()
End

Return()