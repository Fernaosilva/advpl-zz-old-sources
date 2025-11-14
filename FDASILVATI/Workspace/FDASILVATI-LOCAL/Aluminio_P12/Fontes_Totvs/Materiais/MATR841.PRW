#INCLUDE "Protheus.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "MATR841.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATR841     ºAutor³Leandro Nogueira    º Data ³ 29/03/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio de Controle de Formularios (MATA992)              º±±
±±º          ³				                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpO1 := MATR841 ()								          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³											                  º±±
±±º			 ³												              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpO1 - Objeto do relatorio	                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja - Release 11.5 - Chile     				          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  



Function MATR841 ()

Local cPerg  	:= "MATR841"
Local cAlias1	:= GetNextAlias()
Local oReport  															//Objeto do relatorio
Local oSection1															//Objeto Secao 1


If !GetRpoRelease("R5") .AND. !cPaisLoc $ "CHI|COL"
	Return NIL
Endif

Pergunte(cPerg,.T.)

oReport := TReport():New("MATR841",STR0001,"MATR841",{|oReport| MATR841RPT( oReport)},STR0001  )//"Controle de Formularios"

oSection1:= TRSection():New( oReport,STR0001,{ "SFP"} )//"Controle de Formularios"
oSection1:SetHeaderBreak(.T.) 

TRCell():New(oSection1,"FP_FILUSO"	,"SFP",STR0002,,15,,,"LEFT")//"Filial Uso"
TRCell():New(oSection1,"FP_SERIE"	,"SFP",STR0003,,15,,,"LEFT")//"Série"    
TRCell():New(oSection1,"FP_NUMINI"	,"SFP",STR0004,,15,,,"LEFT")//"Nº Inicial"    
TRCell():New(oSection1,"FP_NUMFIM"	,"SFP",STR0005,,15,,,"LEFT")//"Nº Final"    
TRCell():New(oSection1,"FP_CAI"		,"SFP",STR0006,,30,,,"LEFT")//"Resolução"    
TRCell():New(oSection1,"FP_ESPECIE"	,"SFP",STR0007,,50,,{||Posicione("SX5",1,xFilial("SX5")+"42"+LjxSiglaFo(("SFP")->FP_ESPECIE),"X5_DESCRI")},"LEFT")//"Espécie"    
TRCell():New(oSection1,"FP_ATIVO"	,"SFP",STR0008,,12,,{||Iif(("SFP")->FP_ATIVO=="1","Sim","Não")},"LEFT")//"Ativo"    
TRCell():New(oSection1,"FP_DTAVAL"	,"SFP",STR0009,,15,,,"LEFT")//"Validade"    

oReport:PrintDialog() 

Return(oReport) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATR841RPT  ºAutor³Leandro Nogueira    º Data ³ 29/03/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina responsavel pela impressao do relatorio              º±±
±±º          ³				                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³MATR841RPT (ExpO1)								          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Objeto do Relatorio				                  º±±
±±º			 ³												              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³NIL							                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja - Release 11.5 - Chile     				          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function MATR841RPT (oReport)
Local oSection1 := oReport:Section(1) 									//Define a secao 1 do relatorio        
Local cFiltro	:= ""   												//String contendo o filtro de busca.
Local cChave	:= "FP_FILIAL+FP_FILUSO+FP_ESPECIE+FP_SERIE+FP_NUMINI" 	//Chave do relatorio

MakeSqlExpr("MATR841") 

If !Empty(MV_PAR01) .OR. !Empty(MV_PAR02)
	cFiltro += " FP_FILUSO >= '" + MV_PAR01 + "' .AND. FP_FILUSO <= '" + MV_PAR02 + "' "
EndIf

If !Empty(MV_PAR03) .OR. !Empty(MV_PAR04)
	If !Empty(cFiltro)
		cFiltro += " .AND. "
	EndIf
	cFiltro += "FP_SERIE >= '" + MV_PAR03 + "' .AND. FP_SERIE <= '" + MV_PAR04 + "'"
EndIf

If !Empty(MV_PAR05) .OR. !Empty(MV_PAR06)
	If !Empty(cFiltro)
		cFiltro += " .AND. "
	EndIf
	cFiltro += "FP_NUMINI >= '" + MV_PAR05 + "' .AND. FP_NUMFIM <= '" + MV_PAR06 + "'"
EndIf


oSection1:SetFilter( cFiltro,cChave )	     

oSection1:SetEdit(.F.)
oSection1:SetHeaderSection(.T.)	  
oSection1:Print()    

Return NIL