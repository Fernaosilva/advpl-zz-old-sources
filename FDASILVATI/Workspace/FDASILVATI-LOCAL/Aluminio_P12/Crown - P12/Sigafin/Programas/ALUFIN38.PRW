#include "protheus.ch"

// Colocar as linhas abaixo no APPSERVER.INI
// [ONSTART]
// jobs=MOEDA2
// ;Tempo em Segundos 86400=24 horas
// RefreshRate=86400  
//
// [MOEDA2]
// main=U_ALUFIN38
// Environment=ALUMINIO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFIN38 ³ Autor ³ Felipe Geraldo        ³ Data ³ 30/09/2014   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza Moeda 2 para o dia seguinte conforme BCB		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PROJETO A010/14 - Atualizacao da PTAX na tabela de preco de    ³±±
±±³          ³ exportacao - Chamado 306119                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista   ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³28/10/14³ 307796³ATUALIZA TAXA DE MOEDA CDI COM DADOS DO SITE ³±±
±±³            ³        ³       ³CETIP                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³01/12/14³ 310385³ ATUALIZA MOEDA4 E MOEDA6                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³09/12/14³ 310805³ Atualiza a taxa para o dia seguinte         ³±±
±±³Geraldo     ³        ³       ³											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³20/01/14³ 308556³ Atualiza a TAXA do dolar no EIC             ³±±
±±³            ³        ³       ³											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³03/02/15³ 312564³ ATUALIZA MOEDAS PARA O PROXIMO MES COMPLETO ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³24/04/15³ 318530³ ATUALIZA MOEDAS ATE O FIM DO MES            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³20/04/16³ 346780³ Melhorias na rotina.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³09/05/16³ 346780³ATUALIZA 60 DIAS A TAXA DA MOEDA NO ULTIMO   ³±±
±±³            ³        ³       ³DIA DO MES.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN38()

//VARIAVEIS PRIVADAS
Private lAuto     := .F.
Private _lTemAtu  := .F.
Private nValDolar := 0
Private nValReal  := 1.000000 
// Alex Borges - 20/04/16 - Chamado 346780
Private cEOL      := CHR(13)+CHR(10)
Private aErros    := {}  
Private cEmails   := ""


//TESTE SE ESTA SENDO EXECUTADO PELO MENU
If	Select("SX2") == 0						
	RPCSetType( 3 )						//Não consome licensa de uso
	RpcSetEnv("01","01",,,,GetEnvServer(),{ "SM2" })
	sleep( 5000 )						//Aguarda 5 segundos para que as jobs IPC subam.
	//ConOut("Atualizando Moeda 2... " + DtoC(DATE()) + " - " + Time()) // Alex Borges - 20/04/16 - Chamado 346780
	ConOut("Inicio Execucao  ALUFIN38 -" + DtoC(DATE()) + " - " + Time())
	lAuto := .T.
EndIf

If	( ! lAuto )

	LjMsgRun(OemToAnsi("Atualização de Moedas On-line BCB"),,{|| FIN38RUN()} )
	LjMsgRun(OemToAnsi("Atualização da Taxa CDI "),,{|| FIN38CDI()} ) //RICARDO LIMA - 28/10/14

	//MENSAGEM FINAL
	If _lTemAtu
		Aviso("Moedas atualizadas","Moedas atualizadas para a data: " + DtoC(dDataBase),{"Ok"})
	Else
		Aviso("Não Houve Atualização","Arquivo não disponível no BCB para a data: " + DtoC(dDataBase),{"Ok"})
	EndIf
	
Else

	FIN38RUN()
	FIN38CDI() //RICARDO LIMA - 28/10/14
	
	//MENSAGEM FINAL
	If _lTemAtu
		ConOut("Moedas atualizadas para a data: " + DtoC(dDataBase) + " - " + Time())
	Else
		ConOut("Não houve atualização pois o arquivo não esta disponivel no BCB para a data: " + DtoC(dDataBase) )
	EndIf
	
EndIf

// Alex Borges - 20/04/16 - Chamado 346780
If Len(aErros) > 0
    
    cEmails := GETMV("CE_MAILMOE")
    
    _cMensag := "Segue motivo(s): " + cEOL + cEOL
    
    For i:= 1 To Len(aErros) 
		_cMensag += aErros[i]
	Next
	
	If	( lAuto )
		Conout("Enviando email com a lista de erros...")
		U_EnviaEml( cEmails, , "Atualização Automatica de Moeda - Protheus", _cMensag ,, .F. )
	Else
		Processa({||U_EnviaEml( cEmails, , "Atualização Automatica de Moeda - Protheus", _cMensag ,, .F. )}, "Envio de E-Mail", "Preparando e-mail para envio")
	EndIf
	
