#INCLUDE "TOTVS.CH"
#INCLUDE "CALPLANO.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    	³ GPEM016    ³ Autor ³ Leandro Drumond       	      ³ Data ³ 26/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Calculo do Plano de Saude                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM016()                                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico ( DOS e Windows )                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Leandro Dr.  ³07/02/2012³M12RH01         ³Unificacao da Folha.                  		³±±
±±³				³		   ³RHU210_03_07	³Calculo do Plano de Saude por Roteiro		³±± 
±±³Raquel Hager ³05/06/2014³TPTBN8     	 	³Inclusao de replicas versao 11  com itens  ³±±
±±³             ³          ³                ³do eSocial.					            ³±±
±±³Renan Borges ³28/08/2014³TQGQIE          ³Ajuste para informar que foi calculado a   ³±±
±±³				³		   ³				³co-participação ou reembolso, mesmo quando ³±±
±±³				³		   ³				³já tenha acabado o período deste plano,    ³±±
±±³				³		   ³				³verificando se o plano de saude está na ta-³±±
±±³				³		   ³				³bela de histórico de alterações de planos  ³±±
±±³				³		   ³				³de saude (RHN).                            ³±±
±±³Cícero Alves ³20/07/2015³TSMTCS          ³Alteração para permitir mais de um plano 	³±±
±±³				³		   ³				³com o mesmo tipo e fornecedor.				³±±
±±³Allyson M    ³01/09/2015³TTBHWJ          ³Ajuste no calculo de plano do tipo 5 (faixa³±±
±±³				³		   ³				³salarial/etaria) p/ verificar a faixa certa³±±
±±³Raquel H     ³12/01/2016³TTYXXD          ³Ajuste na geracao de log para dependente   ³±±
±±³				³		   ³				³ de acordo com campo RB_PLSAUDE.           ³±±
±±³Raquel H     ³14/01/2016³TTYXXD          ³Ajuste na geracao de log para dependente   ³±±
±±³				³		   ³				³para verificar todos os dependentes.       ³±±
±±³Raquel H     ³02/02/2016³TUGBDW          ³Ajuste na geracao de log para dependente   ³±±
±±³				³		   ³				³para verificar todos dependentes e depois  ³±±
±±³				³		   ³				³a tabela de planos ativos para dependentes.³±±
±±³Raquel H     ³11/02/2016³TUGBDW          ³Ajuste na geracao de log para dependente.  ³±±
±±³Flavio C     ³05/07/2016³TVO417          ³Transformando functions em fórmulas-CALCPLS³±±
±±³Allyson M    ³18/01/2017³MRH-1404        ³Ajuste p/ cálculo de valor fixo			³±±
±±³Cecília C.   ³12/07/2017³DRHPAG-3642³Ajuste no cálculo do plano de saúde por fai-³±±
±±³				³		   ³				³xa etária para acessar corretamente a tabela³±±
±±³				³		   ³				³S009.                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM016()
Local aArea	:= GetArea()

Gpem020() //Chama a rotina de calculo

RestArea(aArea)
	
Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fChkPlano      ³Autor³  Leandro Drumond  ³ Data ³26/03/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Valida se funcionario possui plano de saude                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Calculo do Plano de Saude                                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fChkPlano()
Local aArea 	:= GetArea()
Local cMesAtual	:= ""
Local cRotAux	:= ""
Local lRet		:= .F.

Static aPerAtual := {}
Static cFilAux	 := ""

DbSelectArea("RHK")

