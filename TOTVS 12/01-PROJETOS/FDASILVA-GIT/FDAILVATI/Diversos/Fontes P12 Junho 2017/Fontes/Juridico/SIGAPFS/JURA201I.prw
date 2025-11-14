#include "protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA201I
Retorna a data máxima para emissão da fatura desta pré, baseado na configuracao
dos campos de 'Dia Maximo para Emissao da Fatura'
(Campos NT0_DIAEMI e NUH_DIAEMI)

@Return dDataRet Date
Data da emissao da fatura
Obs.: Caso os campos acima nao estiverem configurados, o retorno
sera em branco (Empty)

@Param cJCont      Char  Cod da Juncao
@Param cContr      Char  Cod do Contrato
@Param cFtAdc      Char  Cod da Fat. Adicional
@Param dDataProc   Date  Data do processamento (Default Date())

@author Daniel Magalhaes
@since 26/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA201I(cCodPre, cJCont, cContr, cFtAdc, dDataProc)
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local cMonthTmp := ""
Local cMonthNex := ""
Local cDataRet  := ""
Local dDataRet  := CtoD("")
Local nMaxDia   := 0
Local nDiaTmp   := 0
Local nDiaNex   := 0
Local nMonth    := 0
Local nMonthNex := 0

Default dDataProc := Date()

IF !Empty(cJCont)
	cQuery := " select " + CRLF
	cQuery += "     min(case" + CRLF
	cQuery += "         when NW2.NW2_DIAEMI = 0 then NUH.NUH_DIAEMI" + CRLF
	cQuery += "         else NW2.NW2_DIAEMI" + CRLF
	cQuery += "     end) as DIAEMI" + CRLF
	cQuery += " from " + CRLF
	cQuery += "      " + RetSqlName("NX8") + " NX8 (nolock)" + CRLF
	cQuery += "     inner join " + RetSqlName("NUH") + " NUH (nolock)" + CRLF
	cQuery += "         on( NUH.NUH_FILIAL = '" + xFilial("NUH") + "'" + CRLF
	cQuery += "             and NUH.NUH_COD = NX8.NX8_CCLIEN" + CRLF
	cQuery += "             and NUH.NUH_LOJA = NX8.NX8_CLOJA" + CRLF
	cQuery += "             and NUH.D_E_L_E_T_ = ' ' )" + CRLF
	cQuery += "     inner join " + RetSqlName("NW3") + " NW3 (nolock) " + CRLF
	cQuery += "          on( NW3.NW3_FILIAL = '" + xFilial("NW3") + "' " + CRLF  
	cQuery += " 			 and NW3.NW3_CCONTR = NX8.NX8_CCONTR  " + CRLF  
	cQuery += " 			 and NW3.D_E_L_E_T_ = ' ')  " + CRLF  
	cQuery += " 	inner join " + RetSqlName("NW2") + " NW2 (nolock) " + CRLF
	cQuery += " 	 	 on( NW2.NW2_FILIAL =  '" + xFilial("NW2") + "' " + CRLF  
	cQuery += " 			 and NW2.NW2_COD = NW3.NW3_CJCONT  " + CRLF   
	cQuery += " 			 and NW2.D_E_L_E_T_ = ' ')  " + CRLF  	
Else
	cQuery := " select " + CRLF
	cQuery += "     min(case" + CRLF
	cQuery += "         when NT0.NT0_DIAEMI = 0 then NUH.NUH_DIAEMI" + CRLF
	cQuery += "         else NT0.NT0_DIAEMI" + CRLF
	cQuery += "     end) as DIAEMI" + CRLF
	cQuery += " from" + CRLF
	cQuery += "     " + RetSqlName("NX8") + " NX8 (nolock)" + CRLF
	cQuery += "     inner join " + RetSqlName("NUH") + " NUH (nolock)" + CRLF
	cQuery += "         on( NUH.NUH_FILIAL = '" + xFilial("NUH") + "'" + CRLF
	cQuery += "             and NUH.NUH_COD = NX8.NX8_CCLIEN" + CRLF
	cQuery += "             and NUH.NUH_LOJA = NX8.NX8_CLOJA" + CRLF
	cQuery += "             and NUH.D_E_L_E_T_ = ' ' )" + CRLF
	cQuery += "     inner join " + RetSqlName("NT0") + " NT0 (nolock) " + CRLF
	cQuery += "         on( NT0.NT0_FILIAL = '" + xFilial("NT0") + "'" + CRLF
	cQuery += "             and NT0.NT0_COD = NX8.NX8_CCONTR" + CRLF
	cQuery += "             and NT0.D_E_L_E_T_ = ' ' )" + CRLF
EndIf

