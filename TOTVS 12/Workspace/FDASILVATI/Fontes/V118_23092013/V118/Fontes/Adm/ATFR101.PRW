#INCLUDE "Protheus.ch"
#INCLUDE "Report.ch"
#INCLUDE "ATFR101.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATFR101   บAutor  ณMarcos R. Pires     บ Data ณ  14/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de transferencia de local.                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAATF                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ATFR101()

Local oReport

If AliasInDic( "SNL" )
	If FindFunction("TRepInUse") .And. TRepInUse()
		oReport := ReportDef()
		oReport:PrintDialog()
	Else
		MsgAlert(STR0012) //"Este relat๓rio estแ disponํvel somente no modelo personalizแvel."
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณMicrosiga           บ Data ณ  22/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ A funcao estatica ReportDef devera ser criada para todos   บฑฑ
ฑฑบ          ณ relatorios que poderao ser agendados pelo usuario          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAATF                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef() 

Local oReport
Local oSection1
Local cTitulo := OemToAnsi(STR0001) //"Transfer๊ncia de Local"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualizacao das perguntas utilizadas pelo relatorio  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PATFR101( "ATR101" )
Pergunte( "ATR101", .F. )

DEFINE REPORT oReport NAME "ATFR101" TITLE cTitulo PARAMETER "ATR101" ACTION {|oReport| ReportPrint(oReport)} DESCRIPTION OemtoAnsi(STR0002) //"Transfer๊ncia de Local"###"Emite relacao dos bens transferidos selecionados."

	DEFINE SECTION oSection1 OF oReport TITLE OemToAnsi(STR0001) TABLES "SNL", "SN4", "SN1" //TOTAL IN COLUMN //PAGE HEADER //Transfer๊ncia de Local
	DEFINE CELL NAME "CDESCRIC" OF oSection1 TITLE "" AUTO SIZE

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportPrint บAutor  ณMicrosiga         บ Data ณ  22/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Query de impressao do relatorio                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAATF                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrint( oReport ) 

#IFDEF TOP
	Local oSection1 := oReport:Section(1)
	Local cAlias    := GetNextAlias()
	Local nCount    := 0
	Local cContaAux := ""
	Local cCodAux

	MakeSqlExp( "ATR101" )
	
	BEGIN REPORT QUERY oSection1
	
	BeginSql alias cAlias
		SELECT 
   			SN4.N4_CBASE,
   			SN1.N1_DESCRIC,
   			SN4.N4_ITEM,
   			SN1.N1_GRUPO,
			SN4.N4_DATA,
			SN4.N4_LOCAL,
			SN4.N4_OCORR,
			COALESCE( SNL.NL_DESCRIC, ' ' ) NL_DESCRIC
		FROM 
   			%table:SN4% SN4
   			LEFT JOIN %table:SN1% SN1  ON SN1.N1_CBASE  = SN4.N4_CBASE
   			     					  AND SN1.N1_ITEM   = SN4.N4_ITEM
   			     					  AND SN1.N1_FILIAL = SN4.N4_FILIAL	
   			LEFT JOIN %table:SNL% SNL  ON SNL.NL_CODIGO = SN4.N4_LOCAL
		WHERE
			SN4.N4_CBASE BETWEEN %exp:mv_par01% AND %exp:mv_par02% AND
			SN4.N4_ITEM  BETWEEN %exp:mv_par03% AND %exp:mv_par04% AND
			SN1.N1_GRUPO BETWEEN %exp:mv_par05% AND %exp:mv_par06% AND			
			SN4.N4_DATA  BETWEEN %exp:mv_par07% AND %exp:mv_par08% AND			
			SN4.N4_OCORR BETWEEN '03'           AND '04'           AND
			SN4.N4_FILIAL = %xfilial:SN4% AND SN4.%notDel%         AND
			SN1.N1_FILIAL = %xfilial:SN1% AND SN1.%notDel%
		ORDER BY 
   			N4_CBASE,N4_DATA
	EndSql                                                
	
	END REPORT QUERY oSection1
    
	oSection1:Init()
	oSection1:PrintLine()

		While !oReport:Cancel() .And. !(cAlias)->(Eof()) 
			cCodAux:= (cAlias)->N4_CBASE

			oSection1:Cell( "CDESCRIC" ):SetBlock({||OemToAnsi( STR0003 ) + Space(3) + OemToAnsi( STR0004 )}) //"C๓digo do Bem:"###"Descri็ใo:"
			oSection1:PrintLine()
			oReport:SkipLine(0)

			oSection1:Cell( "CDESCRIC" ):SetBlock( { || PADL((cAlias)->N4_CBASE, 10, " ") + Space(7) + (cAlias)->N1_DESCRIC } )
			oSection1:PrintLine()
			oReport:SkipLine(1)

			While !oReport:Cancel() .And. !(cAlias)->(Eof()) .And. cCodAux == (cAlias)->N4_CBASE
				nCount ++  
				
				cContaAux := Iif( nCount == 1, Space(2) + OemToAnsi( STR0005 ) + Space(3) + DTOC((cAlias)->N4_DATA) + Space(2) + ; //"Data Transf."
				             OemToAnsi(STR0006) + " ", Space(27) + OemToAnsi(STR0007) + " " ) + ; //"C๓digo do local origem :"### "C๓digo do local destino:"
			                 PADR((cAlias)->N4_LOCAL, 6, " " ) + " " + OemToAnsi(STR0008) + " " + (cAlias)->NL_DESCRIC //"Descri็ใo:"
				
				oSection1:Cell( "CDESCRIC" ):SetBlock({||cContaAux})
				oSection1:PrintLine()
			    
			    If nCount == 2
					oReport:SkipLine(1)
				  	nCount := 0
				EndIf			
				(cAlias)->(DbSkip()) 
			EnDdo
			oReport:SkipLine(1)
			oReport:ThinLine()
			oReport:SkipLine(1)
	    EndDo
	oSection1:Finish()