EndIf

If	( lAuto )
	RpcClearEnv() //Libera o Environment
	ConOut("Fim Execucao  ALUFIN38 -" + DtoC(DATE()) + " - " + Time()) // Alex Borges - 20/04/16 - Chamado 346780
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN38RUN ³ Autor ³ Felipe Geraldo        ³ Data ³ 30/09/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta/Visualiza de Tabela de Frete                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN38RUN()

//VARIAVEIS LOCAIS
Local cFile, cTexto, nLinhas, cLinha, cData, cCompra, cVenda
Local _nVezAtu := 0  // Ricardo Lima - 24/04/15
Local _nDtBsMes := dDataBase + 30

//NOME DO ARQUIVO PARA DOWNLOAD
cFile := Dtos(dDataBase) + ".csv" 

//FAZ DOWNLOAD DO ARQUIVO DO BCB
cTexto := HttpGet("http://www4.bcb.gov.br/Download/fechamento/" + cFile)

//SE VIA SCHEDULE GRAVA NO CONSOLE.LOG
If	( lAuto )
	ConOut("Downloading from BCB " + cFile + " In " + Dtoc(dDataBase) )
EndIf

//SE DOWNLOAD ESTA OK
If ! Empty(cTexto)

	nLinhas := MLCount(cTexto, 81) //Qtde de linhas
	
	For j:=1 to nLinhas

		cLinha	:= Memoline(cTexto,81,j) //Linha inteira do arquivo
		cData  	:= Substr(cLinha,1,10)   //Data da linha do arquivo
		cCompra := StrTran(Substr(cLinha,22,10),",",".") //Caso a empresa use o Valor de Compra nas linhas abaixo substitua por esta variável
		cVenda  := StrTran(Substr(cLinha,33,10),",",".") //Para conversão interna nas empresas normalmente usa-se Valor de Venda
	
		If	( Substr(cLinha,12,3)=="220" )	//Seleciona o Valor do Dolar
			nValDolar := Val(cVenda)
			_lTemAtu  := .T.
			Exit
		EndIf

	Next

Else // Alex Borges - 20/04/16 - Chamado 346780
	cMsg := "Não foi possivel conectar ao Banco Central, portanto a taxa não será atualizada no Protheus"
	AAdd(aErros, cMsg + cEOL )
Endif     

//SE TEM ATUALIZACAO A SER FEITA
If _lTemAtu

	// RICARDO LIMA - 03/02/15
	// verifica se e o ultimo dia util do mes
	if LastDay(dDataBase, 2) == dDataBase
	    
	    _dUltDia := LastDay( dDataBase ) + 1
	    	  
	    // Ricardo Lima - 09/05/16	  
		FIN38GRV( ( (LastDay(_dUltDia) - _dUltDia) + 1 ) + (LastDay(_nDtBsMes) - dDataBase) ) // RICARDO LIMA - 03/02/15 - SE FOR PRIMEIRO DIA UTIL PROJETA PARA O MES A TAXA  	  
	//elseIf Dow(dDataBase) == 6  //VERIFICA SE EH SEXTA FEIRA
	//	FIN38GRV(4) //Felipe - 09/12/14 - GRAVA OS DADOS PARA OS 4 PROXIMOS DIAS (SEXTA/SABADO/DOMINGO/SEGUNDA)
	Else
		// Ricardo Lima - 09/05/16	
		_nVezAtu := (LastDay(_nDtBsMes) - dDataBase) + 1  // Ricardo Lima - 24/04/15
		FIN38GRV(_nVezAtu) //Felipe - 09/12/14 - GRAVA OS DADOS PARA O DIA E O DIA SEGUINTE
	EndIf

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN38GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 30/09/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava as taxas no SM2										³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN38GRV(_nQuant)

//VARIAVES LOCAIS
Local _nDtAux   := 0
Default _nQuant := 1

