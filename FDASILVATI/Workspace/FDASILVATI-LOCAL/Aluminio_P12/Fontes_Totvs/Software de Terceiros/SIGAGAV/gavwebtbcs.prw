#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#DEFINE   USERCODE "MSALPHA"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVWEBTBCSºAutor  ³Adilson Soeiro      º Data ³  19/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ SEND the data (titulos) for SISJURI                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao BCS / PROTHEUS-GAV                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVWEBTBCS( aAMBIENT )

Local cKEY		:= ""      
Local oCad		:= ""
Local cRet 		:= ""
Local nContFat	:= 0
Local nContRecs	:= 0
Local aTitFilh	:= {}
Local nCpos		:= 0
Local cURL
Local lManual
Local cEmpresa
Local cFil
//Local cURL	:= SuperGetMv( "MV_BCSWSSRV",.F., "http://vpcprotheus:8080/SisjuriWS/" )+"TitulosWSService" // Endereco URL do servico Web BCS
//Local cURL	:= GetMv("MV_BCSWSSRV")+"TitulosWSService" // Endereco URL do servico Web BCS

// 1o parametro: .T. Manual, .F. Automatico, Empresa, Filial
Default aAMBIENT:= {.T., "YY", "01" }

lManual			:= aAMBIENT[1]
cEmpresa		:= aAMBIENT[2]
cFil			:= aAMBIENT[3]

If !lManual
	RpcSetEnv( cEmpresa, cFil,, 'FIN' )
EndIf


cURL			:= SuperGetMv( "MV_BCSWSSRV",.F., "http://vpcprotheus:8080/SisjuriWS/" )+"TitulosWSService" // Endereco URL do servico Web BCS
oCad			:= WSTitulosWSService():New()
oCad:_URL		:= cURL

DbSelectArea("FU0")
FU0->(dbSetOrder(1)) // FU0_FILIAL + FU0_OK + SEQ + DT VENCIMENTO

// todos os registros que possuem  o campo FU0_OK = "1" estão ativos para serem enviados
cKEY := xFILIAL("FU0") + "1"	// "1" Transferir e "2" OK -Transferido,
								//  "1" Para falhas na comunicacao continua com o mesmo status

// A cada execucao do dbseek(cKey) sera posicionado no inicio do indice
// neste caso todos os regitros ja lidos serao pulados com dbskip( nFalhas ) 
// Observação: A tolerancia de erros no envio de dados inicialmente será de 1 tentantiva podendo ser alterado.
// Os registros inseridos na manutencao do titulo atraves do financeiro,
// serao os ultimos da sequencia, conforme o campo "FU0_SEQ"

If FU0->(dbseek( cKEY ))
	While FU0->(!eof() .AND. AllTrim(FU0->FU0_OK) == '1')
		nPosFat := aScan(aTitFilh, {|x| x[1]+x[2]+x[3] == FU0->(FU0_FATFIL+FU0_FATPRF+FU0_FATNUM)})
		If nPosFat == 0
			aAdd(aTitFilh,{FU0->FU0_FATFIL,;
							FU0->FU0_FATPRF,;
							FU0->FU0_FATNUM})
			nPosFat := aScan(aTitFilh, {|x| x[1]+x[2]+x[3] == FU0->(FU0_FATFIL+FU0_FATPRF+FU0_FATNUM)})
			
			Aadd(aTitFilh[nPosFat],{{VAL(FU0->FU0_CLIENT),;
									VAL(FU0->FU0_LOJA),;
									FU0->FU0_COFINS,;
									FU0->FU0_CSLL,;
									dtos(FU0->FU0_BAIXA),;
									dtos(FU0->FU0_VENCTO),;
									FU0->FU0_DESC,;
									FU0->FU0_INSS,;
									FU0->FU0_IRRF,;
									FU0->FU0_ISS,;
									FU0->FU0_JUROS,;
									Str(FU0->FU0_MOEDA,1),;
									FU0->FU0_MULTA,;
									FU0->FU0_TITNUM + " " + FU0->FU0_TITPAR,;
									FU0->FU0_PIS,;
									0.00,;
									FU0->FU0_VALOR,;
									FU0->FU0_VALLIQ,;
									FU0->FU0_SALDO}})
			Aadd(aTitFilh[nPosFat],{FU0->(RECNO())})									
		Else 
			Aadd(aTitFilh[nPosFat][4],{VAL(FU0->FU0_CLIENT),;
										VAL(FU0->FU0_LOJA),;
										FU0->FU0_COFINS,;
										FU0->FU0_CSLL,;
										dtos(FU0->FU0_BAIXA),;
										dtos(FU0->FU0_VENCTO),;
										FU0->FU0_DESC,;
										FU0->FU0_INSS,;
										FU0->FU0_IRRF,;
										FU0->FU0_ISS,;
										FU0->FU0_JUROS,;
										Str(FU0->FU0_MOEDA,1),;
										FU0->FU0_MULTA,;
										FU0->FU0_TITNUM + " " + FU0->FU0_TITPAR,;
										FU0->FU0_PIS,;
										0.00,;
										FU0->FU0_VALOR,;
										FU0->FU0_VALLIQ,;
										FU0->FU0_SALDO})
			Aadd(aTitFilh[nPosFat][5],FU0->(RECNO()))
		EndIf
			
		FU0->(DbSkip())
	EndDo
