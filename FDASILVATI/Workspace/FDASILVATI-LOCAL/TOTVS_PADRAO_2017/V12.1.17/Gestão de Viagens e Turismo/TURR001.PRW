#INCLUDE 'TOTVS.CH'  
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'REPORT.CH'
#INCLUDE 'TURR001.CH'
#include 'FILEIO.CH'

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURR001()

Relatorio de Apuração de Receita de Cliente

@sample 	TURR001(aApura, lEnvEmail, cRemte, nAgrupa, lCorp, lEvento, lLazer)
@param 		aApura - Array - com o código das apurações geradas
			lEnvEmail - Lógico - indica se o relatório deve ser enviado por e-mail
			cRemte - Caracter - e-mail do remetente quando for envio automatico
			nAgrupa - Numérico - define a forma como os e-mails deve ser enviados (1 - Por Cliente + Loja / 2 - Por Cliente)  
			lCorp - Lógico - indica se é para gerar o relatório para o segmento de negócio Corporativo     
			lEvento - Lógico - indica se é para gerar o relatório para o segmento de negócio Evento     
			lLazer - Lógico - indica se é para gerar o relatório para o segmento de negócio Lazer
			cDirFile - Caracter - caminho onde será salvo o(s) demonstrativo(s)
@author    Thiago Tavares
@since		29/02/2016
@version	P12.1.7
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TURR001(aApura, lEnvEmail, cRemte, nAgrupa, lCorp, lEvento, lLazer, cDirFile)

Local aArea 	    := GetArea()
Local lPergunte   := .F. 	
Local cWhere      := '% '
Local cAliasG6L   := GetNextAlias()
Local cTipo       := ''
Local cApuDe      := ''
Local cApuAte     := ''
Local cCliDe      := ''
Local cLojaDe     := ''
Local cCliAte     := ''
Local cLojaAte    := ''
Local cStatus     := 0
Local dDataDe     := CToD('  /  /  ')
Local dDataAte    := CToD('  /  /  ')

