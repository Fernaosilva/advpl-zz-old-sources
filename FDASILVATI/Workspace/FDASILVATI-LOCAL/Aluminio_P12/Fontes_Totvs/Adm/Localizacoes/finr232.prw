#INCLUDE "FINR232.CH"
#INCLUDE "PROTHEUS.CH"   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR232   º Autor ³Marcelo Akama       º Data ³  30/09/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para imprimir os cheques emitidos                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function FINR232()
Local oReport

Private cPerg := "FIN232"

FINR232Sx1()                   
FINR232Sx5()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport	:= ReportDef()
	oReport:PrintDialog()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Marcelo Akama          ³ Data ³30/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport  
Local oSection1
Local cAliasQry1	:= GetNextAlias()
Local cAliasQry2    := cAliasQry1
Local cAliasQry3	:= cAliasQry1
Local nTamForn

Pergunte( cPerg , .F. )

oReport  := TReport():New( "FINR232", STR0001, cPerg , { |oReport| ReportPrint( oReport, @cAliasQry1, @cAliasQry2, @cAliasQry3 ) }, STR0002, .T.) //"Relatorio de Cheques Emitidos"##"Este programa tem como objetivo imprimir os cheques emitidos"

oSection1 := TRSection():New(oReport,STR0003,{"SEF","FRF","SX5"}) //"Cheques"

nTamForn := TamSX3("EF_FORNECE")[1] + TamSX3("EF_LOJA")[1] + 1

TRCell():New(oSection1,"EF_TALAO"	,"SEF","Chequera"		,					,TamSX3("EF_TALAO")[1]		,.F.,{|| (cAliasQry1)->EF_TALAO }) // "No. Talao"
TRCell():New(oSection1,"EF_NUM"		,"SEF",STR0005			,					,TamSX3("EF_NUM")[1]		,.F.,{|| (cAliasQry1)->EF_NUM }) // "No. Cheque"
TRCell():New(oSection1,"EF_VALOR"	,"SEF",STR0006			,"@E 99,999,999.99"	,13							,.F.,{|| (cAliasQry1)->EF_VALOR }) // "Valor"
TRCell():New(oSection1,"EF_DATA"	,"SEF",STR0007			,					,18							,.F.,{|| (cAliasQry1)->EF_DATA }) // "Data Emissao"
TRCell():New(oSection1,"EF_VENCTO"	,"SEF",STR0008 			,					,18							,.F.,{|| (cAliasQry1)->EF_VENCTO }) // "Vencimento"
TRCell():New(oSection1,"EF_FORNECE"	,"SEF",STR0009			,					,25      					,.F.,{|| (cAliasQry1)->EF_FORNECE + " " + (cAliasQry1)->EF_LOJA }) // "Fornecedor"
TRCell():New(oSection1,"EF_BENEF"	,"SEF",STR0010			,					,TamSX3("EF_BENEF")[1]		,.F.,{|| (cAliasQry1)->EF_BENEF }) // "Beneficiario"
TRCell():New(oSection1,"EF_STATUS"	,"SEF",STR0011			,					,TamSX3("EF_STATUS")[1]		,.F.,{|| (cAliasQry1)->EF_STATUS }) // "Status"
TRCell():New(oSection1,"FRF_MOTIVO"	,"FRF",STR0012			,					,TamSX3("FRF_MOTIVO")[1]	,.F.,{|| (cAliasQry2)->FRF_MOTIVO }) // "Motivo"
#IFDEF SPANISH
TRCell():New(oSection1,"FRF_DESCRI"	,"FRF","Descripcion"	,					,TamSX3("FRF_DESCRI")[1]	,.F.,{|| (cAliasQry3)->FRF_DESCRI })
#ELSE
#IFDEF ENGLISH
TRCell():New(oSection1,"FRF_DESCRI"	,"FRF","Description"	,					,TamSX3("FRF_DESCRI")[1]	,.F.,{|| (cAliasQry3)->FRF_DESCRI })
#ELSE
TRCell():New(oSection1,"FRF_DESCRI"	,"FRF","Descricao"		,					,TamSX3("FRF_DESCRI")[1]		,.F.,{|| (cAliasQry3)->FRF_DESCRI })
#ENDIF
#ENDIF
TRCell():New(oSection1,"EF_SUBSCHE"	,"SEF",STR0015			,					,TamSX3("EF_SUBSCHE")[1]		,.F.,{|| (cAliasQry1)->EF_SUBSCHE }) // "Substituido por"
TRCell():New(oSection1,"FRF_DATDEV"	,"FRF",STR0013			,					,							,.F.,{|| (cAliasQry2)->FRF_DATDEV }) // "Data Devolucao"
TRCell():New(oSection1,"FRF_DATPAG"	,"FRF",STR0014			,					,							,.F.,{|| (cAliasQry2)->FRF_DATPAG }) // "Data Pagamento"