EndIf

For nContFat := 1 To Len(aTitFilh)
	oCad:NFILIAL := VAL(aTitFilh[nContFat][1])
	oCad:NNUMEROTITULO := VAL(aTitFilh[nContFat][3])
	For nCpos := 1 To Len(aTitFilh[nContFat][4])
		aAdd( oCad:oWSTitulos:oWSTitulo, WsClassNew("TitulosWSService_titulo") )
		oCad:oWSTitulos:oWSTitulo[nCpos]:NCOD_CLIENTE 			:= aTitFilh[nContFat][4][nCpos][1]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NCOD_LOJA 				:= aTitFilh[nContFat][4][nCpos][2]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NCOFINS 				:= aTitFilh[nContFat][4][nCpos][3]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NCSLL 					:= aTitFilh[nContFat][4][nCpos][4]
		oCad:oWSTitulos:oWSTitulo[nCpos]:CDATA_RECEB 			:= aTitFilh[nContFat][4][nCpos][5]
		oCad:oWSTitulos:oWSTitulo[nCpos]:CDATA_VENC 			:= aTitFilh[nContFat][4][nCpos][6]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NDESCONTO 				:= aTitFilh[nContFat][4][nCpos][7]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NINSS 					:= aTitFilh[nContFat][4][nCpos][8]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NIRRF 					:= aTitFilh[nContFat][4][nCpos][9] 
		oCad:oWSTitulos:oWSTitulo[nCpos]:NISS 					:= aTitFilh[nContFat][4][nCpos][10]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NJUROS 				:= aTitFilh[nContFat][4][nCpos][11]
		oCad:oWSTitulos:oWSTitulo[nCpos]:CMOEDA 				:= aTitFilh[nContFat][4][nCpos][12]	 
		oCad:oWSTitulos:oWSTitulo[nCpos]:NMULTA 				:= aTitFilh[nContFat][4][nCpos][13]
		oCad:oWSTitulos:oWSTitulo[nCpos]:CPARCELA 				:= aTitFilh[nContFat][4][nCpos][14]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NPIS 					:= aTitFilh[nContFat][4][nCpos][15] 
		oCad:oWSTitulos:oWSTitulo[nCpos]:NVALOR_DESPESA			:= aTitFilh[nContFat][4][nCpos][16]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NVALOR_HONORARIOS		:= aTitFilh[nContFat][4][nCpos][17]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NVALOR_TOTAL_RECEBIDO	:= aTitFilh[nContFat][4][nCpos][18]
		oCad:oWSTitulos:oWSTitulo[nCpos]:NSALDO					:= aTitFilh[nContFat][4][nCpos][19]
	Next nCpos
			
	If oCad:INSERECR()
		cRET:=	upper(oCad:creturn)
		conout(oCad:creturn)
		If "SUCESSO" $ Alltrim(cRET) .and. "INCLUS" $ Alltrim(cRET)
			For nContRecs := 1 To Len(aTitFilh[nContFat][5])
				FU0->(DbGoTo(aTitFilh[nContFat][5][nContRecs]))
				FU0->(RecLock("FU0",.F.))
				FU0->FU0_OK := "2"
				FU0->FU0_MSGERRO := "TRANSFERIDO COM SUCESSO"			
				FU0->(MsUnLock())			
			Next nContRecs
		Else
			For nContRecs := 1 To Len(aTitFilh[nContFat][5])
				FU0->(DbGoTo(aTitFilh[nContFat][5][nContRecs]))
				FU0->(RecLock("FU0",.F.))
				FU0->FU0_MSGERRO := Upper(cRet)
				FU0->(MsUnLock())			
			Next nContRecs
			Exit
      	EndIf
	Else
   		For nContRecs := 1 To Len(aTitFilh[nContFat][5])
			FU0->(DbGoTo(aTitFilh[nContFat][5][nContRecs]))
			FU0->(RecLock("FU0",.F.))
			FU0->FU0_MSGERRO := "FALHA -> SERVICO DE RECEBIMENT0/BCS"
			FU0->(MsUnLock())			
		Next nContRecs
		conout(oCad:creturn)
        Exit
	EndIf
Next nContFat


If !lManual

	// - No modo automatico executa o Envio de Despesas
    GAVWSDESP()

    // - Fecha o ambiente antes de encerrrar a Tred
	RpcClearEnv()

EndIf
Return()