Default aApura    := {}
Default lEnvEmail := .F.
Default cRemte    := SuperGetMV("MV_RELFROM" , .F.)  
Default nAgrupa   := 1	  
Default lCorp     := .T.
Default lEvento   := .T.
Default lLazer    := .T.
Default cDirFile  := GetMv('MV_DIRAPU', , 'C:\TOTVS\')

If !IsInCallStack('TURA040') .Or. Len(aApura) == 0
	If lPergunte := Pergunte('TURR001', .T., .F.)
		cTipo     := MV_PAR01
		cStatus   := AllTrim(Str(MV_PAR02))
		cApuDe    := MV_PAR03
		cApuAte   := MV_PAR04
		cCliDe    := MV_PAR05
		cLojaDe   := MV_PAR06
		cCliAte   := MV_PAR07
		cLojaAte  := MV_PAR08
		dDataDe   := MV_PAR09
		dDataAte  := MV_PAR10
		lEnvEmail := MV_PAR11 == 1
		nAgrupa   := MV_PAR12
		cRemte    := MV_PAR13
		cDirFile  := IIF(!Empty(Alltrim(MV_PAR14)), Alltrim(MV_PAR14), GetMv('MV_DIRAPUR', , 'C:\TOTVS\'))
	EndIf
EndIf 

If lPergunte .Or. Len(aApura) > 0 
	If AllTrim(Upper(cDirFile)) == 'C:' .Or. AllTrim(Upper(cDirFile)) == 'C:\'
		Help( , ,'TURR001', , STR0096, 1, 0)		// "Não é possível gravar o(s) Demonstrativo(s) de Cobrança no diretório informado."  
	Else 
		If SubStr(cDirFile, Len(cDirFile), 1) != '\'
			cDirFile += '\'
		EndIf 		   
		MakeDir(cDirFile)
		MakeDir(cDirFile + 'Log')
		
		If Len(aApura) == 0 .And. lPergunte
	
			If !Empty(dDataDe) .And. !Empty(dDataAte)
				cWhere += " G6L_DTGERA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataAte) + "' AND "
			ElseIf !Empty(dDataDe) .And. Empty(dDataAte)
				cWhere += " G6L_DTGERA BETWEEN '" + DtoS(dDataDe) + "' AND '" + DtoS(dDataDe) + "' AND "
			ElseIf Empty(dDataDe) .And. !Empty(dDataAte)
				cWhere += " G6L_DTGERA BETWEEN '" + DtoS(dDataAte) + "' AND '" + DtoS(dDataAte) + "' AND "
			EndIf 
			
			If cStatus $ '1|2' 
				cWhere += " G6L_STATUS = '" + cStatus + "' AND " 
			EndIf
						
			If cTipo == 1			// Por apuração
				cWhere += " G6L_CODAPU BETWEEN '" + cApuDe + "' AND '" + cApuAte + "' AND "
			Else  
				cWhere += " G6L_CLIENT BETWEEN '" + cCliDe  + "' AND '" + cCliAte  + "' AND " + ;
				          "  G6L_LOJA   BETWEEN '" + cLojaDe + "' AND '" + cLojaAte + "' AND "
			EndIf
			
			cWhere += ' %'
			
			BeginSQL Alias cAliasG6L
				SELECT G6L_CODAPU, G6L_DTGERA, G6L_CLIENT, G6L_LOJA
				FROM %Table:G6L% G6L		
				WHERE G6L_FILIAL = %xFilial:G6L% AND G6L_TPAPUR = '1' AND 
					  %Exp:cWhere% 
					  G6L.%notDel%
				ORDER BY G6L_CLIENT, G6L_LOJA, G6L_DTGERA, G6L_CODAPU 
			EndSQL
			
			While (cAliasG6L)->(!Eof())
				aAdd(aApura, {(cAliasG6L)->G6L_CODAPU, (cAliasG6L)->G6L_DTGERA, (cAliasG6L)->G6L_CLIENT, (cAliasG6L)->G6L_LOJA, .T.})
				(cAliasG6L)->(DbSkip())
			EndDo
			(cAliasG6L)->(DbCloseArea())
	
		EndIf
		
		If Len(aApura) > 0
			Processa({|| TR001Proc(aApura, lEnvEmail, cRemte, nAgrupa, lCorp, lEvento, lLazer, cDirFile)}, STR0001, STR0002)		// "Aguarde"    "Gerando relatório..."
		Else
			Help( , , "TURR001", , STR0099, 1, 0)		// "Não há Demonstrativo(s) a ser(em) gerado(s) para os parâmetros informados."
		EndIf    
	EndIf 
EndIf

RestArea(aArea)

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Proc()

Processamento do relatorio de Apuração de Receita de Cliente

@sample 	TR001Proc(aApura, lEnvEmail, cRemte, nAgrupa, lCorp, lEvento, lLazer)
@param 		aApura - Array - com o código das apurações geradas
			lEnvEmail - Lógico - indica se o relatório deve ser enviado por e-mail
			cRemte - Caracter - e-mail do remetente quando for envio automatico
			nAgrupa - Numérico - define a forma como os e-mails deve ser enviados (1 - Por Cliente + Loja / 2 - Por Cliente)  
			lCorp - Lógico - indica se é para gerar o relatório para o segmento de negócio Corporativo     
			lEvento - Lógico - indica se é para gerar o relatório para o segmento de negócio Evento     
			lLazer - Lógico - indica se é para gerar o relatório para o segmento de negócio Lazer
			cDirFile - Caracter - caminho onde será salvo o(s) demonstrativo(s)     
@author    Thiago Tavares
@since		29/02/2016
@version	P12.1.7
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Proc(aApura, lEnvEmail, cRemte, nAgrupa, lCorp, lEvento, lLazer, cDirFile)

Local oReport     := Nil
Local aSegNeg     := { lCorp, lEvento, lLazer }
Local nX, nY      := 0
Local nHandle     := 0
Local cCodCpl     := ''
Local cCodCli     := ''
Local cEmails     := '' 
Local cBody       := ''
Local cLogEnvio   := ''
Local cDirApu     := '\data\'
Local cArqBody    := GetSrvProfString('StartPath', '') + '\Turismo\TR001cBody.html'
Local cArqLog     := cDirFile + 'Log\Cliente_ApuRec_Envio_' + DTOS(dDatabase) + '_' + Substr(Time(), 1, 2) + '_' + Substr(Time(), 4, 2) + '.log'
Local cEnvrea     := ''
Local lTemEmail   := .F.
Local lPodeEnviar := .F.
Local lErro       := .F.
Local aAnexos     := {}
Local aRetorno    := {}

ProcRegua(Len(aApura))

For nX := 1 To Len(aApura)
	IncProc()

	If aApura[nX][5]
		aAnexos := {}
		oReport := ReportDef(aApura[nX][1])
		
		// recuperando o e-mail do cliente
		lTemEmail   := .F.
		lPodeEnviar := .F. 
		For nY := 1 To Len(aSegNeg)
			If aSegNeg[nY] .Or. !IsInCallStack('TURA040')
				cCodCpl := TURXFndG4L(aApura[nX][3], aApura[nX][4], AllTrim(Str(nY)), , '1')	// retorna o código do complemento do cliente
				DbSelectArea('G4P')
				G4P->(DbSetOrder(1)) 	// G4P_FILIAL+G4P_CODIGO
				If G4P->(DbSeek(xFilial('G4P') + cCodCpl))
					lTemEmail   := lTemEmail .Or. !Empty(AllTrim(G4P->G4P_EMAILR))
					lPodeEnviar := lPodeEnviar .Or. G4P->G4P_ENVREA == '1'
					If !Empty(AllTrim(G4P->G4P_EMAILR)) .And. G4P->G4P_ENVREA == '1'
						If !((AllTrim(G4P->G4P_EMAILR) + '; ') $ cEmails)
							cEmails += AllTrim(G4P->G4P_EMAILR) + '; '
						EndIf
					EndIf
				EndIf
			EndIf				
		Next nY
		
		// lendo o corpo do e-mail 
		If File(cArqBody)
			nHandle := FOpen(cArqBody, FO_READWRITE)
			nLength := FSeek(nHandle, 0, 2)
			FSeek(nHandle, 0)
			FRead(nHandle, @cBody, nLength)
       EndIf

		cNome   := '(' + AllTrim(aApura[nX][3]) + '/' + AllTrim(aApura[nX][4]) + ') ' + AllTrim(Posicione('SA1', 1, xFilial('SA1') + aApura[nX][3] + aApura[nX][4], 'A1_NOME'))
		cNReduz := AllTrim(Posicione('SA1', 1, xFilial('SA1') + aApura[nX][3] + aApura[nX][4], 'A1_NREDUZ'))
		cBody   := StrTran(DecodeUTF8(cBody), '!Filial!', AllTrim(FWFilialName()))
		oReport:SetPreview(.F.)
		oReport:SetDevice(4)
		oReport:cFile := AllTrim(cDirApu) + 'CLI_' + AllTrim(aApura[nX][3]) + '_' + AllTrim(aApura[nX][4]) + '_' + AllTrim(aApura[nX][1]) + '.xls'
		oReport:Print(.F.)
		
		If !Empty(cDirFile); CpyS2T(oReport:cFile, cDirFile); EndIf
		
		If nAgrupa == 1		// mandar relatório por Cliente + Loja
			aAdd(aAnexos, oReport:cFile)
			aApura[nX][5] := .F.
		Else					// mandar relatório por Cliente
			aAdd(aAnexos, oReport:cFile)
			cCodCli := aApura[nX][3]
			aApura[nX][5] := .F.
			nY := nX
			while nY <= Len(aApura) 
				nY++
				If nY <= Len(aApura) .And. aApura[nY][3] == cCodCli
					oReport := ReportDef(aApura[nY][1]) 
					oReport:SetPreview(.F.)
					oReport:SetDevice(4)
					oReport:cFile := AllTrim(cDirApu) + 'CLI_' + AllTrim(aApura[nY][3]) + '_' + AllTrim(aApura[nY][4]) + '_' + AllTrim(aApura[nY][1]) + '.xls'
					oReport:Print()
					If aScan(aAnexos, {|x| x == oReport:cFile}) == 0
						aAdd(aAnexos, oReport:cFile)
					EndIf
					If !Empty(cDirFile); CpyS2T(oReport:cFile, cDirFile); EndIf
					aApura[nY][5] := .F.
					oReport := Nil
				EndIf
			EndDo 
		EndIf	
			
		If lEnvEmail .And. lTemEmail .And. lPodeEnviar 
			If (!Empty(cRemte) .And. TXVldEmail(cRemte)) .And. (!Empty(cEmails) .And. TXVldEmail(cEmails))	
				aRetorno := {}
				MsgRun(I18N(STR0107, {cNReduz}), STR0106, {|| aRetorno := TURXEnvMail(cRemte, cEmails, , cRemte, STR0095, cBody, aAnexos)}) // "Enviando e-mail para o cliente #1..." 	"Envio"		"Relatório de Apuração de Receita"
				If aRetorno[1]		 
					cLogEnvio += I18N(STR0101 + Chr(13) + Chr(10), {cNome})		// "Demonstrativo(s) enviado(s) com sucesso - cliente: #1"
					cEnvrea   := '1'
				Else				
					cLogEnvio += I18N(STR0102 + Chr(13) + Chr(10), {cNome, aRetorno[2]})		// "Demonstrativo(s) não enviado(s) - Falha ao enviar o e-mail do demonstrativo para o cliente: #1 (#2)"
				EndIf
			Else
				cLogEnvio += STR0109 + Chr(13) + Chr(10)		// "Demonstrativo(s) não enviado(s) - Nenhum e-mail para envio foi informado ou o e-mail informado não é válido." 
				cEnvrea   := '3'
				lErro     := .T.
			EndIf
		ElseIf lEnvEmail .And. lTemEmail .And. !lPodeEnviar
			cLogEnvio += I18N(STR0103 + Chr(13) + Chr(10), {cNome})		// "Demonstrativo(s) não enviado(s) - O cliente #1 não aceita o envio do demonstrativo por e-mail."		 				
			cEnvrea   := '2'
			lErro     := .T.
		ElseIf lEnvEmail .And. !lTemEmail
			cLogEnvio += I18N(STR0104 + Chr(13) + Chr(10), {cNome})		// "Demonstrativo(s) não enviado(s) - Nenhum e-mail cadastrado para o cliente #1."
			cEnvrea   := '3'
			lErro     := .T.
		ElseIf !lEnvEmail 
			cLogEnvio += STR0108		// "Demonstrativo(s) não enviado(s) - Parâmetro de envio não habilitado."			
			cEnvrea   := '3'
		EndIf
		
		aApura[nX][5] := .F.
		TA50DemApura('TURA040', AllTrim(aApura[nX][1]), {"1", cEnvrea, cRemte, cEmails})

		// removendo os arquivos gerados para enviar em anexo
		For nY := 1 To Len(aAnexos)
			FErase(aAnexos[nY])
		Next nY
	EndIf
	
Next nX

// gravando o arquivo com o log de envio das apurações'
nHandle := FCreate(cArqLog)
FSeek(nHandle, 0, FS_END)         
FWrite(nHandle, cLogEnvio, Len(cLogEnvio)) 
FClose(nHandle)

If !lErro
	FwAlertInfo(I18N(STR0098, {Alltrim(cDirFile)}), STR0097) // "Processo finalizado com sucesso. Verifique se o(s) Demonstrativo(s) de Cobrança foi(ram) gerado(s) no diretório #1." "Infomações"	
ElseIf lErro .And. lEnvEmail .And. FwAlertYesNo(STR0105, STR0002) 			//  "Processo finalizado, mas ocorreram falhas. Deseja ver o LOG de envio do(s) Demonstrativo(s) de Cobrança?"		"Atenção"			
	ShellExecute('Open', cArqLog, '', GetTempPath(), 1)
EndIf                   

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ReportDef()

Processamento do relatorio de Apuração de Receita de Cliente

@sample 	ReportDef()
@param 		cCodApu - Caracter - Código da apuração
@author    Thiago Tavares
@since		29/02/2016
@version	P12.1.7
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ReportDef(cCodApu)

Local oReport     := Nil
Local oSecCabeca  := Nil		// 1 
Local oSecTrans   := Nil		// 2
Local oSecTranCab := Nil		// 2.1
Local oSecTranLin := Nil		// 2.1.1
Local oSecTranTot := Nil		// 2.1.2
Local oSecManage  := Nil		// 3
Local oSecManCab  := Nil		// 3.1
Local oSecManLin  := Nil		// 3.1.1
Local oSecManTot  := Nil		// 3.1.2
Local oSecFlat    := Nil		// 4
Local oSecFlatCab := Nil		// 4.1
Local oSecFlatLin := Nil		// 4.1.1
Local oSecFlatTot := Nil		// 4.1.2
Local oSecSucces  := Nil		// 5
Local oSecSuccCab := Nil		// 5.1
Local oSecSuccLin := Nil		// 5.1.1
Local oSecSuccTot := Nil		// 5.1.2
Local oSecVendas  := Nil		// 6
Local oSecVendCab := Nil		// 6.1
Local oSecVendLin := Nil		// 6.1.1
Local oSecVendTot := Nil		// 6.1.2
Local oSecRateio  := Nil		// 7
Local oSecRatCab  := Nil		// 7.1
Local oSecRatLin  := Nil		// 7.1.1
Local oSecRatTot  := Nil		// 7.1.2
Local oSecTotal   := Nil		// 8
Local oSecTotLin  := Nil		// 8.1
Local oSecTotTot  := Nil		// 8.2
Local cTitle      := STR0005	// "Relatório de Apuração de Receita de Cliente"
Local cHelp       := STR0006	// "Gera Relatório das Apurações de Receita de Cliente"

oReport := TReport():New('TURR001', cTitle, , {|oReport| ReportPrint(oReport, cCodApu)}, cHelp, .T./*lLandscape*/, /*uTotalText*/, /*lTotalInLine*/, /*cPageTText*/, /*lPageTInLine*/, /*lTPageBreak*/, /*nColSpace*/)

// CABECALHO
oSecCabeca := TRSection():New(oReport, STR0007, 'G6L')		// "Dados do Cliente"

// TRANSACTION 
oSecTrans   := TRSection():New(oReport    , STR0008, {'G6O', 'G3Q', 'G3R', 'G3S', 'G48', 'G4C'})	// "Acordos Transacionais"
oSecTranCab := TRSection():New(oSecTrans  , ''     , {'G6O', 'G3Q', 'G3R', 'G3S', 'G48', 'G4C'})
oSecTranLin := TRSection():New(oSecTranCab, ''     , {'G6O', 'G3Q', 'G3R', 'G3S', 'G48', 'G4C'})
oSecTranTot := TRSection():New(oSecTranCab, ''     , {'G6O', 'G3Q', 'G3R', 'G3S', 'G48', 'G4C'})

// MANAGEMENT
oSecManage := TRSection():New(oReport   , STR0009, {'G6O', 'G6P', 'G5V'})		// "Acordos Gerenciais - MANAGEMENT"
oSecManCab := TRSection():New(oSecManage, ''     , {'G6O', 'G6P', 'G5V'})
oSecManLin := TRSection():New(oSecManCab, ''     , {'G6O', 'G6P', 'G5V'})
oSecManTot := TRSection():New(oSecManCab, ''     , {'G6O', 'G6P', 'G5V'})

// FLAT
oSecFlat    := TRSection():New(oReport    , STR0010, {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})	// "Acordos Geranciais - FLAT"
oSecFlatCab := TRSection():New(oSecFlat   , ''     , {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})
oSecFlatLin := TRSection():New(oSecFlatCab, ''     , {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})
oSecFlatTot := TRSection():New(oSecFlatCab, ''     , {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})

// SUCCESS
oSecSucces  := TRSection():New(oReport    , STR0011, {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})	// "Acordo SUCCESS"
oSecSuccCab := TRSection():New(oSecSucces , ''     , {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})
oSecSuccLin := TRSection():New(oSecSuccCab, ''     , {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})
oSecSuccTot := TRSection():New(oSecSuccCab, ''     , {'G6O', 'G6N', 'G5V', 'G3Q', 'G3R', 'G3S'})

// SERVICO PROPRIO
oSecVendas  := TRSection():New(oReport    , STR0012, {'G82', 'G3Q', 'G3S', 'G48', 'G4C'})	// "Vendas de Serviço Próprio"
oSecVendCab := TRSection():New(oSecVendas , ''     , {'G82', 'G3Q', 'G3S', 'G48', 'G4C'})
oSecVendLin := TRSection():New(oSecVendCab, ''     , {'G82', 'G3Q', 'G3S', 'G48', 'G4C'})
oSecVendTot := TRSection():New(oSecVendCab, ''     , {'G82', 'G3Q', 'G3S', 'G48', 'G4C'})

// RATEIO
oSecRateio := TRSection():New(oReport   , STR0013, {'G80', 'G3G'})		// "Rateio"
oSecRatCab := TRSection():New(oSecRateio, ''     , {'G80', 'G3G'})
oSecRatLin := TRSection():New(oSecRatCab, ''     , {'G80', 'G3G'})
oSecRatTot := TRSection():New(oSecRatCab, ''     , {'G80', 'G3G'})

// RESUMO DA APURAÇÃO
oSecTotal  := TRSection():New(oReport   , STR0014, {'G6L', 'G6M', 'G82'})		// "Resumo da Apuração"
oSecTotCab := TRSection():New(oSecTotal , ''     , {'G6L', 'G6M', 'G82'})
oSecTotLin := TRSection():New(oSecTotCab, ''     , {'G6L', 'G6M', 'G82'})
oSecTotTot := TRSection():New(oSecTotCab, ''     , {'G6L', 'G6M', 'G82'})

Return(oReport)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ReportPrint()

Regra de impressao e geracao do relatorio

@sample 	ReportPrint(oReport, cACodApu, cAliasCab)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ReportPrint(oReport, cCodApu)

Local oSecCabeca := oReport:Section(1)
Local cAliasG6L  := GetNextAlias()
Local cCliente   := ''
Local cLoja      := ''
Local cRazSoc    := ''

// CABECALHO
TRCell():New(oSecCabeca, 'G6L_FILNAM', 'G6L', STR0015)	// "Filial"
TRCell():New(oSecCabeca, 'G6L_CODAPU', 'G6L', STR0016)	// "Apuração"
TRCell():New(oSecCabeca, 'G6L_DTGERA', 'G6L', STR0017)	// "Dt. Geração"
TRCell():New(oSecCabeca, 'G6L_MOEDAD', 'G6L', STR0018)	// "Moeda"
TRCell():New(oSecCabeca, 'G6L_CLIENT', 'G6L', STR0019)	// "Cliente"
TRCell():New(oSecCabeca, 'G6L_LOJA'  , 'G6L', STR0020)	// "Loja"
TRCell():New(oSecCabeca, 'G6L_NOME'  , 'G6L', STR0021)	// "Nome Cliente"

oSecCabeca:BeginQuery()
	BeginSQL Alias cAliasG6L
		SELECT DISTINCT G6L_FILIAL, G6L_CODAPU, G6L_DTGERA, G6L_MOEDA, G6L_CLIENT, G6L_LOJA, G5T_DESCR, A1_NOME, G48_FILIAL   
		FROM %Table:G6L% G6L		
		INNER JOIN %Table:G5T% G5T ON G5T.G5T_FILIAL = %xFilial:G5T% AND 
		                              G5T.G5T_CODIGO = G6L.G6L_MOEDA AND 
		                              G5T.%notDel% 
		INNER JOIN %Table:G48% G48 ON G48.G48_FILAPU = G6L.G6L_FILIAL AND G48.G48_CODAPU = G6L.G6L_CODAPU AND G48.%notDel%
		INNER JOIN %Table:SA1% SA1 ON SA1.A1_FILIAL = %xFilial:SA1% AND SA1.A1_COD = G6L.G6L_CLIENT AND SA1.A1_LOJA = G6L.G6L_LOJA AND SA1.%notDel% 
		WHERE G6L.G6L_FILIAL = %xFilial:G6L% AND 
		      G6L.G6L_CODAPU = %Exp:cCodApu% AND 
		      G6L.%notDel%
	EndSQL
oSecCabeca:EndQuery()

If (cAliasG6L)->(!Eof())
	cCliente   := (cAliasG6L)->G6L_CLIENT
	cLoja      := (cAliasG6L)->G6L_LOJA
	cRazSoc    := AllTrim((cAliasG6L)->A1_NOME)

	// CABECACLHO
	oSecCabeca:Cell('G6L_FILNAM'):SetValue(AllTrim(TurXGetEmpFil((cAliasG6L)->G48_FILIAL, 'M0_FILIAL'))) 
	oSecCabeca:Cell('G6L_CODAPU'):SetValue((cAliasG6L)->G6L_CODAPU) 
	oSecCabeca:Cell('G6L_DTGERA'):SetValue((cAliasG6L)->G6L_DTGERA) 
	oSecCabeca:Cell('G6L_MOEDAD'):SetValue((cAliasG6L)->G5T_DESCR ) 
	oSecCabeca:Cell('G6L_CLIENT'):SetValue((cAliasG6L)->G6L_CLIENT) 
	oSecCabeca:Cell('G6L_LOJA'  ):SetValue((cAliasG6L)->G6L_LOJA  )
	oSecCabeca:Cell('G6L_NOME'  ):SetValue((cAliasG6L)->A1_NOME   )
	oSecCabeca:Print() 

	// TRANSACIONAIS
	TR001Trans(oReport, cCodApu, cCliente, cLoja, cRazSoc)

	// MANAGEMENT
	TR001Manag(oReport, cCodApu)

	// FLAT
	TR001Flat(oReport, cCodApu, cCliente, cLoja, cRazSoc)

	// SUCCESS
	TR001Succe(oReport, cCodApu, cCliente, cLoja, cRazSoc)
	
	// SERVIÇO PRÓPRIO
	TR001VdSvc(oReport, cCodApu, cCliente, cLoja, cRazSoc)
	
	// RATEIO
	TR001Rateio(oReport, cCodApu, cCliente, cLoja)
	
	// RESUMO DA APURAÇÃO
	TR001Resumo(oReport, cCodApu)
EndIf
(cAliasG6L)->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Trans()

Função responsável por imprimir a seção destinada aos acordos TRANSACIONAIS

@sample 	TR001Trans(oReport, cACodApu, cCliente, cLoja, cRazSoc)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
			cCliente - Caracter - Código do cliente
			cloja - Caracter - Loja do cliente
			cRazSoc - Caracter - Razão social do cliente
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Trans(oReport, cCodApu, cCliente, cLoja, cRazSoc)

Local oSecTrans   := oReport:Section(2)							// 2
Local oSecTranCab := oReport:Section(2):Section(1)				// 2.1
Local oSecTranLin := oReport:Section(2):Section(1):Section(1)	// 2.2
Local oSecTranTot := oReport:Section(2):Section(1):Section(2)	// 2.3
Local cSegNeg     := ''
Local nTxTrans    := 0
Local nTotTxTran  := 0
Local nTxAgencia  := 0
Local nTxReembol  := 0
Local nTotTxAgen  := 0
Local nTotTxReem  := 0
Local nComissao   := 0
Local nTotComiss  := 0
Local nRepasse    := 0
Local nTotRepass  := 0
Local aStatus     := {STR0023, STR0024, STR0025, STR0026}	// "Faturamento Pendente", "Finalizado", "Cancelado", "Particionado" 
Local cAliasG6O   := GetNextAlias()
Local cAliasG3Q   := ''
Local oFont       := TFont():New("Arial", 15, 10, , .T., , , , .T., .F.)
Local cConInu     := Space(TamSx3("G48_CONINU")[1])

// cabecalho do acordo
TRCell():New(oSecTrans  , 'G6O_ACORDO', 'G6O', Upper(STR0008))		// "ACORDOS TRANSACIONAIS"			

// cabecalho da secao
TRCell():New(oSecTranCab, 'G6O_SEGNEG', 'G6O', STR0027)		// "Seg. Negócio"

// linhas da secao
TRCell():New(oSecTranLin, 'G3Q_CLIENT', 'G3Q', STR0019)		// "Cliente"
TRCell():New(oSecTranLin, 'G3Q_LOJA'  , 'G3Q', STR0020)		// "Loja"
TRCell():New(oSecTranLin, 'G3Q_NOME'  , 'G3Q', STR0021)		// "Nome Cliente"
TRCell():New(oSecTranLin, 'G3Q_NUMID' , 'G3Q', STR0028, , TamSx3('G3Q_NUMID')[1])		// "Reg. Venda"
TRCell():New(oSecTranLin, 'G3Q_IDITEM', 'G3Q', STR0029)		// "Item Venda"
TRCell():New(oSecTranLin, 'G6N_NUMSEQ', 'G3Q', STR0030)		// "Seq. IV"
TRCell():New(oSecTranLin, 'G3Q_EMISS' , 'G3Q', STR0031)		// "Dt. Emissão"
TRCell():New(oSecTranLin, 'G3Q_DESTIN', 'G3Q', STR0032)		// "Destino"
TRCell():New(oSecTranLin, 'G3Q_GRPPRD', 'G3Q', STR0033)		// "Grp. Produto"
TRCell():New(oSecTranLin, 'G3Q_FORMPG', 'G3Q', STR0034)		// "FOP"
TRCell():New(oSecTranLin, 'G3Q_DESCFP', 'G3Q', STR0035)		// "Desc. FOP"
TRCell():New(oSecTranLin, 'G3Q_DOC'   , 'G3Q', STR0036)		// "Doc. Forn."
TRCell():New(oSecTranLin, 'G3R_NOME'  , 'G3R', STR0037)		// "Fornecedor"
TRCell():New(oSecTranLin, 'G3S_NOME'  , 'G3S', STR0038)		// "Passageiro"
TRCell():New(oSecTranLin, 'G3Q_NOMESO', 'G3Q', STR0039)		// "Solicitante"
TRCell():New(oSecTranLin, 'G3Q_PRCBAS', 'G3Q', STR0040)		// "Tarifa"
TRCell():New(oSecTranLin, 'G3Q_TAXADU', 'G3Q', STR0041)		// "Taxa DU"
TRCell():New(oSecTranLin, 'G3Q_TAXA'  , 'G3Q', STR0042)		// "Taxa"
TRCell():New(oSecTranLin, 'G3Q_EXTRA' , 'G3Q', STR0043)		// "Extras"
TRCell():New(oSecTranLin, 'G3Q_VLRSER', 'G3Q', STR0044)		// "Valor Serviço"
TRCell():New(oSecTranLin, 'G3Q_STATUS', 'G3Q', STR0045)		// "Status"
TRCell():New(oSecTranLin, 'G3Q_REPASS', 'G3Q', STR0046)		// "Comissão"
TRCell():New(oSecTranLin, 'G3Q_COMISS', 'G3Q', STR0047)		// "Devolução"
TRCell():New(oSecTranLin, 'G3Q_TXTRAN', 'G3Q', STR0048)		// "Taxa Transação"
TRCell():New(oSecTranLin, 'G3Q_TXAGEN', 'G3Q', STR0049)		// "Taxa Agência"

// totalizador da secao
TRCell():New(oSecTranTot, 'G48_TTCOMS', 'G48', STR0050)		// "Total Comissão"
TRCell():New(oSecTranTot, 'G48_TTDEVO', 'G48', STR0051)		// "Total Devolução"
TRCell():New(oSecTranTot, 'G48_TTTXTR', 'G48', STR0052)		// "Total Tx. Transação"
TRCell():New(oSecTranTot, 'G48_TTTXAG', 'G48', STR0053)		// "Total Tx. Agência"
TRCell():New(oSecTranTot, 'G48_TOGER' , 'G48', STR0054)		// "Total Receita"

oSecTrans:BeginQuery()
	BeginSQL Alias cAliasG6O
		SELECT G6O_SEGNEG, G48_FILIAL, G48_NUMID, G48_IDITEM, G48_NUMSEQ, G48_CONINU  
		FROM %Table:G6O% G6O
		INNER JOIN %Table:G48% G48 ON G48_FILAPU = G6O_FILIAL    AND 
                                      G48_CODAPU = G6O_CODAPU    AND 
                                      G48_CLASS  = G6O_TIPOAC    AND 
                                      G48_CODACD = G6O_CODACD    AND 
                                      G48_CODREC = G6O_CODREV    AND 
								      G48_OK     = 'T'           AND 
								      G48_CONINU = %Exp:cConInu% AND
                                      G48.%NotDel% 
		WHERE G6O_FILIAL = %xFilial:G6O% AND 
		      G6O_CODAPU = %Exp:cCodApu% AND 
		      G6O_TIPOAC IN ('C01', 'C05', 'C06', 'C07', 'C10', 'C12') AND
		      G6O.%notDel% 
		GROUP BY G6O_SEGNEG, G48_FILIAL, G48_NUMID, G48_IDITEM, G48_NUMSEQ, G48_CONINU  
	EndSQL
oSecTrans:EndQuery()

If (cAliasG6O)->(!Eof())
	oReport:SkipLine(1)

	oSecTrans:Init()
	oSecTrans:PrintLine()
	While (cAliasG6O)->(!Eof())
	
		// cabecalho da secao
		oSecTranCab:Init()
		oSecTranCab:Cell('G6O_SEGNEG'):SetValue(IIF((cAliasG6O)->G6O_SEGNEG == '1', STR0055, IIF((cAliasG6O)->G6O_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
		oSecTranCab:PrintLine()
		cSegNeg := (cAliasG6O)->G6O_SEGNEG
	
		While (cAliasG6O)->G6O_SEGNEG == cSegNeg
			// linhas da secao
			cAliasG3Q := GetNextAlias()	
			BeginSQL Alias cAliasG3Q
				Column G3Q_EMISS As Date
			
				SELECT G3Q_NUMID, G3Q_IDITEM, G3Q_NUMSEQ, G3Q_EMISS, G3Q_DESTIN, G3Q_GRPPRD, G3Q_FORMPG, 
				       G3Q_DOC, G3Q_PRCBAS, G3Q_TAXADU, G3Q_TAXA, G3Q_EXTRA, G3Q_VLRSER, G3Q_STATUS, G3Q_SOLIC,
				       G3R_FORNEC, G3R_LOJA, 
				       G3S_NOME 
				FROM %Table:G3Q% G3Q		
				LEFT JOIN %Table:G3R% G3R ON G3R_FILIAL = G3Q_FILIAL AND 
			                              	 G3R_NUMID  = G3Q_NUMID  AND 
			                              	 G3R_IDITEM = G3Q_IDITEM AND 
			                              	 G3R_NUMSEQ = G3Q_NUMSEQ AND 
			                              	 G3R_CONINU = G3Q_CONINU AND
			                              	 G3R.%notDel% 
				LEFT JOIN %Table:G3S% G3S ON G3S_FILIAL = G3R_FILIAL AND 
			                              	 G3S_NUMID  = G3R_NUMID  AND 
			                              	 G3S_IDITEM = G3R_IDITEM AND 
			                              	 G3S_NUMSEQ = G3R_NUMSEQ AND 
			                              	 G3S_CONINU = G3R_CONINU AND
			                              	 G3S.%notDel% 
				WHERE G3Q_FILIAL = %Exp:(cAliasG6O)->G48_FILIAL% AND
				      G3Q_NUMID  = %Exp:(cAliasG6O)->G48_NUMID%  AND 
				      G3Q_IDITEM = %Exp:(cAliasG6O)->G48_IDITEM% AND 
				      G3Q_NUMSEQ = %Exp:(cAliasG6O)->G48_NUMSEQ% AND 
				      G3Q_CONINU = %Exp:(cAliasG6O)->G48_CONINU% AND 
				      G3Q.%notDel% 
			EndSQL
		
			oSecTranLin:Init()
			oSecTranLin:Cell('G3Q_CLIENT'):SetValue(cCliente               )
			oSecTranLin:Cell('G3Q_LOJA'  ):SetValue(cLoja                  )
			oSecTranLin:Cell('G3Q_NOME'  ):SetValue(cRazSoc                )
			oSecTranLin:Cell('G3Q_NUMID' ):SetValue((cAliasG3Q)->G3Q_NUMID )
			oSecTranLin:Cell('G3Q_IDITEM'):SetValue((cAliasG3Q)->G3Q_IDITEM)
			oSecTranLin:Cell('G6N_NUMSEQ'):SetValue((cAliasG3Q)->G3Q_NUMSEQ)
			oSecTranLin:Cell('G3Q_EMISS' ):SetValue((cAliasG3Q)->G3Q_EMISS )
			oSecTranLin:Cell('G3Q_DESTIN'):SetValue(IIF((cAliasG3Q)->G3Q_DESTIN == '1', STR0058, STR0059))	// "Nacional"		"Internacional"
			oSecTranLin:Cell('G3Q_GRPPRD'):SetValue((cAliasG3Q)->G3Q_GRPPRD)
			oSecTranLin:Cell('G3Q_FORMPG'):SetValue((cAliasG3Q)->G3Q_FORMPG)
			oSecTranLin:Cell('G3Q_DESCFP'):SetValue(AllTrim(Posicione('G3N', 1, xFilial('G3N') + (cAliasG3Q)->G3Q_FORMPG, 'G3N_DESCR')))
			oSecTranLin:Cell('G3Q_DOC'   ):SetValue((cAliasG3Q)->G3Q_DOC   )
			oSecTranLin:Cell('G3R_NOME'  ):SetValue(AllTrim(Posicione('SA2', 1, xFilial('SA2') + (cAliasG3Q)->G3R_FORNEC + (cAliasG3Q)->G3R_LOJA, 'A2_NOME')))
			oSecTranLin:Cell('G3S_NOME'  ):SetValue(AllTrim((cAliasG3Q)->G3S_NOME))
			oSecTranLin:Cell('G3Q_NOMESO'):SetValue(AllTrim(Posicione('SU5', 1, xFilial('SU5') + (cAliasG3Q)->G3Q_SOLIC, 'U5_CONTAT')))
			oSecTranLin:Cell('G3Q_PRCBAS'):SetValue((cAliasG3Q)->G3Q_PRCBAS)
			oSecTranLin:Cell('G3Q_TAXADU'):SetValue((cAliasG3Q)->G3Q_TAXADU)
			oSecTranLin:Cell('G3Q_TAXA'  ):SetValue((cAliasG3Q)->G3Q_TAXA  )
			oSecTranLin:Cell('G3Q_EXTRA' ):SetValue((cAliasG3Q)->G3Q_EXTRA )
			oSecTranLin:Cell('G3Q_VLRSER'):SetValue((cAliasG3Q)->G3Q_VLRSER)
			
			If !Empty((cAliasG3Q)->G3Q_STATUS) .And. (cAliasG3Q)->G3Q_STATUS $ "1|2|3|4"
				oSecTranLin:Cell('G3Q_STATUS'):SetValue(aStatus[Val((cAliasG3Q)->G3Q_STATUS)])
			EndIf
			
			nTotTxTran += nTxTrans   := TR001Calc(cCodApu, (cAliasG6O)->G48_FILIAL, (cAliasG3Q)->G3Q_NUMID, (cAliasG3Q)->G3Q_IDITEM, (cAliasG3Q)->G3Q_NUMSEQ, 'G48_VLACD', 'C01') + ;
			                            TR001Calc(cCodApu, (cAliasG6O)->G48_FILIAL, (cAliasG3Q)->G3Q_NUMID, (cAliasG3Q)->G3Q_IDITEM, (cAliasG3Q)->G3Q_NUMSEQ, 'G48_VLACD', 'C05') + ;
			                            TR001Calc(cCodApu, (cAliasG6O)->G48_FILIAL, (cAliasG3Q)->G3Q_NUMID, (cAliasG3Q)->G3Q_IDITEM, (cAliasG3Q)->G3Q_NUMSEQ, 'G48_VLACD', 'C12')
			oSecTranLin:Cell('G3Q_TXTRAN'):SetValue(nTxTrans)
		
			nTotTxAgen += nTxAgencia := TR001Calc(cCodApu, (cAliasG6O)->G48_FILIAL, (cAliasG3Q)->G3Q_NUMID, (cAliasG3Q)->G3Q_IDITEM, (cAliasG3Q)->G3Q_NUMSEQ, 'G48_VLACD', 'C06')
			nTotTxReem += nTxReembol := TR001Calc(cCodApu, (cAliasG6O)->G48_FILIAL, (cAliasG3Q)->G3Q_NUMID, (cAliasG3Q)->G3Q_IDITEM, (cAliasG3Q)->G3Q_NUMSEQ, 'G48_VLACD', 'C10')
			oSecTranLin:Cell('G3Q_TXAGEN'):SetValue(nTxAgencia + nTxReembol)
		
			nTotComiss += nComissao  := TR001Calc(cCodApu, (cAliasG6O)->G48_FILIAL, (cAliasG3Q)->G3Q_NUMID, (cAliasG3Q)->G3Q_IDITEM, (cAliasG3Q)->G3Q_NUMSEQ, 'G48_VLBASE', 'C07')
			oSecTranLin:Cell('G3Q_COMISS'):SetValue(nComissao)
		
			nTotRepass += nRepasse   := TR001Calc(cCodApu, (cAliasG6O)->G48_FILIAL, (cAliasG3Q)->G3Q_NUMID, (cAliasG3Q)->G3Q_IDITEM, (cAliasG3Q)->G3Q_NUMSEQ, 'G48_VLACD', 'C07')
			oSecTranLin:Cell('G3Q_REPASS'):SetValue(nRepasse)
		
			oSecTranLin:PrintLine()
			(cAliasG3Q)->(DbCloseArea())
			(cAliasG6O)->(DbSkip())
		EndDo
		oSecTranLin:Finish() 
		
		oSecTranTot:Init()
		oSecTranTot:Cell('G48_TTCOMS'):SetValue(nTotComiss)
		oSecTranTot:Cell('G48_TTDEVO'):SetValue(nTotRepass)
		oSecTranTot:Cell('G48_TTTXTR'):SetValue(nTotTxTran)
		oSecTranTot:Cell('G48_TTTXAG'):SetValue(nTotTxAgen + nTotTxReem)
		oSecTranTot:Cell('G48_TOGER' ):SetValue(nTotTxTran + nTotTxAgen + nTotTxReem - nTotRepass)
		oSecTranTot:PrintLine()
		oSecTranTot:Finish()
	
		oSecTranCab:Finish()
	EndDo
	
	oSecTrans:Finish()
EndIf

(cAliasG6O)->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Manag()

Função responsável por imprimir a seção destinada aos acordos MANAGEMENT

@sample 	TR001Manag(oReport, cACodApu)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Manag(oReport, cCodApu)

Local oSecManage := oReport:Section(3)								// 3
Local oSecManCab := oReport:Section(3):Section(1)				// 3.1
Local oSecManLin := oReport:Section(3):Section(1):Section(1)	// 3.1.1
Local oSecManTot := oReport:Section(3):Section(1):Section(2)	// 3.1.2
Local cCodAcd    := ''
Local cBasApu    := ''
Local nVlBase    := 0
Local cTipoVl    := '' 
Local nPercen    := 0 
Local nValor     := 0
Local nTotal     := 0
Local nVAplic    := 0
Local aBasApu    := {STR0060, STR0061, STR0062, STR0063, STR0064}		// "Volume", "Quantidade", "Custo", "O.S.", "R.V." 
Local cAliasG6O  := GetNextAlias()
Local oFont      := TFont():New("Arial", 15, 10, , .T., , , , .T., .F.)

// cabecalho do acordo
TRCell():New(oSecManage, 'G6O_ACORDO', 'G6O', "MANAGEMENT FEE")			

// cabecalho da secao
TRCell():New(oSecManCab, 'G6O_SEGNEG', 'G6O', STR0027)		// "Seg. Negócio"
TRCell():New(oSecManCab, 'G6O_DCACD' , 'G6O', STR0065)		// "Acordo"

// linhas da secao
TRCell():New(oSecManLin, 'G6P_ITEM'  , 'G6P', STR0066)		// "Item"
TRCell():New(oSecManLin, 'G6P_DESCRI', 'G6P', STR0067)		// "Descrição"
TRCell():New(oSecManLin, 'G6P_QTDADE', 'G6P', STR0061)		// "Quantidade"
TRCell():New(oSecManLin, 'G6P_VALOR' , 'G6P', STR0068)		// "Valor"
TRCell():New(oSecManLin, 'G6P_TOTAL' , 'G6P', STR0069)		// "Total" 

// totalizador da secao
TRCell():New(oSecManTot, 'G6O_BASAPU', 'G6O', STR0070       )		// "Base Apuração"
TRCell():New(oSecManTot, 'G6O_VLBASE', 'G6O',               )
TRCell():New(oSecManTot, 'G6O_TIPOVL', 'G6O', STR0071       )		// "Tipo Valor"
TRCell():New(oSecManTot, 'G6O_PERCEN', 'G6O', '% ' + STR0065)		// "Acordo"            
TRCell():New(oSecManTot, 'G6O_VALOR' , 'G6O', STR0072       )		// "Valor Receita"
TRCell():New(oSecManTot, 'G6O_TOTAL' , 'G6O', STR0073       )		// "Total Despesas"
TRCell():New(oSecManTot, 'G6O_VAPLIC', 'G6O', STR0054       )		// "Total Receita" 

oSecManage:BeginQuery()
	BeginSQL Alias cAliasG6O
		SELECT G6O_SEGNEG, G6O_CODACD, G6O_CODREV, G6O_BASAPU, G6O_TIPOVL, G6O_VALOR, G6O_VLBASE, G6O_VAPLIC, G6O_PERCEN, 
		       G6P_ITEM, G6P_DESCRI, G6P_QTDADE, G6P_VALOR, G6P_TOTAL, 
		       G5V_DESCRI    
		FROM %Table:G6O% G6O		
		INNER JOIN %Table:G6P% G6P ON G6P_FILIAL = G6O_FILIAL AND 
		                              G6P_CODAPU = G6O_CODAPU AND 
		                              G6P_SEGNEG = G6O_SEGNEG AND 
		                              G6P_CODACD = G6O_CODACD AND 
		                              G6P.%notDel% 
		INNER JOIN %Table:G5V% G5V ON G5V_FILIAL = %xFilial:G5V% AND 
                              		  G5V_CODACO = G6O_CODACD    AND 
                                      G5V_CODREV = G6O_CODREV    AND
                                      G5V.%NotDel%  
		WHERE G6O_FILIAL = %xFilial:G6O% AND 
		      G6O_CODAPU = %Exp:cCodApu% AND 
		      G6O_TIPOAC = 'C03' AND 
		      G6O.%notDel%
		ORDER BY G6O_SEGNEG, G6O_CODACD, G6O_CODREV
	EndSQL
oSecManage:EndQuery()

If (cAliasG6O)->(!Eof())
	oReport:SkipLine(1)

	oSecManage:Init()
	oSecManage:PrintLine()
	While (cAliasG6O)->(!Eof())
		nTotal := 0 
	
		// cabecalho da secao
		oSecManCab:Init()
		oSecManCab:Cell('G6O_SEGNEG'):SetValue(IIF((cAliasG6O)->G6O_SEGNEG == '1', STR0055, IIF((cAliasG6O)->G6O_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
		oSecManCab:Cell('G6O_DCACD' ):SetValue((cAliasG6O)->G6O_CODACD + '/' + (cAliasG6O)->G6O_CODREV + ' - ' + (cAliasG6O)->G5V_DESCRI)
		oSecManCab:PrintLine()
	
		// linhas da secao	
		cCodAcd := (cAliasG6O)->G6O_SEGNEG + (cAliasG6O)->G6O_CODACD + (cAliasG6O)->G6O_CODREV
		oSecManLin:Init()
		While (cAliasG6O)->G6O_SEGNEG + (cAliasG6O)->G6O_CODACD + (cAliasG6O)->G6O_CODREV == cCodAcd 
			oSecManLin:Cell('G6P_ITEM'  ):SetValue((cAliasG6O)->G6P_ITEM  )
			oSecManLin:Cell('G6P_DESCRI'):SetValue(AllTrim((cAliasG6O)->G6P_DESCRI))
			oSecManLin:Cell('G6P_QTDADE'):SetValue((cAliasG6O)->G6P_QTDADE)
			oSecManLin:Cell('G6P_VALOR' ):SetValue((cAliasG6O)->G6P_VALOR )
			oSecManLin:Cell('G6P_TOTAL' ):SetValue((cAliasG6O)->G6P_TOTAL )
			oSecManLin:PrintLine()
			
			cBasApu := (cAliasG6O)->G6O_BASAPU
			nVlBase := (cAliasG6O)->G6O_VLBASE
			cTipoVl := (cAliasG6O)->G6O_TIPOVL
			nPercen := (cAliasG6O)->G6O_PERCEN
			nValor  := (cAliasG6O)->G6O_VALOR
			nTotal  += (cAliasG6O)->G6P_TOTAL 
			nVAplic := (cAliasG6O)->G6O_VAPLIC 
	
			(cAliasG6O)->(DbSkip())
		EndDo
		oSecManLin:Finish()
		
		oSecManTot:Init()
		oSecManTot:Cell('G6O_BASAPU'):SetValue(aBasApu[Val(cBasApu)])
		oSecManTot:Cell('G6O_VLBASE'):SetTitle(IIF(cBasApu == '1', STR0075, STR0073))		// "Volume Venda"   "Total Despesas"
		oSecManTot:Cell('G6O_VLBASE'):SetValue(nVlBase)
		oSecManTot:Cell('G6O_TIPOVL'):SetValue(IIF(cTipoVl == '1', STR0076, STR0077))		// "Porcentagem"	   "Valor Fixo"
		oSecManTot:Cell('G6O_PERCEN'):SetValue(nPercen)
		oSecManTot:Cell('G6O_VALOR' ):SetValue(nValor )
		oSecManTot:Cell('G6O_TOTAL' ):SetValue(nTotal )
		oSecManTot:Cell('G6O_VAPLIC'):SetValue(nVAplic)
		oSecManTot:PrintLine()
		oSecManTot:Finish()
	
		oSecManCab:Finish()
	EndDo
	oSecManage:Finish()
EndIf

(cAliasG6O)->(dbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Flat()

Função responsável por imprimir a seção destinada aos acordos FLAT

@sample 	TR001Flat(oReport, cACodApu, cCliente, cLoja, cRazSoc)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
			cCliente - Caracter - Código do cliente
			cloja - Caracter - Loja do cliente
			cRazSoc - Caracter - Razão social do cliente
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Flat(oReport, cCodApu, cCliente, cLoja, cRazSoc)

Local oSecFlat    := oReport:Section(4)							// 4
Local oSecFlatCab := oReport:Section(4):Section(1)				// 4.1
Local oSecFlatLin := oReport:Section(4):Section(1):Section(1)	// 4.1.1
Local oSecFlatTot := oReport:Section(4):Section(1):Section(2)	// 4.1.2
Local cCodAcd     := ''
Local cBasApu     := ''
Local nVlBase     := 0
Local cFaixa      := ''
Local nFxDe       := 0
Local nFxAte      := 0
Local cTipoVl     := '' 
Local nPercen     := 0 
Local nVAplic     := 0
Local aBasApu     := {STR0060, STR0061, STR0062, STR0063, STR0064}		// "Volume", "Quantidade", "Custo", "O.S.", "R.V."
Local aStatus     := {STR0023, STR0024, STR0025, STR0026}				// "Faturamento Pendente", "Finalizado", "Cancelado", "Particionado"
Local cAliasG6O   := GetNextAlias()
Local oFont       := TFont():New("Arial", 15, 10, , .T., , , , .T., .F.)
Local cConInu     := Space(TamSx3("G3Q_CONINU")[1])

// cabecalho do acordo
TRCell():New(oSecFlat   , 'G6O_ACORDO', 'G6O', "FLAT FEE")					

// cabecalho da secao
TRCell():New(oSecFlatCab, 'G6O_SEGNEG', 'G6O', STR0027)		// "Seg. Negócio"
TRCell():New(oSecFlatCab, 'G6O_DCACD' , 'G6O', STR0065)		// "Acordo"

// linhas da secao
TRCell():New(oSecFlatLin, 'G3Q_CLIENT', 'G3Q', STR0019)		// "Cliente"
TRCell():New(oSecFlatLin, 'G3Q_LOJA'  , 'G3Q', STR0020)		// "Loja"
TRCell():New(oSecFlatLin, 'G3Q_NOME'  , 'G3Q', STR0021)		// "Nome Cliente"
TRCell():New(oSecFlatLin, 'G6N_REGVEN', 'G6N', STR0028, , TamSx3('G3Q_NUMID')[1])	// "Reg. Venda"
TRCell():New(oSecFlatLin, 'G6N_ITVEND', 'G6N', STR0029)		// "Item Venda"
TRCell():New(oSecFlatLin, 'G6N_SEQIV' , 'G6N', STR0030)		// "Seq. IV"
TRCell():New(oSecFlatLin, 'G3Q_EMISS' , 'G3Q', STR0031)		// "Dt. Emissão"
TRCell():New(oSecFlatLin, 'G3Q_DESTIN', 'G3Q', STR0032)		// "Destino"
TRCell():New(oSecFlatLin, 'G6N_GRPROD', 'G6N', STR0033)		// "Grp. Produto"
TRCell():New(oSecFlatLin, 'G3Q_FORMPG', 'G3Q', STR0034)		// "FOP"
TRCell():New(oSecFlatLin, 'G3Q_DESCFP', 'G3Q', STR0035)		// "Desc. FOP"
TRCell():New(oSecFlatLin, 'G3Q_DOC'   , 'G3Q', STR0036)		// "Doc. Forn."
TRCell():New(oSecFlatLin, 'G3R_NOME'  , 'G3R', STR0037)		// "Fornecedor"
TRCell():New(oSecFlatLin, 'G3S_NOME'  , 'G3S', STR0038)		// "Passageiro"
TRCell():New(oSecFlatLin, 'G3Q_NOMESO', 'G3Q', STR0039)		// "Solicitante"
TRCell():New(oSecFlatLin, 'G6N_VALOR' , 'G6N', STR0077)		// "Tarifa Aplic."
TRCell():New(oSecFlatLin, 'G3Q_TAXA'  , 'G3Q', STR0042)		// "Taxa"
TRCell():New(oSecFlatLin, 'G3Q_EXTRA' , 'G3Q', STR0043)		// "Extras"
TRCell():New(oSecFlatLin, 'G3Q_VLRSER', 'G3Q', STR0044)		// "Valor Serviço"
TRCell():New(oSecFlatLin, 'G3Q_STATUS', 'G3Q', STR0045)		// "Status"

// totalizador da secao
TRCell():New(oSecFlatTot, 'G6O_BASAPU', 'G6O', STR0070)				// "Base Apuração"
TRCell():New(oSecFlatTot, 'G6O_VLBASE', 'G6O', STR0078)				// "Valor Apurado"
TRCell():New(oSecFlatTot, 'G6O_FAIXA' , 'G6O', STR0079)				// "Faixa"
TRCell():New(oSecFlatTot, 'G6O_FXDE'  , 'G6O', STR0080)				// "De"
TRCell():New(oSecFlatTot, 'G6O_FXATE' , 'G6O', STR0081)				// "Até"
TRCell():New(oSecFlatTot, 'G6O_TIPOVL', 'G6O', STR0071)				// "Tipo Valor"
TRCell():New(oSecFlatTot, 'G6O_PERCEN', 'G6O', '% ' + STR0065)		// "Acordo"
TRCell():New(oSecFlatTot, 'G6O_VAPLIC', 'G6O', STR0054)				// "Total Receita"

oSecFlat:BeginQuery()
	BeginSQL Alias cAliasG6O
		Column G3Q_EMISS As Date
	
		SELECT G6O_SEGNEG, G6O_CODACD, G6O_CODREV, G6O_BASAPU, G6O_TIPOVL, G6O_PERCEN, G6O_VLBASE, G6O_FAIXA, G6O_FXDE, G6O_FXATE, G6O_VALOR, G6O_VAPLIC, 
		       G5V_DESCRI,
		       G6N_REGVEN, G6N_ITVEND, G6N_SEQIV, G6N_GRPROD, G6N_VALOR,  
		       G3Q_EMISS, G3Q_DESTIN, G3Q_FORMPG, G3Q_DOC, G3Q_TAXA, G3Q_EXTRA, G3Q_VLRSER, G3Q_STATUS, G3Q_SOLIC,
		       G3R_FORNEC, G3R_LOJA, 
		       G3S_NOME     
		FROM %Table:G6O% G6O		
		INNER JOIN %Table:G5V% G5V ON G5V_FILIAL = %xFilial:G5V% AND 
                              		  G5V_CODACO = G6O_CODACD    AND 
                                      G5V_CODREV = G6O_CODREV    AND
                                      G5V.%NotDel%  
		INNER JOIN %Table:G6N% G6N ON G6N_FILIAL = G6O_FILIAL AND 
	                              	  G6N_CODAPU = G6O_CODAPU AND 
	                              	  G6N_SEGNEG = G6O_SEGNEG AND 
	                              	  G6N_CODACD = G6O_CODACD AND 
	                              	  G6N_TIPOAC = G6O_TIPOAC AND 
	                              	  G6N_OK     = 'T'        AND 
		      						  G6N.%notDel% 
		INNER JOIN %Table:G3Q% G3Q ON G3Q_FILIAL = G6N_FILREF    AND 
	                              	  G3Q_NUMID  = G6N_REGVEN    AND 
	                              	  G3Q_IDITEM = G6N_ITVEND    AND 
	                              	  G3Q_NUMSEQ = G6N_SEQIV     AND 
	                              	  G3Q_CONINU = %Exp:cConInu% AND 
	                              	  G3Q.%notDel% 
		INNER JOIN %Table:G3R% G3R ON G3R_FILIAL = G3Q_FILIAL AND 
	                              	  G3R_NUMID  = G3Q_NUMID  AND 
	                              	  G3R_IDITEM = G3Q_IDITEM AND 
	                              	  G3R_NUMSEQ = G3Q_NUMSEQ AND 
	                              	  G3R_CONINU = G3Q_CONINU AND 
	                              	  G3R.%notDel% 
		INNER JOIN %Table:G3S% G3S ON G3S_FILIAL = G3R_FILIAL AND 
	                              	  G3S_NUMID  = G3R_NUMID  AND 
	                              	  G3S_IDITEM = G3R_IDITEM AND 
	                              	  G3S_NUMSEQ = G3R_NUMSEQ AND 
	                              	  G3S_CONINU = G3R_CONINU AND 
	                              	  G3S.%notDel% 
		WHERE G6O_FILIAL = %xFilial:G6O% AND 
		      G6O_CODAPU = %Exp:cCodApu% AND 
		      G6O_TIPOAC = 'C02' AND 
		      G6O.%notDel%
		ORDER BY G6O_SEGNEG, G6O_CODACD, G6O_CODREV
	EndSQL
oSecFlat:EndQuery()

If (cAliasG6O)->(!Eof())
	oReport:SkipLine(1)

	oSecFlat:Init()
	oSecFlat:PrintLine()
	While (cAliasG6O)->(!Eof())
		nVAplic := 0
		
		// cabecalho da secao
		oSecFlatCab:Init()
		oSecFlatCab:Cell('G6O_SEGNEG'):SetValue(IIF((cAliasG6O)->G6O_SEGNEG == '1', STR0055, IIF((cAliasG6O)->G6O_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
		oSecFlatCab:Cell('G6O_DCACD' ):SetValue((cAliasG6O)->G6O_CODACD + '/' + (cAliasG6O)->G6O_CODREV + ' - ' + (cAliasG6O)->G5V_DESCRI)
		oSecFlatCab:PrintLine()
	
		// linhas da secao	
		cCodAcd := (cAliasG6O)->G6O_SEGNEG + (cAliasG6O)->G6O_CODACD + (cAliasG6O)->G6O_CODREV
		oSecFlatLin:Init()
		While (cAliasG6O)->G6O_SEGNEG + (cAliasG6O)->G6O_CODACD + (cAliasG6O)->G6O_CODREV == cCodAcd 
		
			oSecFlatLin:Cell('G3Q_CLIENT'):SetValue(cCliente               )
			oSecFlatLin:Cell('G3Q_LOJA'  ):SetValue(cLoja                  )
			oSecFlatLin:Cell('G3Q_NOME'  ):SetValue(cRazSoc                )
			oSecFlatLin:Cell('G6N_REGVEN'):SetValue((cAliasG6O)->G6N_REGVEN)
			oSecFlatLin:Cell('G6N_ITVEND'):SetValue((cAliasG6O)->G6N_ITVEND)
			oSecFlatLin:Cell('G6N_SEQIV' ):SetValue((cAliasG6O)->G6N_SEQIV )
			oSecFlatLin:Cell('G3Q_EMISS' ):SetValue((cAliasG6O)->G3Q_EMISS )
			oSecFlatLin:Cell('G6N_GRPROD'):SetValue((cAliasG6O)->G6N_GRPROD)
			oSecFlatLin:Cell('G3Q_DESTIN'):SetValue(IIF((cAliasG6O)->G3Q_DESTIN == '1', STR0058, STR0059))	// "Nacional"   "Internacional"
			oSecFlatLin:Cell('G3Q_FORMPG'):SetValue((cAliasG6O)->G3Q_FORMPG)
			oSecFlatLin:Cell('G3Q_DESCFP'):SetValue(AllTrim(Posicione('G3N', 1, xFilial('G3N') + (cAliasG6O)->G3Q_FORMPG, 'G3N_DESCR')))
			oSecFlatLin:Cell('G3Q_DOC'   ):SetValue((cAliasG6O)->G3Q_DOC   )
			oSecFlatLin:Cell('G3R_NOME'  ):SetValue(AllTrim(Posicione('SA2', 1, xFilial('SA2') + (cAliasG6O)->G3R_FORNEC + (cAliasG6O)->G3R_LOJA, 'A2_NOME')))
			oSecFlatLin:Cell('G3S_NOME'  ):SetValue((cAliasG6O)->G3S_NOME  )
			oSecFlatLin:Cell('G3Q_NOMESO'):SetValue(AllTrim(Posicione('SU5', 1, xFilial('SU5') + (cAliasG6O)->G3Q_SOLIC, 'U5_CONTAT')))
			oSecFlatLin:Cell('G6N_VALOR' ):SetValue((cAliasG6O)->G6N_VALOR )
			oSecFlatLin:Cell('G3Q_TAXA'  ):SetValue((cAliasG6O)->G3Q_TAXA  )
			oSecFlatLin:Cell('G3Q_EXTRA' ):SetValue((cAliasG6O)->G3Q_EXTRA )
			oSecFlatLin:Cell('G3Q_VLRSER'):SetValue((cAliasG6O)->G3Q_VLRSER)
			If !Empty((cAliasG6O)->G3Q_STATUS) .And. (cAliasG6O)->G3Q_STATUS $ "1|2|3|4"
				oSecFlatLin:Cell('G3Q_STATUS'):SetValue(aStatus[Val((cAliasG6O)->G3Q_STATUS)])
			EndIf
			
			cBasApu := (cAliasG6O)->G6O_BASAPU
			nVlBase := (cAliasG6O)->G6O_VLBASE
			cFaixa  := (cAliasG6O)->G6O_FAIXA
			nFxDe   := (cAliasG6O)->G6O_FXDE
			nFxAte  := (cAliasG6O)->G6O_FXATE
			cTipoVl := (cAliasG6O)->G6O_TIPOVL
			nPercen := (cAliasG6O)->G6O_PERCEN
			nVAplic := (cAliasG6O)->G6O_VAPLIC
	
			oSecFlatLin:PrintLine()
			(cAliasG6O)->(DbSkip())
		EndDo
		oSecFlatLin:Finish()
		
		// totalizador da secao
		oSecFlatTot:Init()
		oSecFlatTot:Cell('G6O_BASAPU'):SetValue(aBasApu[Val(cBasApu)])
		oSecFlatTot:Cell('G6O_VLBASE'):SetValue(nVlBase)
		oSecFlatTot:Cell('G6O_FAIXA' ):SetValue(cFaixa )
		oSecFlatTot:Cell('G6O_FXDE'  ):SetValue(nFxDe  )
		oSecFlatTot:Cell('G6O_FXATE' ):SetValue(nFxAte )
		oSecFlatTot:Cell('G6O_TIPOVL'):SetValue(IIF(cTipoVl == '1', STR0076, STR0077))		// "Porcentagem"	"Valor Fixo"
		oSecFlatTot:Cell('G6O_PERCEN'):SetValue(nPercen)
		oSecFlatTot:Cell('G6O_VAPLIC'):SetValue(nVAplic)
		oSecFlatTot:PrintLine()
		oSecFlatTot:Finish()
	
		oSecFlatCab:Finish()
	EndDo
	oSecFlat:Finish()
EndIf

(cAliasG6O)->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Succe()

Função responsável por imprimir a seção destinada aos acordos SUCCESS

@sample 	TR001Succe(oReport, cACodApu, cCliente, cLoja, cRazSoc)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
			cCliente - Caracter - Código do cliente
			cloja - Caracter - Loja do cliente
			cRazSoc - Caracter - Razão social do cliente
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Succe(oReport, cCodApu, cCliente, cLoja, cRazSoc)

Local oSecSucces  := oReport:Section(5)							// 5
Local oSecSuccCab := oReport:Section(5):Section(1)				// 5.1
Local oSecSuccLin := oReport:Section(5):Section(1):Section(1)	// 5.2
Local oSecSuccTot := oReport:Section(5):Section(1):Section(2)	// 5.3
Local cCodAcd     := ''
Local nTotal      := 0
Local aStatus     := {STR0023, STR0024, STR0025, STR0026}				// "Faturamento Pendente", "Finalizado", "Cancelado", "Particionado"
Local cAliasG6O   := GetNextAlias()
Local oFont       := TFont():New("Arial", 15, 10, , .T., , , , .T., .F.)
Local cConInu     := Space(TamSx3("G3Q_CONINU")[1])

// cabecalho do acordo
TRCell():New(oSecSucces , 'G6O_ACORDO', 'G6O', "SUCCESS FEE")					

// cabecalho da secao
TRCell():New(oSecSuccCab, 'G6O_SEGNEG', 'G6O', STR0027)		// "Seg. Negócio"
TRCell():New(oSecSuccCab, 'G6O_DCACD' , 'G6O', STR0065)		// "Acordo"

// linhas da secao
TRCell():New(oSecSuccLin, 'G3Q_CLIENT', 'G3Q', STR0019)		// "Cliente"
TRCell():New(oSecSuccLin, 'G3Q_LOJA'  , 'G3Q', STR0020)		// "Loja"
TRCell():New(oSecSuccLin, 'G3Q_NOME'  , 'G3Q', STR0021)		// "Nome Cliente"
TRCell():New(oSecSuccLin, 'G6N_REGVEN', 'G6N', STR0028, , TamSx3('G3Q_NUMID')[1])		// "Reg. Venda"
TRCell():New(oSecSuccLin, 'G6N_ITVEND', 'G6N', STR0029)		// "Item Venda"
TRCell():New(oSecSuccLin, 'G6N_SEQIV' , 'G6N', STR0030)		// "Seq. IV"
TRCell():New(oSecSuccLin, 'G3Q_EMISS' , 'G3Q', STR0031)		// "Dt. Emissão"
TRCell():New(oSecSuccLin, 'G3Q_DESTIN', 'G3Q', STR0032)		// "Destino"
TRCell():New(oSecSuccLin, 'G6N_GRPROD', 'G6N', STR0033)		// "Grp. Prod"
TRCell():New(oSecSuccLin, 'G3Q_FORMPG', 'G3Q', STR0034)		// "FOP"
TRCell():New(oSecSuccLin, 'G3Q_DESCFP', 'G3Q', STR0035)		// "Desc. FOP"
TRCell():New(oSecSuccLin, 'G3Q_DOC'   , 'G3Q', STR0036)		// "Doc. Forn."
TRCell():New(oSecSuccLin, 'G3R_NOME'  , 'G3R', STR0037)		// "Fornecedor"
TRCell():New(oSecSuccLin, 'G3S_NOME'  , 'G3S', STR0038)		// "Passageiro"
TRCell():New(oSecSuccLin, 'G3Q_NOMESO', 'G3Q', STR0039)		// "Solicitante"
TRCell():New(oSecSuccLin, 'G6N_VALOR' , 'G6N', STR0077)		// "Tarifa Aplic."
TRCell():New(oSecSuccLin, 'G6N_VALMAX', 'G6N', STR0083)		// "Tarifa Cheia"
TRCell():New(oSecSuccLin, 'G3Q_TAXA'  , 'G3Q', STR0042)		// "Taxa"
TRCell():New(oSecSuccLin, 'G3Q_EXTRA' , 'G3Q', STR0043)		// "Extras"
TRCell():New(oSecSuccLin, 'G3Q_VLRSER', 'G3Q', STR0044)		// "Valor Serviço"
TRCell():New(oSecSuccLin, 'G3Q_STATUS', 'G3Q', STR0045)		// "Status"

// totalizador da secao
TRCell():New(oSecSuccTot, 'G6O_TARAPL', 'G6O', STR0084)				// "Total Tarifa Aplicada"
TRCell():New(oSecSuccTot, 'G6O_TARMAX', 'G6O', STR0085)				// "Total Tarifa Cheia"
TRCell():New(oSecSuccTot, 'G6O_APLMAX', 'G6O', STR0086)				// "Valor de Economia"
TRCell():New(oSecSuccTot, 'G6O_VLBASE', 'G6O', '% ' + STR0087)		// "Espaçamento"
TRCell():New(oSecSuccTot, 'G6O_FAIXA' , 'G6O', STR0079)				// "Faixa"
TRCell():New(oSecSuccTot, 'G6O_FXDE'  , 'G6O', STR0080)				// "De"
TRCell():New(oSecSuccTot, 'G6O_FXATE' , 'G6O', STR0081)				// "Até"
TRCell():New(oSecSuccTot, 'G6O_VAPLIC', 'G6O', STR0068)				// "Valor"

oSecSucces:BeginQuery()
	BeginSQL Alias cAliasG6O
		Column G3Q_EMISS As Date
		
		SELECT G6O_SEGNEG, G6O_CODACD, G6O_CODREV, G6O_BASAPU, G6O_VLBASE, G6O_FAIXA, G6O_FXDE, G6O_FXATE, G6O_TARAPL, G6O_TARMAX, G6O_VAPLIC, 
		       G5V_DESCRI,
		       G6N_REGVEN, G6N_ITVEND, G6N_SEQIV, G6N_GRPROD, G6N_VALOR, G6N_VALMAX,  
		       G3Q_EMISS, G3Q_DESTIN, G3Q_FORMPG, G3Q_DOC, G3Q_TAXA, G3Q_EXTRA, G3Q_VLRSER, G3Q_STATUS, G3Q_SOLIC,
		       G3R_FORNEC, G3R_LOJA,  
		       G3S_NOME     
		FROM %Table:G6O% G6O		
		INNER JOIN %Table:G5V% G5V ON G5V_FILIAL = %xFilial:G5V% AND 
                              		  G5V_CODACO = G6O_CODACD    AND 
                                      G5V_CODREV = G6O_CODREV    AND
                                      G5V.%NotDel%  
		INNER JOIN %Table:G6N% G6N ON G6N_FILIAL = G6O_FILIAL AND 
	                              	  G6N_CODAPU = G6O_CODAPU AND 
	                              	  G6N_SEGNEG = G6O_SEGNEG AND 
	                              	  G6N_CODACD = G6O_CODACD AND 
	                              	  G6N_TIPOAC = G6O_TIPOAC AND 
	                              	  G6N_OK     = 'T'        AND
	                              	  G6N.%notDel% 
		INNER JOIN %Table:G3Q% G3Q ON G3Q_FILIAL = G6N_FILREF    AND 
	                              	  G3Q_NUMID  = G6N_REGVEN    AND 
	                              	  G3Q_IDITEM = G6N_ITVEND    AND 
	                              	  G3Q_NUMSEQ = G6N_SEQIV     AND 
	                              	  G3Q_CONINU = %Exp:cConInu% AND 
	                              	  G3Q.%notDel% 
		INNER JOIN %Table:G3R% G3R ON G3R_FILIAL = G3Q_FILIAL AND 
	                              	  G3R_NUMID  = G3Q_NUMID  AND 
	                              	  G3R_IDITEM = G3Q_IDITEM AND 
	                              	  G3R_NUMSEQ = G3Q_NUMSEQ AND 
	                              	  G3R_CONINU = G3Q_CONINU AND 
	                              	  G3R.%notDel% 
		INNER JOIN %Table:G3S% G3S ON G3S_FILIAL = G3R_FILIAL AND 
	                              	  G3S_NUMID  = G3R_NUMID  AND 
	                              	  G3S_IDITEM = G3R_IDITEM AND 
	                              	  G3S_NUMSEQ = G3R_NUMSEQ AND 
	                              	  G3S_CONINU = G3R_CONINU AND 
	                              	  G3S.%notDel% 
		WHERE G6O_FILIAL = %xFilial:G6O% AND 
		      G6O_CODAPU = %Exp:cCodApu% AND 
		      G6O_TIPOAC = 'C04' AND 
		      G6O.%notDel%
	EndSQL
oSecSucces:EndQuery()

If (cAliasG6O)->(!Eof())
	oReport:SkipLine(1)

	oSecSucces:Init()
	oSecSucces:PrintLine()
	While (cAliasG6O)->(!Eof())
		nVAplic := 0
		
		// cabecalho da secao
		oSecSuccCab:Init()
		oSecSuccCab:Cell('G6O_SEGNEG'):SetValue(IIF((cAliasG6O)->G6O_SEGNEG == '1', STR0055, IIF((cAliasG6O)->G6O_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
		oSecSuccCab:Cell('G6O_DCACD' ):SetValue((cAliasG6O)->G6O_CODACD + '/' + (cAliasG6O)->G6O_CODREV + ' - ' + (cAliasG6O)->G5V_DESCRI)
		oSecSuccCab:PrintLine()
	
		// linhas da secao	
		cCodAcd := (cAliasG6O)->G6O_CODACD + (cAliasG6O)->G6O_CODREV
		oSecSuccLin:Init()
		While (cAliasG6O)->G6O_CODACD + (cAliasG6O)->G6O_CODREV == cCodAcd 
			oSecSuccLin:Cell('G3Q_CLIENT'):SetValue(cCliente               )
			oSecSuccLin:Cell('G3Q_LOJA'  ):SetValue(cLoja                  )
			oSecSuccLin:Cell('G3Q_NOME'  ):SetValue(cRazSoc                )
			oSecSuccLin:Cell('G6N_REGVEN'):SetValue((cAliasG6O)->G6N_REGVEN)
			oSecSuccLin:Cell('G6N_ITVEND'):SetValue((cAliasG6O)->G6N_ITVEND)
			oSecSuccLin:Cell('G6N_SEQIV' ):SetValue((cAliasG6O)->G6N_SEQIV )
			oSecSuccLin:Cell('G3Q_EMISS' ):SetValue((cAliasG6O)->G3Q_EMISS )
			oSecSuccLin:Cell('G6N_GRPROD'):SetValue((cAliasG6O)->G6N_GRPROD)
			oSecSuccLin:Cell('G3Q_DESTIN'):SetValue(IIF((cAliasG6O)->G3Q_DESTIN == '1', STR0058, STR0059))		// "Nacional"		"Internacional"
			oSecSuccLin:Cell('G3Q_FORMPG'):SetValue((cAliasG6O)->G3Q_FORMPG)
			oSecSuccLin:Cell('G3Q_DESCFP'):SetValue(AllTrim(Posicione('G3N', 1, xFilial('G3N') + (cAliasG6O)->G3Q_FORMPG, 'G3N_DESCR')))
			oSecSuccLin:Cell('G3Q_DOC'   ):SetValue((cAliasG6O)->G3Q_DOC   )
			oSecSuccLin:Cell('G3R_NOME'  ):SetValue(AllTrim(Posicione('SA2', 1, xFilial('SA2') + (cAliasG6O)->G3R_FORNEC + (cAliasG6O)->G3R_LOJA, 'A2_NOME')))
			oSecSuccLin:Cell('G3S_NOME'  ):SetValue((cAliasG6O)->G3S_NOME  )
			oSecSuccLin:Cell('G3Q_NOMESO'):SetValue(AllTrim(Posicione('SU5', 1, xFilial('SU5') + (cAliasG6O)->G3Q_SOLIC, 'U5_CONTAT')))
			oSecSuccLin:Cell('G6N_VALOR' ):SetValue((cAliasG6O)->G6N_VALOR )
			oSecSuccLin:Cell('G6N_VALMAX'):SetValue((cAliasG6O)->G6N_VALMAX)
			oSecSuccLin:Cell('G3Q_TAXA'  ):SetValue((cAliasG6O)->G3Q_TAXA  )
			oSecSuccLin:Cell('G3Q_EXTRA' ):SetValue((cAliasG6O)->G3Q_EXTRA )
			oSecSuccLin:Cell('G3Q_VLRSER'):SetValue((cAliasG6O)->G3Q_VLRSER)
			If !Empty((cAliasG6O)->G3Q_STATUS) .And. (cAliasG6O)->G3Q_STATUS $ "1|2|3|4"
				oSecSuccLin:Cell('G3Q_STATUS'):SetValue(aStatus[Val((cAliasG6O)->G3Q_STATUS)])
			EndIf
	
			cTarApl := (cAliasG6O)->G6O_TARAPL
			cTarMax := (cAliasG6O)->G6O_TARMAX
			cAplMax := (cAliasG6O)->G6O_TARMAX - (cAliasG6O)->G6O_TARAPL 
			nVlBase := (cAliasG6O)->G6O_VLBASE
			cFaixa  := (cAliasG6O)->G6O_FAIXA
			nFxDe   := (cAliasG6O)->G6O_FXDE
			nFxAte  := (cAliasG6O)->G6O_FXATE
			nVAplic := (cAliasG6O)->G6O_VAPLIC
	
			oSecSuccLin:PrintLine()
			(cAliasG6O)->(DbSkip())
		EndDo
		oSecSuccLin:Finish()
		
		// totalizador da secao
		oSecSuccTot:Init()
		oSecSuccTot:Cell('G6O_TARAPL'):SetValue(cTarApl)
		oSecSuccTot:Cell('G6O_TARMAX'):SetValue(cTarMax)
		oSecSuccTot:Cell('G6O_APLMAX'):SetValue(cAplMax)
		oSecSuccTot:Cell('G6O_VLBASE'):SetValue(nVlBase)
		oSecSuccTot:Cell('G6O_FAIXA' ):SetValue(cFaixa )
		oSecSuccTot:Cell('G6O_FXDE'  ):SetValue(nFxDe  )
		oSecSuccTot:Cell('G6O_FXATE' ):SetValue(nFxAte )
		oSecSuccTot:Cell('G6O_VAPLIC'):SetValue(nVAplic)
		oSecSuccTot:PrintLine()
		oSecSuccTot:Finish()
	
		oSecSuccCab:Finish()
	EndDo
	oSecSucces:Finish()
EndIf 

(cAliasG6O)->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001VdSvc()

Função responsável por imprimir a seção destinada a venda de SERVICOS PROPRIO 

@sample 	TR001VdSvc(oReport, cACodApu, cCliente, cLoja, cRazSoc)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
			cCliente - Caracter - Código do cliente
			cloja - Caracter - Loja do cliente
			cRazSoc - Caracter - Razão social do cliente
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001VdSvc(oReport, cCodApu, cCliente, cLoja, cRazSoc)

Local oSecVendas  := oReport:Section(6)							// 6
Local oSecVendCab := oReport:Section(6):Section(1)				// 6.1
Local oSecVendLin := oReport:Section(6):Section(1):Section(1)	// 6.2
Local oSecVendTot := oReport:Section(6):Section(1):Section(2)	// 6.3
Local cCodProd    := ''
Local nTotal      := 0
Local aStatus     := {STR0023, STR0024, STR0025, STR0026}				// "Faturamento Pendente", "Finalizado", "Cancelado", "Particionado"
Local cAliasG82   := GetNextAlias()
Local oFont       := TFont():New("Arial", 15, 10, , .T., , , , .T., .F.)
Local cConInu     := Space(TamSx3("G48_CONINU")[1])

// cabecalho do acordo
TRCell():New(oSecVendas , 'G6O_ACORDO', 'G6O', Upper(STR0022))		// "SERVIÇO PRÓPRIO"			

// cabecalho da secao
TRCell():New(oSecVendCab, 'G82_SEGMTO', 'G82', STR0027)		// "Seg. Negócio"
TRCell():New(oSecVendCab, 'G82_CODPRD', 'G82', STR0088, , TamSx3('B1_DESC')[1])		// "Produto"

// linhas da secao
TRCell():New(oSecVendLin, 'G4C_CODIGO', 'G4C', STR0019)		// "Cliente"
TRCell():New(oSecVendLin, 'G4C_LOJA'  , 'G4C', STR0020)		// "Loja"
TRCell():New(oSecVendLin, 'G4C_NOME'  , 'G4C', STR0021)		// "Nome Cliente"
TRCell():New(oSecVendLin, 'G4C_NUMID' , 'G4C', STR0028, , TamSx3('G4C_NUMID')[1])	// "Reg. Venda"
TRCell():New(oSecVendLin, 'G4C_IDITEM', 'G4C', STR0029)		// "Item Venda"
TRCell():New(oSecVendLin, 'G4C_NUMSEQ', 'G4C', STR0030)		// "Seq. IV"
TRCell():New(oSecVendLin, 'G3Q_EMISS' , 'G3Q', STR0031)		// "Dt. Emissão"
TRCell():New(oSecVendLin, 'G3Q_DOC'   , 'G3Q', STR0036)		// "Doc. Forn."
TRCell():New(oSecVendLin, 'G3Q_STATUS', 'G3Q', STR0045)		// "Status"
TRCell():New(oSecVendLin, 'G48_VLACD' , 'G48', STR0068)		// "Valor"

// totalizador da secao
TRCell():New(oSecVendTot, 'G48_VLACD', 'G48', STR0089)		// "Total do Produto"

oSecVendas:BeginQuery()
	BeginSQL Alias cAliasG82
		Column G3Q_EMISS As Date
		
		SELECT G82_SEGNEG, G82_CODPRD, G82_TOTAL,
		       G4C_CODIGO, G4C_LOJA, G4C_NUMID, G4C_IDITEM, G4C_NUMSEQ, 
		       G48_VLACD,
		       G3Q_EMISS, G3Q_DOC, G3Q_STATUS
		FROM %Table:G82% G82		
		INNER JOIN %Table:G48% G48 ON G48_FILAPU = G82_FILIAL    AND 
	                              	  G48_SEGNEG = G82_SEGNEG    AND 
	                              	  G48_CODAPU = G82_CODAPU    AND 
	                              	  G48_CODPRD = G82_CODPRD    AND 
	                              	  G48_CONINU = %Exp:cConInu% AND
		                              G48.%notDel% 
		INNER JOIN %Table:G4C% G4C ON G4C_FILIAL = G48_FILIAL AND 
		                              G4C_NUMID  = G48_NUMID  AND 
		                              G4C_IDITEM = G48_IDITEM AND 
		                              G4C_NUMSEQ = G48_NUMSEQ AND 
		                              G4C_APLICA = G48_APLICA AND
		                              G4C_CLASS  = G48_CLASS  AND 
		                              G4C_CONINU = G48_CONINU AND 
		                              G4C.%NotDel%
		INNER JOIN %Table:G3Q% G3Q ON G3Q_FILIAL = G48_FILIAL AND 
	                              	  G3Q_NUMID  = G48_NUMID  AND 
	                              	  G3Q_IDITEM = G48_IDITEM AND 
	                              	  G3Q_NUMSEQ = G48_NUMSEQ AND
	                              	  G3Q_CONINU = G48_CONINU AND
	                              	  G3Q.%notDel% 
		WHERE G82_FILIAL = %xFilial:G82% AND 
		      G82_CODAPU = %Exp:cCodApu% AND
		      G82.%notDel%
		ORDER BY G82_SEGNEG, G82_CODPRD
	EndSQL
oSecVendas:EndQuery()

If (cAliasG82)->(!Eof())
	oReport:SkipLine(1)

	oSecVendas:Init()
	oSecVendas:PrintLine()
	While (cAliasG82)->(!Eof())
		nTotal := 0
		
		// cabecalho da secao
		oSecVendCab:Init()
		oSecVendCab:Cell('G82_SEGMTO'):SetValue(IIF((cAliasG82)->G82_SEGNEG == '1', STR0055, IIF((cAliasG82)->G82_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
		oSecVendCab:Cell('G82_CODPRD'):SetValue((cAliasG82)->G82_CODPRD + ' - ' + Posicione('SB1', 1, xFilial('SB1') + (cAliasG82)->G82_CODPRD, 'B1_DESC'))
		oSecVendCab:PrintLine()
		
		// linhas da secao
		cCodProd := (cAliasG82)->G82_CODPRD
		oSecVendLin:Init()
		While (cAliasG82)->G82_CODPRD == cCodProd 
			oSecVendLin:Cell('G4C_CODIGO'):SetValue(cCliente               )
			oSecVendLin:Cell('G4C_LOJA'  ):SetValue(cLoja                  )
			oSecVendLin:Cell('G4C_NOME'  ):SetValue(cRazSoc                )
			oSecVendLin:Cell('G4C_NUMID' ):SetValue((cAliasG82)->G4C_NUMID )
			oSecVendLin:Cell('G4C_IDITEM'):SetValue((cAliasG82)->G4C_IDITEM)
			oSecVendLin:Cell('G4C_NUMSEQ'):SetValue((cAliasG82)->G4C_NUMSEQ)
			oSecVendLin:Cell('G3Q_EMISS' ):SetValue((cAliasG82)->G3Q_EMISS )
			oSecVendLin:Cell('G3Q_DOC'   ):SetValue((cAliasG82)->G3Q_DOC   )
			If !Empty((cAliasG82)->G3Q_STATUS) .And. (cAliasG82)->G3Q_STATUS $ "1|2|3|4"
				oSecVendLin:Cell('G3Q_STATUS'):SetValue(aStatus[Val((cAliasG82)->G3Q_STATUS)])
			EndIf
			oSecVendLin:Cell('G48_VLACD'):SetValue((cAliasG82)->G48_VLACD)
			nTotal := (cAliasG82)->G82_TOTAL
			oSecVendLin:PrintLine()
			(cAliasG82)->(DbSkip())
		EndDo
		oSecVendLin:Finish()
	
		// totalizador da secao
		oSecVendTot:Init()
		oSecVendTot:Cell('G48_VLACD'):SetValue(nTotal)
		oSecVendTot:PrintLine()
		oSecVendTot:Finish()
	
		oSecVendCab:Finish()
	EndDo
	oSecVendas:Finish()
EndIf 

(cAliasG82)->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Rateio()

Função responsável por imprimir a seção destinada a RATEIO

@sample 	TR001Rateio(oReport, cACodApu)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
			cCliente - Caracter - Código do cliente
			cloja - Caracter - Loja do cliente
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Rateio(oReport, cCodApu, cCliente, cLoja)

Local oSecRateio := oReport:Section(7)								// 7
Local oSecRatCab := oReport:Section(7):Section(1)				// 7.1
Local oSecRatLin := oReport:Section(7):Section(1):Section(1)	// 7.1.1
Local oSecRatTot := oReport:Section(7):Section(1):Section(2)	// 7.1.2
Local nTipoAc    := ''
Local cCodProd   := ''
Local nTotal     := 0
Local cAliasG80  := GetNextAlias()
Local oFont      := TFont():New("Arial", 15, 10, , .T., , , , .T., .F.)

// cabecalho do acordo
TRCell():New(oSecRateio , 'G6O_ACORDO', 'G6O', Upper(STR0013))		// "RATEIO"			

// cabecalho da secao
TRCell():New(oSecRatCab, 'G80_SEGMTO', 'G80', STR0027)		// "Seg. Negócio"
TRCell():New(oSecRatCab, 'G80_TPENT' , 'G80', STR0090, , TamSx3('G3E_DESCR')[1])		// "Entidade"
TRCell():New(oSecRatCab, 'G80_CODPRD', 'G80', STR0092, , TamSx3('B1_DESC'  )[1])		// "Tipo Acordo / Produto"

// linhas da secao
TRCell():New(oSecRatLin, 'G80_ITENT' , 'G80', STR0066)		// "Item"
TRCell():New(oSecRatLin, 'G80_DESENT', 'G80', STR0067)		// "Descrição"
TRCell():New(oSecRatLin, 'G80_PERC'  , 'G80', '%'    )
TRCell():New(oSecRatLin, 'G80_VALOR' , 'G80', STR0068)		// "Valor"

// totalizador da secao
TRCell():New(oSecRatTot, 'G80_VALOR' , 'G80', STR0069)		// "Total"

oSecRateio:BeginQuery()
	BeginSQL Alias cAliasG80
		SELECT G80_SEGNEG, G80_TPENT, G80_TIPOAC, G80_CODPRD, G80_ITENT, G80_PERC, G80_VALOR, G3G_DESCR 
		FROM %Table:G80% G80	
		INNER JOIN %Table:G3G% G3G ON G3G_FILIAL = %xFilial:G3G%  AND 
	                              	  G3G_CLIENT = %Exp:cCliente% AND 
	                              	  G3G_LOJA   = %Exp:cLoja%    AND 
	                              	  G3G_TIPO   = G80_TPENT      AND 
	                              	  G3G_ITEM   = G80_ITENT      AND 
	                              	  G3G.%notDel% 
		WHERE G80_FILIAL = %xFilial:G80% AND 
		      G80_CODAPU = %Exp:cCodApu% AND 
		      G80.%notDel%
		ORDER BY G80_SEGNEG, G80_TPENT, G80_TIPOAC, G80_CODPRD
	EndSQL
oSecRateio:EndQuery()

If (cAliasG80)->(!Eof())
	oReport:SkipLine(1)

	oSecRateio:Init()
	oSecRateio:PrintLine()
	While (cAliasG80)->(!Eof())
		nTotal := 0
		
		// cabecalho da secao
		oSecRatCab:Init()
		oSecRatCab:Cell('G80_SEGMTO'):SetValue(IIF((cAliasG80)->G80_SEGNEG == '1', STR0055, IIF((cAliasG80)->G80_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
		oSecRatCab:Cell('G80_TPENT' ):SetValue((cAliasG80)->G80_TPENT  + ' - ' + Posicione('G3E', 1, xFilial('G3E') + (cAliasG80)->G80_TPENT, 'G3E_DESCR'))
		If !Empty((cAliasG80)->G80_CODPRD)
			oSecRatCab:Cell('G80_CODPRD'):SetTitle(STR0088)		// "Produto"
			oSecRatCab:Cell('G80_CODPRD'):SetValue((cAliasG80)->G80_CODPRD + ' - ' + Posicione('SB1', 1, xFilial('SB1') + (cAliasG80)->G80_CODPRD, 'B1_DESC' ))
		Else
			oSecRatCab:Cell('G80_CODPRD'):SetTitle(STR0091)		// "Tipo Acordo"
			oSecRatCab:Cell('G80_CODPRD'):SetValue((cAliasG80)->G80_TIPOAC + ' - ' + Posicione('G8B', 1, xFilial('G8B') + (cAliasG80)->G80_TIPOAC, 'G8B_DESCRI' ))
		EndIf
		oSecRatCab:PrintLine()
		
		// linhas da secao
		oSecRatLin:Init()
		If Empty((cAliasG80)->G80_CODPRD)
			cTipoAc := (cAliasG80)->G80_TIPOAC
			While (cAliasG80)->G80_TIPOAC == cTipoAc 
				oSecRatLin:Cell('G80_ITENT' ):SetValue((cAliasG80)->G80_ITENT)
				oSecRatLin:Cell('G80_DESENT'):SetValue((cAliasG80)->G3G_DESCR)
				oSecRatLin:Cell('G80_PERC'  ):SetValue((cAliasG80)->G80_PERC )
				oSecRatLin:Cell('G80_VALOR' ):SetValue((cAliasG80)->G80_VALOR)
				nTotal += (cAliasG80)->G80_VALOR
				oSecRatLin:PrintLine()
				(cAliasG80)->(DbSkip())
			EndDo
		Else
			cCodProd := (cAliasG80)->G80_CODPRD
			While (cAliasG80)->G80_CODPRD == cCodProd 
				oSecRatLin:Cell('G80_ITENT' ):SetValue((cAliasG80)->G80_ITENT)
				oSecRatLin:Cell('G80_DESENT'):SetValue((cAliasG80)->G3G_DESCR)
				oSecRatLin:Cell('G80_PERC'  ):SetValue((cAliasG80)->G80_PERC )
				oSecRatLin:Cell('G80_VALOR' ):SetValue((cAliasG80)->G80_VALOR)
				nTotal += (cAliasG80)->G80_VALOR
				oSecRatLin:PrintLine()
				(cAliasG80)->(DbSkip())
			EndDo
		EndIf
		oSecRatLin:Finish()
	
		// totalizador da secao
		oSecRatTot:Init()
		oSecRatTot:Cell('G80_VALOR'):SetValue(nTotal)
		oSecRatTot:PrintLine()
		oSecRatTot:Finish()
	
		oSecRatCab:Finish()
	EndDo
	oSecRateio:Finish()
EndIf

(cAliasG80)->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Resumo()

Função responsável por imprimir a seção destinada ao RESUMO DA APURAÇÃO

@sample 	TR001Resumo(oReport, cACodApu)
@param 		oReport - Objeto - TREPORT do relatorio
			cCodApu - Caracter - Código da apuração
@author    Thiago Tavares
@since		07/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Resumo(oReport, cCodApu)

Local oSecTotal  := oReport:Section(8)								// 8
Local oSecTotCab := oReport:Section(8):Section(1)				// 8.1
Local oSecTotLin := oReport:Section(8):Section(1):Section(1)	// 8.1.1
Local oSecTotTot := oReport:Section(8):Section(1):Section(2)	// 8.2.3
Local nTotal     := 0
Local cAliasG6M  := GetNextAlias()
Local cAliasG82  := GetNextAlias()
Local oFont      := TFont():New("Arial", 15, 10, , .T., , , , .T., .F.)

// cabecalho do acordo
TRCell():New(oSecTotal , 'G6M_ACORDO', 'G6O', Upper(STR0014))		// "RESUMO DA APURAÇÃO"			

// linhas da secao - G6M
TRCell():New(oSecTotLin, 'G6M_SEGNEG', 'G6M', STR0027)		// "Seg. Negócio"
TRCell():New(oSecTotLin, 'G6M_TIPOAC', 'G6M', STR0092)		// "Tipo Acordo / Produto"
TRCell():New(oSecTotLin, 'G6M_DESCR' , 'G6M', STR0067)		// "Descrição"
TRCell():New(oSecTotLin, 'G6M_VLACD' , 'G6M', STR0068)		// "Valor"
TRCell():New(oSecTotLin, 'G6M_VLDESC', 'G6M', STR0093)		// "Desconto"
TRCell():New(oSecTotLin, 'G6M_VLTXAD', 'G6M', STR0094)		// "Tx. Adicional"
TRCell():New(oSecTotLin, 'G6M_TOTAL' , 'G6M', STR0069)		// "Total"                

// totalizador da secao
TRCell():New(oSecTotTot, 'G6L_TOTAL' , 'G6L', STR0069)		// "Total"

oReport:SkipLine(1)

BeginSQL Alias cAliasG6M
	SELECT G6L_TOTAL, G6M_SEGNEG, G6M_TIPOAC, G6M_VLACD, G6M_VLDESC, G6M_VLTXAD, G6M_TOTAL 
	FROM %Table:G6L% G6L		
	INNER JOIN %Table:G6M% G6M ON G6M_FILIAL = G6L_FILIAL AND 
                              	  G6M_CODAPU = G6L_CODAPU AND 
                              	  G6M.%notDel% 
	WHERE G6L_FILIAL = %xFilial:G6L% AND 
	      G6L_CODAPU = %Exp:cCodApu% AND
	      G6L.%notDel%
	ORDER BY G6M_SEGNEG, G6M_TIPOAC
EndSQL

// TOTAIS POR SEGMENTO / ACORDOS
oSecTotal:Init()
oSecTotal:PrintLine()

oSecTotCab:Init()
oSecTotLin:Init()
While (cAliasG6M)->(!Eof())
	oSecTotLin:Cell('G6M_SEGNEG'):SetValue(IIF((cAliasG6M)->G6M_SEGNEG == '1', STR0055, IIF((cAliasG6M)->G6M_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
	oSecTotLin:Cell('G6M_TIPOAC'):SetValue((cAliasG6M)->G6M_TIPOAC)
	oSecTotLin:Cell('G6M_DESCR' ):SetValue(AllTrim(Posicione('G8B', 1, xFilial('G8B') + (cAliasG6M)->G6M_TIPOAC, 'G8B_DESCRI')))
	oSecTotLin:Cell('G6M_VLACD' ):SetValue((cAliasG6M)->G6M_VLACD )
	oSecTotLin:Cell('G6M_VLDESC'):SetValue((cAliasG6M)->G6M_VLDESC)
	oSecTotLin:Cell('G6M_VLTXAD'):SetValue((cAliasG6M)->G6M_VLTXAD)
	oSecTotLin:Cell('G6M_TOTAL' ):SetValue((cAliasG6M)->G6M_TOTAL )
	oSecTotLin:PrintLine()
	nTotal := (cAliasG6M)->G6L_TOTAL
	(cAliasG6M)->(DbSkip())
EndDo
(cAliasG6M)->(DbCloseArea())

BeginSQL Alias cAliasG82
	SELECT G6L_TOTAL, G82_SEGNEG, G82_CODPRD, G82_VLPRD, G82_VLDESC, G82_VLTXAD, G82_TOTAL 
	FROM %Table:G6L% G6L		
	INNER JOIN %Table:G82% G82 ON G82_FILIAL = G6L_FILIAL AND 
                              	  G82_CODAPU = G6L_CODAPU AND 
                              	  G82.%notDel% 
	WHERE G6L_FILIAL = %xFilial:G6L% AND 
	      G6L_CODAPU = %Exp:cCodApu% AND
	      G6L.%notDel%
	ORDER BY G82_SEGNEG, G82_CODPRD
EndSQL
	
// TOTAIS POR SEGMENTO / SERVICO PRÓPRIO
While (cAliasG82)->(!Eof())
	oSecTotLin:Cell('G6M_SEGNEG'):SetValue(IIF((cAliasG82)->G82_SEGNEG == '1', STR0055, IIF((cAliasG82)->G82_SEGNEG == '2', STR0056, STR0057)))		// "Corporativo" 		"Eventos"		"Lazer"
	oSecTotLin:Cell('G6M_TIPOAC'):SetValue((cAliasG82)->G82_CODPRD)
	oSecTotLin:Cell('G6M_DESCR' ):SetValue(AllTrim(Posicione('SB1', 1, xFilial('SB1') + (cAliasG82)->G82_CODPRD, 'B1_DESC')))
	oSecTotLin:Cell('G6M_VLACD' ):SetValue((cAliasG82)->G82_VLPRD )
	oSecTotLin:Cell('G6M_VLDESC'):SetValue((cAliasG82)->G82_VLDESC)
	oSecTotLin:Cell('G6M_VLTXAD'):SetValue((cAliasG82)->G82_VLTXAD)
	oSecTotLin:Cell('G6M_TOTAL' ):SetValue((cAliasG82)->G82_TOTAL )
	oSecTotLin:PrintLine()
	(cAliasG82)->(DbSkip())
EndDo
oSecTotLin:Finish()

// TOTAL DA APURAÇÃO
oSecTotTot:Init()
oSecTotTot:Cell('G6L_TOTAL'):SetValue(nTotal)
oSecTotTot:PrintLine()
oSecTotTot:Finish()

oSecTotCab:Finish()
oSecTotal:Finish()
(cAliasG82)->(DbCloseArea())

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001Calc()

Função responsável por retornar os valores dos itens financeiros

@sample 	TR001Calc(cCodApu, cNumId, cIdItem, cNumSeq, cCampo, cClass)
@param 		cCodApu - Caracter - Código da apuração
			cFilApu - Caracter - Filial da apuração
			cNumId - Caracter - código do RV
			cIdItem - Caracter - código do IV
			cNumSeq - Caracter - sequência do IV 
			cCampo - Caracter - nome do campo a ser retornado
			cClass - Caracter - classificação do acordo
@author    Thiago Tavares
@since		10/03/2016
@version	P12
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function TR001Calc(cCodApu, cG48Fil, cNumId, cIdItem, cNumSeq, cCampo, cClass)

Local nRet      := 0
Local cAliasG4C := GetNextAlias()
Local cConInu   := Space(TamSx3("G48_CONINU")[1])

BeginSQL Alias cAliasG4C
	SELECT SUM(G48_VLBASE) AS G48_VLBASE, SUM(G48_VLACD) AS G48_VLACD 
	FROM %Table:G48% G48
	WHERE G48_FILIAL = %Exp:cG48Fil% AND 
	      G48_NUMID  = %Exp:cNumId%  AND 
	      G48_IDITEM = %Exp:cIdItem% AND 
	      G48_NUMSEQ = %Exp:cNumSeq% AND 
	      G48_CLASS  = %Exp:cClass%  AND
	      G48_CODAPU = %Exp:cCodApu% AND
	      G48_STATUS <> '3'          AND
	      G48_CLIFOR = '1'           AND 
	      G48_CONINU = %Exp:cConInu% AND
	      G48.%notDel% 
EndSQL

If (cAliasG4C)->(!Eof())
	If cCampo == 'G48_VLBASE' 
		nRet := (cAliasG4C)->G48_VLBASE
	Else
		nRet := (cAliasG4C)->G48_VLACD
	EndIf
EndIf

(cAliasG4C)->(DbCloseArea())

Return nRet 

//+----------------------------------------------------------------------------------------
/*/{Protheus.doc} TR001PERGT
Função utilizada para preenchimento automatico dos Pergunte

@type 		Function
@author 	Thiago Tavares
@since 		31/08/2016
@version 	12.1.7
/*/
//+----------------------------------------------------------------------------------------
Function TR001PERGT()

Local lRet := .T.

Do Case
	Case Upper(Alltrim(ReadVar())) == 'MV_PAR03'		// APURAÇAO DE
		If !Empty(MV_PAR03) .And. Alltrim(Upper(MV_PAR03)) <> Replicate("Z", TamSx3("G6L_CODAPU")[1])
			MV_PAR04 := MV_PAR03
		ElseIf Empty(MV_PAR03)
			MV_PAR04 := Replicate("Z", TamSx3("G6L_CODAPU")[1])
		EndIf
			
	Case Upper(Alltrim(ReadVar())) == 'MV_PAR05'		// CLIENTE DE
		If !Empty(MV_PAR05) .And. Alltrim(Upper(MV_PAR05)) <> Replicate("Z", TamSx3("A1_COD")[1])
			MV_PAR07 := MV_PAR05
		ElseIf Empty(MV_PAR05)
			MV_PAR07 := Replicate("Z", TamSx3("A1_COD")[1])
		EndIf
			
	Case Upper(Alltrim(ReadVar())) == 'MV_PAR06'		// LOJA DE
		If !Empty(MV_PAR06) .And. Alltrim(Upper(MV_PAR06)) <> Replicate("Z", TamSx3("A1_LOJA")[1])
			MV_PAR08 := MV_PAR06
		ElseIf Empty(MV_PAR06)
			MV_PAR08 := Replicate("Z", TamSx3("A1_LOJA")[1])
		EndIf
			
	Case Upper(Alltrim(ReadVar())) == 'MV_PAR10'		// LOJA DE
		If !Empty(MV_PAR10) .And. MV_PAR10 < MV_PAR09
			Help( , , "TURR001", , STR0100, 1, 0)		// "Datas divergentes."			
			lRet := .F. 
		EndIf
End Case

Return lRet