If!( DbSeek(SRA->RA_FILIAL + SRA->RA_MAT ) ) //Se não encontrar na RHK procura na RHN, histórico de planos de saudes.
	DbSelectArea("RHN")
	DbSetOrder(1)
	If DbSeek(SRA->RA_FILIAL + SRA->RA_MAT) //Procura na RHN se há um histórico referente a um plano de saúde expirado.
		While !Eof() .and. RHN->RHN_FILIAL + RHN->RHN_MAT == SRA->RA_FILIAL + SRA->RA_MAT
			If (RHN->RHN_OPERAC + RHN->RHN_TPALT == "2" + "04")
				lRet := .T.
			EndIf
			DbSkip()
		EndDo
	EndIf
	If !lRet
		If SRA->RA_PLSAUDE == "1"
			AddLogExecRot( Substr(SRA->RA_FILIAL + "  " + SRA->RA_MAT + "-" + SRA->RA_NOME,1,45) + " - " + OemToAnsi(STR0038))		//"Cadastro de funcionários com informação de que funcionário possui plano de saúde, porém não existe plano ativo." 
		EndIf	
		Return(.F.)
	Endif
EndIf

RestArea(aArea)

Return(.T.)

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fDelCalcPlan   ³Autor³  Leandro Drumond  ³ Data ³26/03/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Deletar o Calculo anterior da Competencia a Calcular        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Calculo do Plano de Saude                                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fDelCalcPlan()

Local aArea := GetArea()
Local cQuery
Local cNameDB
Local cDelet
Local cSqlName := InitSqlName( "RHR" )
 		
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³O banco DB2 nao aceita o nome da tabela apos o comando DELETE			 ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cNameDB	:= Upper(TcGetDb())
  		
cQuery := "DELETE " 
		
If TcSrvType() != "AS/400" .And. !( cNameDB $ "INFORMIX" ) 
	cDelet 		:= "RHR.D_E_L_E_T_ = ' ' " 
ElseIf ( cNameDB $ "INFORMIX" )
   		cDelet		:= cSqlName +  ".D_E_L_E_T_ = ' ' "
   	Else		
	cDelet 		:= "RHR.@DELETED@ = ' ' "
EndIf
              	   		
If !( cNameDB $ "DB2_ORACLE_INFORMIX_POSTGRES" )
	cQuery += cSqlName
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³O Informix precisa do nome da tabela ao inves do Alias no comando DELETE³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ( cNameDB $ "INFORMIX" )
	cQuery += " FROM " + cSqlName
Else
	cQuery += " FROM " + cSqlName + " RHR"
	cSqlName := "RHR"
EndIf

cQuery += " WHERE " + cSqlName + ".RHR_FILIAL = '" + SRA->RA_FILIAL + "'"
cQuery += " AND " + cSqlName + ".RHR_MAT = '" + SRA->RA_MAT + "'"
cQuery += " AND " + cSqlName + ".RHR_COMPPG = '" + cAnoMes + "'" 
cQuery += " AND " + cDelet 

TcSqlExec( cQuery )

RestArea( aArea )

Return( .T. )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fLogPLS       ³Autor³  Leandro Drumond  ³ Data ³26/03/2013³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Grava Log Calculo Plano Saude								        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Calculo do Plano de Saude                                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fLogPLS(aLog)
Local aArea			:= GetArea()
Local aTitle		:= {}
Local nX			:= 0

Aadd( aTitle, OemToAnsi( STR0009 ))	// "Tabela nao Cadastrada ou Valores fora da Faixa" 
Aadd( aTitle, OemToAnsi( STR0018 ))	// "Dependentes e Agregados não calculados"
Aadd( aTitle, OemToAnsi( STR0026 ))	// "Titular possui mais de um plano com mesmo Fornecedor"
Aadd( aTitle, OemToAnsi( STR0028 ))	// "Titular possui plano de saúde com Período Inicial e Final divergente do Mês e Ano do cálculo" 
Aadd( aTitle, OemToAnsi( STR0027 ))	// "Titular nao possui plano de saúde ativo para o Mês e Ano do cálculo"
Aadd( aTitle, OemToAnsi( STR0034 ))	// "Co-participação ou reembolso calculado mesmo com plano de saude expirado"

If !Empty(aLog[1])
	AddLogExecRot( aTitle[1] )
	For nX := 1 to Len(aLog[1])
		AddLogExecRot( aLog[1][nX])
	Next nX
EndIf