#IFNDEF TOP
	TRPosition():New ( oSection1, "FRF" , 1 ,{|| xFilial("FRF")+SEF->(EF_BANCO+EF_AGENCIA+EF_CONTA+EF_PREFIXO+EF_NUM) } , .T. ) 
	TRPosition():New ( oSection1, "SX5" , 1 ,{|| xFilial("SX5")+"G0"+FRF->FRF_MOTIVO } , .T. )
#ENDIF

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Marcelo Akama       º Data ³  30/09/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query de impressao do relatorio                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint( oReport, cAliasQry1, cAliasQry2, cAliasQry3 )
Local oSection1 := oReport:Section(1)
#IFDEF TOP
Local cQuery	:= ""
Local cTrim		:= IIf( Alltrim(Upper(TcGetDB()))=='INFORMIX', 'TRIM', 'LTRIM' )
#ELSE
Local cFiltro	:= ""
#ENDIF

dbSelectArea("SEF")
dbSetorder(1)     

#IFDEF TOP

	cAliasQry2 := cAliasQry1
	cAliasQry3 := cAliasQry1
	
	oSection1:BeginQuery()

	If !Empty(mv_par01)
		cQuery += " AND EF_BANCO = '" + mv_par01 + "' "
	EndIf
	If !Empty(mv_par02)
		cQuery += " AND EF_AGENCIA = '" + mv_par02 + "' "
	EndIf
	If !Empty(mv_par03)
		cQuery += " AND EF_CONTA = '" + mv_par03 + "' "
	EndIf
	cQuery += " AND ( EF_DATA BETWEEN '" + DTOS(mv_par04) + "' AND '" + DTOS(mv_par05) + "' OR " + cTrim + "(EF_DATA) = '' )"
	cQuery += " AND ( EF_VENCTO BETWEEN '" + DTOS(mv_par06) + "' AND '" + DTOS(mv_par07) + "' OR " + cTrim + "(EF_VENCTO) = '' )"
	If mv_par08=2
		cQuery += " AND " + cTrim + "(EF_DATA) <> ''"
	EndIf
	cQuery += " ORDER BY " + SqlOrder(IndexKey())
	cQuery := "%" + cQuery + "%"
	If TcGetDb() $ "ORACLE"
		cQuery:=StrTran(cQuery,"= ''","is null")
		cQuery:=StrTran(cQuery,"<> ''","is not null")
	Endif
	BeginSql Alias cAliasQry1

		SELECT EF_CART, SEF.EF_TALAO, SEF.EF_NUM, SEF.EF_VALOR, SEF.EF_DATA, SEF.EF_VENCTO,
			SEF.EF_FORNECE, SEF.EF_LOJA, SEF.EF_BENEF, SEF.EF_STATUS,SEF.EF_SUBSCHE, FRF.FRF_MOTIVO, FRF_DESCRI, 
			SX5.X5_DESCRI, SX5.X5_DESCSPA, SX5.X5_DESCENG,
			FRF.FRF_DATDEV, FRF.FRF_DATPAG
		FROM %table:SEF% SEF
		LEFT OUTER JOIN %table:FRF% FRF
			ON	(	FRF_FILIAL = %xFilial:FRF% AND                                  
					EF_BANCO   = FRF.FRF_BANCO AND
					EF_AGENCIA = FRF_AGENCI AND
					EF_CONTA   = FRF_CONTA AND
					EF_PREFIXO = FRF_PREFIX AND
					EF_NUM     = FRF_NUM AND
					EF_CART    = FRF_CART AND
					FRF.%NotDel% )
		LEFT OUTER JOIN %table:SX5% SX5
			ON	(	X5_FILIAL  = %xFilial:SX5% AND                                  
					X5_TABELA  = 'G0' AND
					X5_CHAVE   = FRF_MOTIVO AND
					SX5.%NotDel% )
		WHERE EF_FILIAL = %xFilial:SEF% AND 
				EF_CART = 'P' AND
				SEF.%NotDel%
				%Exp:cQuery%

	EndSql

	oSection1:EndQuery()	

