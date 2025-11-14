#Include 'Protheus.ch'
#INCLUDE "REPORT.CH"
#Include 'TECR850.ch'

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECR860

Relatorio de Admitidos - GESP
@author Serviços
@since 01/04/2014
@version P12

@return oReport
/*/
//----------------------------------------------------------------------------------------------------------------------

Function TECR850()

Local cPerg  	:= "TECR850"
Local oReport
Local oSection1
Local oSection2


//Criação das Perguntas
CriaSx1(cPerg)

Pergunte(cPerg,.T.)

DEFINE REPORT oReport NAME "TECR850" TITLE STR0001 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport,cPerg)} DESCRIPTION STR0002

oReport:SetLandscape()

//sessao 1
oSection1 :=TRSection():New(oReport,'',{'SRA','AA1','ABS','SPJ', 'SRJ'},,.F.,.F.)
oSection1:SetHeaderPage()
TRCell():New(oSection1,"AA1_CODTEC" 		,"AA1",STR0003	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_NOME"		,"SRA",STR0004	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"AA1_REGIAO"	,"AA1",STR0005	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RJ_DESC"	,"SRJ",STR0006	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_ADMISSA"	,"SRA",STR0009	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_TNOTRAB"	,"SRA",STR0010	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"PJ_ENTRA1"	,"SPJ",STR0011	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"PJ_SAIDA2"	,"SPJ",STR0012	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_RG" 		,"SRA",STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_RGORG"	,"SRA",STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_NUMCP"	,"SRA",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_SERCP"	,"SRA",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_UFCP"		,"SRA",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_PIS"		,"SRA",STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_CIC"		,"SRA",STR0019,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_TITULOE"	,"SRA",STR0020,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_ZONASEC"	,"SRA",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_SECAO"	,"SRA",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_PAI" 		,"SRA",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_MAE" 		,"SRA",STR0024,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_ENDEREC"	,"SRA",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_NUMNDE"	,"SRA",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_COMPLEM"	,"SRA",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_BAIRRO"	,"SRA",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_MUNICP"	,"SRA",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_ESTADO"	,"SRA",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_CEP"		,"SRA",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_DDFONE"	,"SRA",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_TELEFON"	,"SRA",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_NASC" 		,"SRA",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_NATURAL" 	,"SRA",STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_SEXO"    	,"SRA",STR0036,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_ESTCIV"    	,"SRA",STR0037,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

//sessao 2
oSection2 :=TRSection():New(oReport,'',{'ABB','ABS'},,.F.,.F.)
TRCell():New(oSection2,"ABS_LOCAL"	,"ABS",STR0003	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"ABS_DESCRI"	,"ABS",STR0007	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"A1_COD"		,"SA1",STR0003	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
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
Local oSection1 	:= oReport:Section(1)
Local oSection2 	:= oReport:Section(2)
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
		WHERE RA.RA_ADMISSA >= %exp:cSql1%
		AND RA.RA_ADMISSA <= %exp:cSql2%
		AND RA.RA_DEMISSA = ' '
		%exp:cSql3%
		AND RA.%NotDel%
		AND AA1.%NotDel%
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

Função responsavél pela criação do grupo de perguntas do relatorio de Admitidos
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

AAdd(aHelpPor,"Data inicial do intervalo de admissões a ")
AAdd(aHelpPor,"serem consideradas na seleção dos dados ")
AAdd(aHelpPor,"para o relatório." )


AAdd(aHelpEng,"Data inicial do intervalo de admissões a ")
AAdd(aHelpEng,"serem consideradas na seleção dos dados ")
AAdd(aHelpEng,"para o relatório." )

AAdd(aHelpSpa,"Data inicial do intervalo de admissões a ")
AAdd(aHelpSpa,"serem consideradas na seleção dos dados ")
AAdd(aHelpSpa,"para o relatório." )

PutSx1(cPerg,"01","Período Inicial","Período Inicial","Período Inicial","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AAdd(aHelpPor,"Data Final do intervalo de admissões a ")
AAdd(aHelpPor,"serem consideradas na seleção dos dados ")
AAdd(aHelpPor,"para o relatório." )


AAdd(aHelpEng,"Data Final do intervalo de admissões a ")
AAdd(aHelpEng,"serem consideradas na seleção dos dados ")
AAdd(aHelpEng,"para o relatório." )

AAdd(aHelpSpa,"Data Final do intervalo de admissões a ")
AAdd(aHelpSpa,"serem consideradas na seleção dos dados ")
AAdd(aHelpSpa,"para o relatório." )

PutSx1(cPerg,"02","Período Final","Período Final","Período Final","mv_ch2","D",08,0,0,"G","NaoVazio()","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

AAdd(aHelpPor,"Código da função que será considerado ")
AAdd(aHelpPor,"para emissão do relatório")

AAdd(aHelpEng,"Código da função que será considerado ")
AAdd(aHelpEng,"para emissão do relatório")

AAdd(aHelpSpa,"Código da função que será considerado " )
AAdd(aHelpSpa,"para emissão do relatório")


PutSx1(cPerg,"03","Codigo da Função","Codigo da Função","Codigo da Função","mv_ch3","C",05,0,0,"G","Vazio().Or.ExistCpo('SRJ')","SRJ","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


Return Nil