#ENDIF    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATFR101   บAutor  ณMicrosiga           บ Data ณ  13/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cadastro de Pergunte(SX1)                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PATFR101(cPerg)  

Local aArea := GetArea()
Local aHelp	:= {}

Aadd(aHelp,{{"Informe o codigo do bem."        },{"Informe o codigo do bem."        },{"Informe o codigo do bem."        }})
Aadd(aHelp,{{"Informe o item."                 },{"Informe o item."                 },{"Informe o item."                 }})
Aadd(aHelp,{{"Informe o grupo."                },{"Informe o grupo."                },{"Informe o grupo."                }})
Aadd(aHelp,{{"Informe a data de transferencia."},{"Informe a data de transferencia."},{"Informe a data de transferencia."}})

PutSx1(cPerg,"01","Do C๓digo do Bem: "     ,"De Codigo do Bien: "    ,"From Asset Code: "      ,"mv_ch1","C",10,0 ,0 ,"G","","SN1","","","mv_par01","","","","","","","","","","","","","","","","",aHelp[1][1],aHelp[1][2],aHelp[1][3])
PutSx1(cPerg,"02","At้ o C๓digo do Bem: "  ,"A Codigo do Bien: "     ,"To Asset Code: "        ,"mv_ch2","C",10,0 ,0 ,"G","","SN1","","","mv_par02","","","","","","","","","","","","","","","","",aHelp[1][1],aHelp[1][2],aHelp[1][3])
PutSx1(cPerg,"03","Do Item: "              ,"De Item: "              ,"From Item: "            ,"mv_ch3","C",04,0 ,0 ,"G","",""   ,"","","mv_par03","","","","","","","","","","","","","","","","",aHelp[2][1],aHelp[2][2],aHelp[2][3])
PutSx1(cPerg,"04","Ate o Item: "           ,"A Item: "               ,"To Item: "              ,"mv_ch4","C",04,0 ,0 ,"G","",""   ,"","","mv_par04","","","","","","","","","","","","","","","","",aHelp[2][1],aHelp[2][2],aHelp[2][3])
PutSx1(cPerg,"05","Do Grupo: "             ,"De Grupo: "             ,"From Group: "           ,"mv_ch5","C",04,0 ,0 ,"G","","SNG","","","mv_par05","","","","","","","","","","","","","","","","",aHelp[3][1],aHelp[3][2],aHelp[3][3])
PutSx1(cPerg,"06","Ate o Grupo: "          ,"A Grupo: "              ,"To Group: "             ,"mv_ch6","C",04,0 ,0 ,"G","","SNG","","","mv_par06","","","","","","","","","","","","","","","","",aHelp[3][1],aHelp[3][2],aHelp[3][3])
PutSx1(cPerg,"07","Da Data de Transf.: "   ,"De Fecha de Transf.: "  ,"From Transfer Date: "   ,"mv_ch7","D",08,0 ,0 ,"G","",""   ,"","","mv_par07","","","","","","","","","","","","","","","","",aHelp[4][1],aHelp[4][2],aHelp[4][3])
PutSx1(cPerg,"08","Ate a Data de Transf.: ","A Fecha de Transf.: "   ,"To Transfer Date: "     ,"mv_ch8","D",08,0 ,0 ,"G","",""   ,"","","mv_par08","","","","","","","","","","","","","","","","",aHelp[4][1],aHelp[4][2],aHelp[4][3])

RestArea(aArea)

Return NIL