If !Empty(aLog[2])
	AddLogExecRot( aTitle[2] )
	For nX := 1 to Len(aLog[2])
		AddLogExecRot( aLog[2][nX])
	Next nX
EndIf

If !Empty(aLog[3])
	AddLogExecRot( aTitle[3] )
	For nX := 1 to Len(aLog[3])
		AddLogExecRot( aLog[3][nX])
	Next nX
EndIf

If !Empty(aLog[4])
	AddLogExecRot( aTitle[4] )
	For nX := 1 to Len(aLog[4])
		AddLogExecRot( aLog[4][nX])
	Next nX
EndIf

If !Empty(aLog[5])
	AddLogExecRot( aTitle[5] )
	For nX := 1 to Len(aLog[5])
		AddLogExecRot( aLog[5][nX])
	Next nX
EndIf

If !Empty(aLog[6])
	AddLogExecRot( aTitle[6] )
	For nX := 1 to Len(aLog[6])
		AddLogExecRot( aLog[6][nX])
	Next nX
EndIf

RestArea(aArea)

Return .T.

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fCalcPlano		³Autor³  Mauricio Takakura³ Data ³17/10/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Efetuar o Calculo e Retornar  apenas o valor                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³CALPLANO                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fCalcPlano( nTipo, cTpForn, cCodForn, cTpPlan, cCodPlan, dDtRef, dDtNasc, nVlrFunc, nVlrEmpr, cFilProc )
Local cTab
Local cTpLogForn
Local cTpLogPlano

Local lRet 			:= .T.
Local lCarTabFol 	:= .T.

Local nLinha
Local nLinTab
Local nColVlr
Local nColPorc
Local nColTeto
Local nBusca
Local nValor
Local nPercentual
Local nTeto	
Local nSal			:= 0

If cTpForn == "1"		// Assistencia Medica 
    If cTpPlan == "1"
		cTab := "S008"
	ElseIf cTpPlan == "2"
		cTab := "S009"
	ElseIf cTpPlan == "3"
		cTab := "S028"
	ElseIf cTpPlan == "4"
		cTab := "S029"  
	ElseIf cTpPlan == "5"
		cTab := "S059"  		
	EndIf
	cTpLogForn := OemToAnsi( STR0011 ) // "Assistência Medica" 
Else					// Assistencia Odontologica 
    If cTpPlan == "1"
		cTab := "S013"
	ElseIf cTpPlan == "2"
		cTab := "S014"
	ElseIf cTpPlan == "3"
		cTab := "S030"
	ElseIf cTpPlan == "4"
		cTab := "S031"  
	ElseIf cTpPlan == "5"
		cTab := "S060"  
	EndIf
	cTpLogForn := OemToAnsi( STR0012 ) // "Assistência Odontologica" 
EndIf

    //Ajuste para verificar se utiliza salario base ou salario incorporado
If !P_SALINC
	If (SRA->RA_CATFUNC = "H")
		nBusca := SRA->RA_HRSMES * SRA->RA_SALARIO
	Else
		nBusca := nSalMes
	EndIf
Else
	nBusca := nSalMes
EndIf

// Se for por Faixa Etaria, calcular a idade //
If cTpPlan == "2" 
	nBusca := Year( dDtRef ) - Year( dDtNasc )
 	If Month( dDtNasc ) > Month( dDtRef )
    	nBusca--
	EndIf
EndIf
  	
If cTpPlan == "1" .or. cTpPlan == "2"

	If nTipo == 1 // Titular 
		nColVlr 	:= 7
		nColPorc	:= 10
	ElseIf nTipo == 2 // Dependente
		nColVlr 	:= 8
		nColPorc	:= 11
	ElseIf nTipo == 3 // Agregado
		nColVlr 	:= 9
		nColPorc	:= 12
	EndIf

	nLinTab := 0
	If ( nLinha := fPosTab( cTab, cCodForn, "=", 13, cCodPlan, "=", 4, , , @nLinTab, lCarTabFol, cFilProc, nBusca, "<=", 6 ) ) > 0
			nValor 		:= fTabela(cTab,nLinha,nColVlr,,cFilProc)
			nPercentual := fTabela(cTab,nLinha,nColPorc,,cFilProc) / 100
			nVlrFunc  	:= Round( nValor * nPercentual, 2 )		// Arredondamento para nao dar diferenca entre calculo e valor total do plano
			nVlrEmpr	:= nValor - nVlrFunc
	EndIf
	
	If cTpPlan == "1"
		cTpLogPlano := OemToAnsi( STR0014 ) //"Faixa Salarial" 
	ElseIf cTpPlan == "2" 
		cTpLogPlano := OemToAnsi( STR0015 ) //"Faixa Etaria" 
	EndIf

