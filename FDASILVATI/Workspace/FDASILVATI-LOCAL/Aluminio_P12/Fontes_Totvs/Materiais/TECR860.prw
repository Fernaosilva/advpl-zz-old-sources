#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TECR860.CH"
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECR860

Relatorio de Demitidos - GESP
@author Serviços
@since 01/04/2014
@version P12

@return oReport
/*/
//----------------------------------------------------------------------------------------------------------------------
Function TECR860()
Local cPerg  	:= "TECR860"
Local oReport
Local oSection1
Local oSection2

//Criação das Perguntas
CriaSx1(cPerg)

Pergunte(cPerg, .T.)

//Relatório
DEFINE REPORT oReport NAME "TECR860" TITLE STR0001 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport,cPerg)} DESCRIPTION STR0002

oReport:SetLandscape()

oSection1 :=TRSection():New(oReport,'',{'SRA','AA1','ABS','SRJ'},,.F.,.F.)
oSection1:SetHeaderPage()
TRCell():New(oSection1,"AA1_CODTEC" 		,"AA1",STR0011	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_NOME"		,"SRA",STR0003	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RJ_DESC"	,"SRJ",STR0004	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_ADMISSA"	,"SRA",STR0005	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_DEMISSA"	,"SRA",STR0006,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

//sessao 2
oSection2 :=TRSection():New(oReport,'',{'ABB','ABS', 'SA1'},,.F.,.F.)
TRCell():New(oSection2,"ABS_LOCAL"	,"ABS",STR0011	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"ABS_DESCRI"	,"ABS",STR0007	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"A1_COD"		,"SA1",STR0011	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"A1_NOME"		,"SA1",STR0008	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
		
TRFunction():New(oSection1:Cell("RA_NOME"),NIL,"COUNT")
		
oReport:PrintDialog()

Return oReport

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport

Função responsavél pela impressão do relatório
@author Serviços
@since 02/01/2013
@version P11 R9

@return Nil,Não Retorna Nada
/*/
//----------------------------------------------------------------------------------------------------------------------
Static Function PrintReport(oReport)
#IFDEF TOP

Local cAliasSRA := GetNextAlias()
Local cAliasABB := GetNextAlias()
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local cSql1 := DtoS(MV_PAR01)
Local cSql2 := DtoS(MV_PAR02)
Local cSql3 := MV_PAR03
Local cCodTec := ""

If Empty(cSql1)
	cSql1 = DToS(dDataBase)
EndIf

If Empty(cSql2)
	cSql2 = DToS(dDataBase)
EndIf

If !Empty(MV_PAR03)
	cSql3 = "AND AA1.AA1_FUNCAO = '" + MV_PAR03 + "' "
EndIf
cSql3 := "%"+cSql3+"%"
	
BEGIN REPORT QUERY oReport:Section(1)	
	BeginSql alias cAliasSRA		
		SELECT * FROM %table:SRA% RA
		INNER JOIN %table:AA1% AA1
		ON RA.RA_FILIAL = %xfilial:SRA% 
		AND RA.RA_MAT = AA1.AA1_CDFUNC
		INNER JOIN %table:SRJ% RJ
		ON AA1.AA1_FUNCAO = RJ.RJ_FUNCAO
		WHERE RA.RA_DEMISSA >= %exp:cSql1%
		AND RA.RA_DEMISSA <= %exp:cSql2%		
		AND RA.%NotDel%
		AND AA1.%NotDel%	
		%exp:cSql3%	
	EndSql
END REPORT QUERY oReport:Section(1)