//QTDE DE DIAS A SEREM GRAVADOS
For _nI:=1 to _nQuant

	//GRAVA SM2 - MOEDA
	dbSelectArea("SM2")
	SM2->(dbSetorder(1))
	If SM2->(dbSeek(Dtos(dDatabase+_nDtAux)))
		Reclock("SM2",.F.)
	Else
		Reclock("SM2",.T.)
		SM2->M2_DATA := dDatabase+_nDtAux
	EndIf
	SM2->M2_MOEDA1 := nValReal  //REAL
	SM2->M2_MOEDA2 := nValDolar //DOLAR

	//RICARDO LIMA - 01/12/14
	SM2->M2_MOEDA3 := 0.8287
	SM2->M2_MOEDA4 := nValDolar
	SM2->M2_MOEDA6 := nValDolar

	SM2->M2_INFORM := "S"
	MsUnlock("SM2")	
	
	//GRAVA CTP - CAMBIO MOEDA 1
	dbSelectArea("CTP")
	CTP->(dbSetorder(1))
	If CTP->(dbSeek(xfilial("CTP")+Dtos(dDatabase+_nDtAux)+"01"))	//REAL
		RecLock("CTP",.F.)		
	Else
		RecLock("CTP",.T.)
		CTP->CTP_DATA	:= dDatabase+_nDtAux
	EndIf
	CTP->CTP_MOEDA	:= "01"
	CTP->CTP_TAXA	:= nValReal
	CTP->CTP_BLOQ	:= "2"
	MsUnlock("CTP")
	
	//GRAVA CTP - CAMBIO MOEDA 2
	If CTP->(dbSeek(xfilial("CTP")+Dtos(dDatabase+_nDtAux)+"02"))	//DOLAR
		RecLock("CTP",.F.)
	Else
		RecLock("CTP",.T.)
		CTP->CTP_DATA	:= dDatabase+_nDtAux
	EndIf
	CTP->CTP_MOEDA	:= "02"
	CTP->CTP_TAXA	:= nValDolar
	CTP->CTP_BLOQ	:= "2"
	MsUnlock("CTP")
	
	//GRAVA CTP - CAMBIO MOEDA 3
	If CTP->(dbSeek(xfilial("CTP")+Dtos(dDatabase+_nDtAux)+"03"))	//UFIR
		RecLock("CTP",.F.)
	Else
		RecLock("CTP",.T.)
		CTP->CTP_DATA	:= dDatabase+_nDtAux
	EndIf
	CTP->CTP_MOEDA	:= "03"
	CTP->CTP_TAXA	:= 0.8287
	CTP->CTP_BLOQ	:= "2"
	MsUnlock("CTP")

	//GRAVA CTP - CAMBIO MOEDA 4
	If CTP->(dbSeek(xfilial("CTP")+Dtos(dDatabase+_nDtAux)+"04"))	//DOLAR
		RecLock("CTP",.F.)
	Else
		RecLock("CTP",.T.)
		CTP->CTP_DATA	:= dDatabase+_nDtAux
	EndIf
	CTP->CTP_MOEDA	:= "04"
	CTP->CTP_TAXA	:= nValDolar
	CTP->CTP_BLOQ	:= "2"
	MsUnlock("CTP")
    
    // Alex Borges - 20/01/14 - 308556
    // Atualiza a taxa do dolar na tabela de cotação de moedas do EIC
    dbSelectArea("SYE")
    SYE->(dbSetorder(1))
    If SYE->(dbSeek(xFilial("SYE")+Dtos(dDatabase+_nDtAux)+"US$"))
    	SYE->(RecLock("SYE",.F.))
    Else
    	SYE->(RecLock("SYE",.T.))
    	SYE->YE_FILIAL = xFilial("SYE")
    EndIf
	SYE->YE_DATA    := dDatabase+_nDtAux
	SYE->YE_MOEDA   := "US$"
	SYE->YE_VLCON_C := nValDolar
	SYE->YE_VLFISCA := nValDolar	
	SYE->(MsUnlock("SYE"))
	
	_nDtAux++
		
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN38CDI ³ Autor ³ Ricardo Lima          ³ Data ³ 28/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza Moeda CDI com dados do site cetip por FTP           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN38CDI()

Local _aRetCDI := {}
Local _nNumDia := 1
Local _dUltDia := date()

//Consulta ftp da empresa cetip e traz a taxa cdi
_aRetCDI := FIN38ACDI()