ElseIf cTpPlan == "3"
	cTpLogPlano := OemToAnsi( STR0016 ) //"Valor Fixo" 
	If nTipo == 1 // Titular 
		nColVlr 	:= 6
		nColPorc	:= 9 
	ElseIf nTipo == 2 // Dependente
		nColVlr 	:= 7
		nColPorc	:= 10
	ElseIf nTipo == 3 // Agregado
		nColVlr 	:= 8
		nColPorc	:= 11
	EndIf

	nLinTab := 0
	If ( nLinha := fPosTab( cTab, cCodForn, "=", 12, cCodPlan, "=", 4, , , @nLinTab, lCarTabFol, cFilProc ) ) > 0
		nValor		:= fTabela(cTab,nLinha,nColVlr,,cFilProc)
		nPercentual	:= fTabela(cTab,nLinha,nColPorc,,cFilProc)
		nVlrFunc	:= nPercentual
		nVlrEmpr	:= nValor - nPercentual
	EndIf
ElseIf cTpPlan == "4"
	cTpLogPlano := OemToAnsi( STR0017 ) //"Porcentagem sobre Salario" 
	If nTipo == 1 // Titular 
		nColVlr 	:= 6
		nColPorc	:= 9 
		nColTeto	:= 10
	ElseIf nTipo == 2 // Dependente
		nColVlr 	:= 7
		nColPorc	:= 11
		nColTeto	:= 12
	ElseIf nTipo == 3 // Agregado
		nColVlr 	:= 8
		nColPorc	:= 13
		nColTeto	:= 14
	EndIf

	nLinTab := 0
	If ( nLinha := fPosTab( cTab, cCodForn, "=", 15, cCodPlan, "=", 4, , , @nLinTab, lCarTabFol, cFilProc ) ) > 0
		If ( nLinha := fPosTab(cTab, cCodPlan,"=",4,,,,,nLinTab,,,cFilProc) ) > 0

			// nValor eh o valor do plano de saude a pagar
			nValor		:= fTabela(cTab,nLinha,nColVlr,,cFilProc)

			nPercentual	:= fTabela(cTab,nLinha,nColPorc,,cFilProc) / 100
			nTeto		:= fTabela(cTab,nLinha,nColTeto,,cFilProc)

			// O valor a pagar do funcionario eh sobre o salario do mes
			nVlrFunc	:= ( nBusca * nPercentual )

			If nVlrFunc > nTeto
				nVlrFunc := nTeto
			EndIf

			nVlrEmpr := nValor - (If( nVlrFunc <= nTeto, nVlrFunc, nTeto )) 
		EndIf
	EndIf 