While  !oReport:Cancel() .AND. (cAliasSRA)->( !Eof() )	

	cCodTec := ( cAliasSRA )->AA1_CODTEC	

	BEGIN REPORT QUERY oReport:Section(2)			
		BeginSql alias cAliasABB		
			SELECT TOP 1 ABB.ABB_CODTEC, ABB.ABB_DTINI, ABS.ABS_LOCAL, ABS.ABS_DESCRI, SA1.A1_COD, SA1.A1_NOME
			FROM %table:ABB% ABB
			LEFT JOIN 	%table:ABS% ABS
			ON ABS.ABS_FILIAL = %xfilial:ABS% 
			AND ABB.ABB_LOCAL = ABS.ABS_LOCAL
			AND ABS.%NotDel%
			LEFT JOIN %Table:SA1% SA1  
			ON SA1.A1_COD = ABS.ABS_CODIGO 
			AND SA1.A1_LOJA = ABS.ABS_LOJA 
			AND SA1.%NotDel% 
			AND SA1.A1_FILIAL = %xfilial:SA1%
			WHERE ABB.ABB_CODTEC = %exp:cCodTec%
			AND ABB.ABB_DTINI >= %exp:cSql1%
			AND ABB.ABB_DTFIM <= %exp:cSql2%
			AND ABB.%NotDel%			
			GROUP BY ABB.ABB_CODTEC, ABB.ABB_DTINI, ABS.ABS_LOCAL, ABS.ABS_DESCRI, SA1.A1_COD, SA1.A1_NOME
			ORDER BY ABB.ABB_DTINI DESC		
		EndSql
	END REPORT QUERY oReport:Section(2)
	
	If  !oReport:Cancel() .AND. (cAliasABB)->( !Eof() )	
		oSection2:IncMeter()			
			
		oSection1:Init()
		oSection2:Init()
		
		oSection1:PrintLine()		
		oSection2:PrintLine()
					
		oSection1:Finish()
		oSection2:Finish()
			
		oReport:SkipLine()
		oReport:SkipLine()	

	Else
		oSection1:Init()
		
		oSection1:PrintLine()
		
		oSection1:Finish()
		
		oReport:SkipLine()
		oReport:SkipLine()
	
	EndIf
	
	(cAliasABB)->(DbSkip())	
			
(cAliasSRA)->(DbSkip())	
	
End

If Select(cAliasSRA)>0
	(cAliasSRA)->(DbCloseArea())
EndIf
	      
If Select(cAliasABB)>0
	(cAliasABB)->(DbCloseArea())
EndIf

#ENDIF
Return


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CriaSX1

Função responsavél pela criação do grupo de perguntas do relatorio de Efetivos
@Sample CriaSX1()
@author Serviços
@since 02/01/2013
@version P11 R9

@return Nil, Não retorna nada
/*/
//----------------------------------------------------------------------------------------------------------------------
Static Function CriaSX1(cPerg)
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}


aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AAdd(aHelpPor,'Data inicial do intervalo de demissões a ')
AAdd(aHelpPor,'serem consideradas na seleção dos dados ')
AAdd(aHelpPor,'para o relatório' )


AAdd(aHelpEng,'Data inicial do intervalo de demissões a ')
AAdd(aHelpEng,'serem consideradas na seleção dos dados ')
AAdd(aHelpEng,'para o relatório' )

AAdd(aHelpSpa,'Data inicial do intervalo de admições a ')
AAdd(aHelpSpa,'serem consideradas na seleção dos dados ')
AAdd(aHelpSpa,'para o relatório' )

PutSx1(cPerg,"01","Periodo Inicial","Periodo Inicial","Periodo Inicial","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AAdd(aHelpPor,'Data final do intervalo de admições a ')
AAdd(aHelpPor,'serem consideradas na seleção dos dados ')
AAdd(aHelpPor,'para o relatório' )


AAdd(aHelpEng,'Data final do intervalo de admições a ')
AAdd(aHelpEng,'serem consideradas na seleção dos dados ')
AAdd(aHelpEng,'para o relatório' )

AAdd(aHelpSpa,'Data final do intervalo de admições a ')
AAdd(aHelpSpa,'serem consideradas na seleção dos dados ')
AAdd(aHelpSpa,'para o relatório' )

PutSx1(cPerg,"02","Periodo Final","Periodo Final","Periodo Final","mv_ch2","D",08,0,0,"G","NaoVazio()","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AAdd(aHelpPor,'Código da função que será considerado' )
AAdd(aHelpPor,'para emissão do relatório  ')

AAdd(aHelpEng,'Código da função que será considerado' )
AAdd(aHelpEng,'para emissão do relatório  ')

AAdd(aHelpSpa,'Código da função que será considerado' )
AAdd(aHelpSpa,'para emissão do relatório  ')


PutSx1(cPerg,"03","Codigo da Funcao","Codigo da Funcao","Codigo da Funcao?","mv_ch3","C",05,0,0,"G","Vazio().Or.ExistCpo('SRJ')","SRJ","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AAdd(aHelpPor,'Código do motivo da demissão que será')
AAdd(aHelpPor,'considerado para emissão do relatório')

AAdd(aHelpEng,'Código do motivo da demissão que será' )
AAdd(aHelpEng,'considerado para emissão do relatório')

AAdd(aHelpSpa,'Código do motivo da demissão que será')
AAdd(aHelpSpa,'considerado para emissão do relatório')


PutSx1(cPerg,"04","Motivo da Demissão","Motivo da Demissão","Motivo da Demissão","mv_ch4","C",02,0,0,"R","","27","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

Return Nil