cQuery += " 	where" + CRLF
cQuery += "     	NX8.NX8_FILIAL = '" + xFilial("NX8") + "'" + CRLF
cQuery += "     	and NX8.NX8_CPREFT = '" + cCodPre + "'" + CRLF

IF !Empty(cJCont)
cQuery += "     and NX8.NX8_CJCONT = '" + cJCont + "' and NX8.NX8_FATADC = '2' " + CRLF
Else
	IF !Empty(cFtAdc)
	cQuery += " and NX8.NX8_CFTADC = '" + cFtAdc + "' and NX8.NX8_FATADC = '1' " + CRLF
	Else
		IF !Empty(cContr)
			cQuery += "     and NX8.NX8_CCONTR = '" + cContr + "' and NX8.NX8_FATADC = '2' " + CRLF
		EndIF   	
	EndIF
EndIF

cQuery += "     and NX8.D_E_L_E_T_ = ' '" + CRLF

cQuery := ChangeQuery(cQuery, .F.)
DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

(cAliasQry)->( dbGoTop() )
If !(cAliasQry)->(Eof())
	nMaxDia := (cAliasQry)->DIAEMI
EndIf

(cAliasQry)->( dbCloseArea() )

If nMaxDia > 0
	nDiaTmp := nMaxDia
	nDiaNex := nMaxDia

	nMonth    := Month(dDataProc)
	nMonthNex := IIf( nMonth == 12, 1, nMonth+1 )

	cMonthTmp := StrZero(nMonth,   2)
	cMonthNex := StrZero(nMonthNex,2)

	If nMaxDia > 28
		Do Case
			//Meses com 30 dias
			Case cMonthTmp $ "04,06,09,11"
				nDiaTmp := IIf(nDiaTmp > 30, 30, nDiaTmp)

			//Mes de Fevereiro
			Case cMonthTmp == "02"
				If Mod(Year(dDataProc),4) == 0				
					nDiaNex := 29
                Else
                  	nDiaNex := 28
                Endif 

			//Meses com 31 dias
			Otherwise
				nDiaTmp := IIf(nDiaTmp > 31, 31, nDiaTmp)
		EndCase

		Do Case
			//Meses com 30 dias
			Case cMonthNex $ "04,06,09,11"
				nDiaNex := IIf(nDiaNex > 30, 30, nDiaNex)

			//Mes de Fevereiro
			Case cMonthNex == "02"
				If Mod(Year(dDataProc),4) == 0				
					nDiaNex := 29
                Else
                  	nDiaNex := 28
                Endif  	
				
			//Meses com 31 dias
			Otherwise
				nDiaNex := IIf(nDiaNex > 31, 31, nDiaNex)
		EndCase
	EndIf

	//Se faturado apos a data maxima
	If nDiaTmp < Day(dDataProc)
		cDataRet := StrZero( Year(dDataProc) + IIf(nMonthNex == 1, 1, 0), 4 ) //Ano
		cDataRet += cMonthNex                    //Mes
		cDataRet += StrZero(nDiaNex,2)           //Dia

	Else
		cDataRet := StrZero( Year(dDataProc), 4 ) //Ano
		cDataRet += cMonthTmp                  //Mes
		cDataRet += StrZero(nDiaTmp,2)         //Dia

	EndIf

	dDataRet := StoD(cDataRet)
EndIf

Return dDataRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J201ITest
Funcao de usuario para teste da rotina JURA201I

@Return Nil

@Param Nil

@author Daniel Magalhaes
@since 27/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
User Function J201ITest()
Local cMsg      := ""
Local cDTipo    := ""
Local cTipo     := "1"
Local cJCont    := "0132"
Local cContr    := ""
Local cFtAdc    := ""
Local dDataProc := Date()
Local dRet      := JURA201I( "1", "0132", "", "", Date() )

Do Case
	Case cTipo == "1"
		cDTipo := "Junção"
	Case cTipo == "2"
		cDTipo := "Contrato"
	Case cTipo == "3"
		cDTipo := "Fat. Adicional"
EndCase

cMsg := "Teste rotina JURA201I" + CRLF + CRLF
cMsg += "Parâmetros:" + CRLF
cMsg += "  cTipo: " + cTipo + " - " + cDTipo + CRLF
cMsg += "  cJCont: " + cJCont + CRLF
cMsg += "  cContr: " + cContr + CRLF
cMsg += "  cFtAdc: " + cFtAdc + CRLF
cMsg += "  dDataProc: " + DtoC(dDataProc) + CRLF + CRLF
cMsg += "Retorno:" + CRLF
cMsg += "  dRet: " + DtoC(dRet)

MsgInfo(cMsg)

Return