ElseIf cTpPlan == "5"   
	cTpLogPlano := OemToAnsi( STR0033 ) //"Salarial/Etaria"
	If nTipo == 1 // Titular 
		nColVlr 	:= 8
		nColPorc	:= 11
	ElseIf nTipo == 2 // Dependente
		nColVlr 	:= 9
		nColPorc	:= 12
	ElseIf nTipo == 3 // Agregado
		nColVlr 	:= 10
		nColPorc	:= 13
	EndIf

	nLinTab := 0
	If ( nLinha := fPosTab( cTab, cCodForn, "=", 14, cCodPlan, "=", 4, , , @nLinTab, lCarTabFol, cFilProc ) ) > 0
		nSal	:= nBusca
		nBusca := Year( dDtRef ) - Year( dDtNasc )
        If Month( dDtNasc ) > Month( dDtRef )
             nBusca--
		EndIf		
		If ( nLinha := fPosTab(cTab, cCodPlan, "=", 4, nSal, "<=", 6, Nil, @nLinTab, Nil, Nil, cFilProc, nBusca, "<=", 7 ) ) > 0
			nValor 		:= fTabela(cTab,nLinha,nColVlr,,cFilProc)
			nPercentual := fTabela(cTab,nLinha,nColPorc,,cFilProc) / 100
			nVlrFunc  	:= Round( nValor * nPercentual, 2 )		// Arredondamento para nao dar diferenca entre calculo e valor total do plano
			nVlrEmpr	:= nValor - nVlrFunc
		EndIf
	EndIf
		
EndIf	 
	
If nLinha == 0
	aAdd( aLog[1], Substr(SRA->RA_FILIAL + "  " + SRA->RA_MAT + "-" + SRA->RA_NOME,1,45) + " - " + ;
					cTpLogForn + " - " +; //"Assistencia Medica" ou "Assistencia Odontologica"
					cTpLogPlano + " - " +; // "Faixa Salarial" ou "Faixa Etaria" ou "Valor Fixo" ou "Porcentagem sobre Salario"
					OemToAnsi(STR0010) + " " + cCodPlan  ) //"Codigo 
	lRet := .F.
EndIf

// Apos Primeira Carga, atualiza para .F. para nao carregar a cada funcionario
lCarTabFol := .F.

Return( lRet )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fGravaCalc		³Autor³  Mauricio Takakura³ Data ³17/10/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gravacao do calculo                                         ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³CALPLANO                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fGravaCalc(cOrigem, cCodDepAgr, cTipoLan, cTpForn, cCodForn, cTpPlan, cPlano, cPD, nVlrFun, nVlrEmp, lCopReemb )
Local aArea		:= GetArea()
Local lRHRTipo	:= RHR->( FieldPos( "RHR_TIPO" ) # 0 )

DEFAULT lCopReemb := .F.	// Coparticipacao/Reembolso - Padrao eh False, pois esta var somente vira com True para regs da Tab. RHO

DbSelectArea( "RHR" )
DbSetOrder( 1 )
DbSeek( SRA->RA_FILIAL + SRA->RA_MAT + 	cAnoMes + cOrigem + cCodDepAgr + cTipoLan + cTpForn + cCodForn + cTpPlan + cPlano + cPD, .F. )

If Eof()
	RHR->( RecLock( "RHR" , .T. ) )
	RHR->RHR_FILIAL := SRA->RA_FILIAL
	RHR->RHR_MAT 	:= SRA->RA_MAT
Else
	RHR->( RecLock( "RHR" , .F. ) )
EndIf

RHR->RHR_DATA 		:= dDataBase
RHR->RHR_ORIGEM 	:= cOrigem
RHR->RHR_CODIGO		:= cCodDepAgr
RHR->RHR_TPLAN		:= cTipoLan
RHR->RHR_TPFORN		:= cTpForn
RHR->RHR_CODFORN	:= cCodForn
RHR->RHR_TPPLAN		:= cTpPlan
RHR->RHR_PLANO		:= cPlano
RHR->RHR_PD			:= cPD

// Qdo for informacao de Coparticipacao/Reembolso, deve-se somar os valores lancados na tabela RHO
If lCopReemb
	RHR->RHR_VLRFUN	+= nVlrFun
	RHR->RHR_VLREMP	+= nVlrEmp
Else
	RHR->RHR_VLRFUN	:= nVlrFun
	RHR->RHR_VLREMP	:= nVlrEmp
EndIf

RHR->RHR_COMPPG		:= cAnoMes 

// Grava novo Campo RHR_Tipo = 1-Calculado
If lRHRTipo
	RHR->RHR_TIPO := "1"
EndIf

MsUnlock()

RestArea( aArea )

Return( .T. )