#ELSE

	cAliasQry1 := "SEF"
	cAliasQry2 := "FRF"
	cAliasQry3 := "SX5"

	cFiltro := '!Eof() .And. SEF->EF_FILIAL == "'+ xFilial("SEF")+'" EF_CART = "P"'
	If !Empty(mv_par01)
		cFiltro += ' .And. SEF->EF_BANCO = "' + mv_par01 + '"'
	EndIf
	If !Empty(mv_par02)
		cFiltro += ' .And. SEF->EF_AGENCIA = "' + mv_par02 + '"'
	EndIf
	If !Empty(mv_par03)
		cFiltro += ' .And. SEF->EF_CONTA = "' + mv_par03 + '"'
	EndIf
	cFiltro += ' .And. DTOS(SEF->EF_DATA) >= "' + DTOS(mv_par04) + '"'
	cFiltro += ' .And. DTOS(SEF->EF_DATA) <= "' + DTOS(mv_par05) + '"'
	cFiltro += ' .And. DTOS(SEF->EF_VENCTO) >= "' + DTOS(mv_par06) + '"'
	cFiltro += ' .And. DTOS(SEF->EF_VENCTO) <= "' + DTOS(mv_par07) + '"'
	If mv_par08=2
		cQuery += ' .And. !Empty(SEF->EF_DATA)'
	EndIf

	oSection1:SetFilter(cFiltro,(cAliasQry1)->(IndexKey()))	
	
#ENDIF

oSection1:Print()

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ FINR232Sx1³ Autor ³ Marcelo Akama		 ³ Data ³ 30/09/10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FINR232Sx1()
Local aPergs 	:= {}    