If Len(_aRetCDI) > 0  // Alex Borges - 20/04/16 - Chamado 346780
	
	// RICARDO LIMA - 03/02/15
	// Verifica se eh o ultimo dia util do mes
	if LastDay(dDataBase, 2) == dDataBase
		_dUltDia := LastDay(dDataBase) +1
		_nNumDia := (( LastDay(_dUltDia) - _dUltDia ) + 1 ) + (LastDay(dDataBase) - dDataBase)
		_aRetCDI[2] := dtos(dDataBase)
	endif
	
	// RICARDO LIMA - 03/02/15
	for c := 1 to _nNumDia
		//Grava a taxa cdi
		If Len(_aRetCDI) = 2
			if c <> 1
				_aRetCDI[2] := dtos(stod(_aRetCDI[2]) + 1)
			endif
			
			if Dow( STOD(_aRetCDI[2]) ) == 7 .or. Dow( STOD(_aRetCDI[2]) ) == 1
				_aRetCDI[2] := dtos(stod(_aRetCDI[2]) + 1)
				loop
			endif
			
			//GRAVA SM2 - MOEDA CDI
			dbSelectArea("SM2")
			SM2->(dbSetorder(1))
			If SM2->(dbSeek( _aRetCDI[2] ))
				Reclock("SM2",.F.)
			Else
				Reclock("SM2",.T.)
				SM2->M2_DATA := StoD(_aRetCDI[2])
			EndIf
			SM2->M2_MOEDA5 := _aRetCDI[1]  //MOEDA 5
			SM2->M2_A_CDI  := _aRetCDI[1]  //CDI
			SM2->M2_INFORM := "S"
			MsUnlock("SM2")
			
			//GRAVA CTP - CAMBIO MOEDA 5
			dbSelectArea("CTP")
			CTP->(dbSetorder(1))
			If CTP->(dbSeek(xfilial("CTP")+ _aRetCDI[2] + "05"))	//MOEDA 5
				RecLock("CTP",.F.)
			Else
				RecLock("CTP",.T.)
				CTP->CTP_DATA := StoD(_aRetCDI[2])
			EndIf
			CTP->CTP_MOEDA	:= "05"
			CTP->CTP_TAXA	:= _aRetCDI[1]
			CTP->CTP_BLOQ	:= "2"
			MsUnlock("CTP")
			
		EndIf
	next
	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN38ACDI³ Autor ³ Ricardo Lima          ³ Data ³ 28/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta Moeda CDI no site cetip por FTP                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

STATIC FUNCTION FIN38ACDI

Local cServer := 'ftp.cetip.com.br'  //'ftp.cetip.com.br/MediaCDI/'
Local cDir    := ""
Local lConnected := .F.
Local cdir  := "\Temp\" 
Local nBtLidos
Local nHdl
Local nTamLin := 9 
Local cBuffer := ""
Local _aRet := {}
Local aRetDir := {}

//Conecta no ftp
lConnected := FTPCONNECT( cServer )

If lConnected

	//muda para a pasta com dados cdi
	FTPDIRCHANGE( "/MediaCDI" )

	aRetDir := FTPDIRECTORY( "*.TXT" , )

	For a:=1 to len(aRetDir) 
	Next
	
	//download do arquivo com dados do cdi
	FTPDownLoad(lower(cdir + aRetDir[a-1][1]),lower(aRetDir[a-1][1]))


	//Grava dados no buffer
	nHdl := fOpen(cdir + aRetDir[a-1][1],68)
	nBtLidos := fRead(nHdl,@cBuffer,nTamLin)
	
	//Grava array com dados de data e cdi
	_aRet := { val( substr( RIGHT(cBuffer, 4),1,2) +"."+ substr( RIGHT(cBuffer, 4),3,2) ) , lower( substr(aRetDir[a-1][1],1,8) ) }
	
	//DESCONECTA DO FTP
	FTPDISCONNECT()

Else // Alex Borges - 20/04/16 - Chamado 346780
	
	cMsg := "Não foi possivel conectar no FTP da CETIP, portanto a taxa CDI não será atualizada no Protheus"
	
	If	( ! lAuto )
		Aviso(cMsg ,"Cetip não atualizada na data: " + DtoC(dDataBase),{"Ok"})
	Else
		ConOut(cMsg+". Cetip não atualizada na data: " + DtoC(dDataBase) )
	EndIf
	
	AAdd(aErros, cMsg + cEOL )

EndIf

Return _aRet