//           "X1_PERGUNT"                    ,"X1_PERSPA"                     ,"X1_PERENG"                     ,VARIAVL ,TPO,TM,DC,PS,GSC,"X1_VALID"                         ,"X1_VAR01","X1_DEF01"       ,"X1_DEFSPA1"     ,"X1_DEFENG1"     ,CN,VR,"X1_DEF02"       ,"X1_DEFSPA2"     ,"X1_DEFENG2"     ,"X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP", "X1_PICTURE"
Aadd(aPergs,{"Banco ?                       ","¿Banco ?                      ","Bank ?                        ","mv_ch1","C",04,00,00,"G",""                                 ,"mv_par01","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SA6"            ,"007","S","","",{},{},{}})
Aadd(aPergs,{"Agencia ?                     ","¿Agencia ?                    ","Agency ?                      ","mv_ch2","C",04,00,00,"G",""                                 ,"mv_par02","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SA6"            ,"008","S","","",{},{},{}})
Aadd(aPergs,{"Conta ?                       ","¿Cuenta ?                     ","Account ?                     ","mv_ch3","C",11,00,00,"G",""                                 ,"mv_par03","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","","SA6"            ,"009","S","","",{},{},{}})
Aadd(aPergs,{"Da data de emissao ?          ","¿De fecha de emision ?        ","Issue date from  ?            ","mv_ch4","D",08,00,00,"G",""                                 ,"mv_par04","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,""   ,"S","","",{},{},{}})
Aadd(aPergs,{"Ate a data de emissao ?       ","¿A fecha de emision ?         ","Issue date to ?               ","mv_ch5","D",08,00,00,"G",""                                 ,"mv_par05","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,""   ,"S","","",{},{},{}})
Aadd(aPergs,{"Da data de vencimento ?       ","¿De fecha de vencimiento ?    ","Expiration date from ?        ","mv_ch6","D",08,00,00,"G",""                                 ,"mv_par06","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,""   ,"S","","",{},{},{}})
Aadd(aPergs,{"Ate a data de vencimento ?    ","¿A fecha de vencimiento ?     ","Expiration date to ?          ","mv_ch7","D",08,00,00,"G",""                                 ,"mv_par07","               ","               ","               ","","","               ","               ","               ","","","","","","","","","","","","","","","","",""               ,""   ,"S","","",{},{},{}})
Aadd(aPergs,{"Imprimir cheques nao usados ? ","¿Imprimir cheques no usados?  ","Print unused checks ?         ","mv_ch8","N",01,00,02,"C",""                                 ,"mv_par08","Sim            ","Si             ","Yes            ","","","Nao            ","No             ","No             ","","","","","","","","","","","","","","","","",""               ,""   ,"S","","",{},{},{}})

AjustaSx1(cPerg,aPergs)

aHelpPor := {"Digite o Banco a imprimir - caso", "necessite de imprimir todos bancos", "deixe o campo em branco."}
aHelpSpa := {"Digite el Banco a imprimir, si", "necesita imprimir todos los bancos,", "deje el campo en blanco."}
aHelpEng := {"Inform the bank to be printed", "- to print all banks, leave", "the field blank."}
PutHelp("P."+cPerg+"01.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Agencia a imprimir de acordo", "com o banco escolhido."}
aHelpSpa := {"Agencia a imprimir de acuerdo", "con el banco elegido."}
aHelpEng := {"Bank Office to be printed", "according to Bank chosen."}
PutHelp("P."+cPerg+"02.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Digite a conta a ser impressa."}
aHelpSpa := {"Digite la cuenta que se imprimira."}
aHelpEng := {"Inform the account to be printed."}
PutHelp("P."+cPerg+"03.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe a data inicial do intervalo", "de datas de emissão dos cheques."}
aHelpSpa := {"Informe la fecha inicial del rango", "de fechas de emision de cheques."}
aHelpEng := {"Enter the initial date of checks", "issuance date range."}
PutHelp("P."+cPerg+"04.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe a data final do intervalo", "de datas de emissão dos cheques."}
aHelpSpa := {"Informe la fecha final del rango", "de fechas de emision de cheques."}
aHelpEng := {"Enter the final date of checks", "issuance date range."}
PutHelp("P."+cPerg+"05.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe a data inicial do intervalo", "de datas de vencimento dos cheques."}
aHelpSpa := {"Informe la fecha inicial del rango", "de fechas de vencimiento de cheques."}
aHelpEng := {"Enter the initial date of checks", "expiration date range."}
PutHelp("P."+cPerg+"06.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe a data final do intervalo", "de datas de emissão dos cheques."}
aHelpSpa := {"Informe la fecha final del rango", "de fechas de emision de cheques."}
aHelpEng := {"Enter the final date of checks", "expiration date range."}
PutHelp("P."+cPerg+"07.", aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Informe se deseja imprimir os", "cheques nao usados."}
aHelpSpa := {"Informe si desea imprimir los", "cheques no usados."}
aHelpEng := {"Inform if you wish print the", "unused checks."}
PutHelp("P."+cPerg+"08.", aHelpPor,aHelpEng,aHelpSpa,.T.)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ FINR232Sx5³ Autor ³ José Lucas			 ³ Data ³ 05/11/10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Ajustar a tabela G0-Alinea de Cheques.                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FINR232Sx5()
Local aArea  := GetArea()
Local aLinea := {}
Local nCount := 0

AADD(aLinea,{"10","Cheque compensado.		    ","Cheque Compensado.       ","Compensated check"})
AADD(aLinea,{"96","Cheque cancelado.		    ","Cheque Anulado.          ","Canceled Check"})
AADD(aLinea,{"97","Cheque substituido.		    ","Cheque reemplazado.      ","Replaced Check"})
AADD(aLinea,{"98","Cheque emitido.			    ","Cheque emitido.    	    ","Printed Check"})
AADD(aLinea,{"99","Cheque Vinculado a Pagamento.","Cheque Vinculado al Pago.","Relate Payment Check"})

SX5->(dbSetOrder(1))
For nCount := 1 To Len(aLinea)
	If ! SX5->(dbSeek(xFilial("SX5")+"G0"+aLinea[nCount][1]))
		RecLock("SX5",.T.)
		X5_FILIAL  := xFilial("SX5")
		X5_TABELA  := "G0"
		X5_CHAVE   := aLinea[nCount][1]
    	X5_DESCRI  := aLinea[nCount][2]
    	X5_DESCSPA := aLinea[nCount][3]
    	X5_DESCENG := aLinea[nCount][4]
    	MsUnLock()        
    EndIf
Next nCount    	
RestArea(aArea)
Return    	
    	
    	
