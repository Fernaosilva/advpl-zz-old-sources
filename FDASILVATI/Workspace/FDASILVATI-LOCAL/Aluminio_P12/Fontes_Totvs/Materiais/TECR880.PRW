#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TECR880.CH"

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECR880

Relatorio de Efetivos - GESP
@author Serviços
@since 02/01/2013
@version P11 R9

@return Nil,Não Retorna Nada
/*/ 
//----------------------------------------------------------------------------------------------------------------------
Function TECR880()
Local cPerg  	:= "TECR880"
Local cAlias 	:= ""
Local oSA1		:= Nil                //Objeto para armazenar a secao pai

Local nLoc		:= TamSX3("ABS_LOCAL")[1] 		//Variavel para ajustar tamanho do campo Codigo do local de atendimento
Local nLocDes	:= TamSX3("ABS_DESCRI")[1]		//Variavel para ajustar tamanho do campo Descrição do local de atendimento
Local nDscFunc:= TamSX3("RJ_DESC")[1]			//Variavel para ajustar tamanho do campo descrição da função
Local nDscTurn:= TamSX3("R6_TURNO")[1]			//Variavel para ajuastar tamanho do campo descrição do turno de trabalho
Local nFunc	:= TamSX3("RA_CODFUNC")[1]		//Variavel para ajustar tamannho do campo Função
Local nAdmiss	:= TamSx3("RA_ADMISSA")[1] + 2	//Variavel para ajustar tamanho do campo Admissão
Local nTurno	:= TamSx3("RA_TNOTRAB")[1]		//Variavel para ajustar tamanho do campo Turno de trabalho
Local nMat		:= TamSx3("RA_MAT")[1]			//Variavel para ajustar tamanho do campo Matricula
Local nNome	:= TamSx3("RA_NOME")[1]			//Variavel para ajustar tamanho do campo Nome do Funcionario
Local cAliasSRA := GetNextAlias()
Local cAliasABB := GetNextAlias()
	

//Criação das Perguntas
CriaSx1()
   
Pergunte(cPerg, .F.)

DEFINE REPORT oReport NAME "TECR880" TITLE STR0001 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport, cAliasABB, cAliasSRA)} DESCRIPTION STR0002

oReport:SetLandscape()

//sessao 1
oSection1 :=TRSection():New(oReport,'',{'SRA','AA1','ABS','SPJ', 'SRJ', 'SR6'},,.F.,.F.)
oSection1:SetHeaderPage()
TRCell():New(oSection1,"AA1_CODTEC" ,"AA1",STR0008,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_NOME"	 ,"SRA",STR0009	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RA_CODFUNC" ,"AA1",STR0006	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"RJ_DESC"	 ,"SRJ",STR0007	,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| POSICIONE("SRJ",1,XFILIAL("SRJ") + (cAliasSRA)->RA_CODFUNC,"RJ_DESC")})
TRCell():New(oSection1,"AA1_CNV"	 ,"AA1",STR0022	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"AA1_TURNO"	 ,"AA1",STR0010	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"R6_DESCRI"	 ,"SR6",STR0011	,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| POSICIONE("SR6",1,XFILIAL("SR6") + (cAliasSRA)->RA_TNOTRAB,"R6_DESC")})
TRCell():New(oSection1,"RA_ADMISSA" ,"SRA",STR0012,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

//sessao 2
oSection2 :=TRSection():New(oReport,'',{'ABB','ABS'},,.F.,.F.)
TRCell():New(oSection2,"ABS_LOCAL"	,"ABS",STR0003	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"ABS_DESCRI","ABS",STR0004	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"A1_COD"		,"SA1",STR0023	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"A1_NOME"	,"SA1",STR0004	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
		
TRFunction():New(oSection1:Cell("RA_NOME"),NIL,"COUNT")

oReport:PrintDialog()
Return Nil

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport

Função responsavél pela impressão do relatório
@author Serviços
@since 02/01/2013
@version P11 R9

@return Nil,Não Retorna Nada
/*/ 
//----------------------------------------------------------------------------------------------------------------------
Static Function PrintReport(oReport, cAliasABB, cAliasSRA)
#IFDEF TOP


Local oSection1 	:= oReport:Section(1)
Local oSection2 	:= oReport:Section(2)
Local cDataDe := DtoS(MV_PAR01)
Local cDataAt := DtoS(MV_PAR02)
Local cLocDe := MV_PAR03
Local cLocAt := MV_PAR04
Local cFuncao := MV_PAR05
Local cCodTec := ""

If Empty(cDataDe)
	cDataDe = DToS(dDataBase)
EndIf

If Empty(cDataAt)
	cDataAt = DToS(dDataBase)
EndIf

If !Empty(MV_PAR03)
	cFuncao = "AND AA1.AA1_FUNCAO = '" + MV_PAR05 + "' "
EndIf
cFuncao := "%"+cFuncao+"%"

If !Empty(cLocDe) .OR. !Empty(cLocAt)
	cLocDe = " AND ABS.ABS_LOCAL >= '"+MV_PAR03+"' AND ABS.ABS_LOCAL >= '"+MV_PAR04+"' "
EndIf
cLocDe := "%"+cLocDe+"%"
	
BEGIN REPORT QUERY oReport:Section(1)	
	BeginSql alias cAliasSRA		
		SELECT * FROM %table:SRA% RA
		INNER JOIN %table:AA1% AA1
		ON RA.RA_FILIAL = %xfilial:SRA% 
		AND RA.RA_MAT = AA1.AA1_CDFUNC
		INNER JOIN %table:SRJ% RJ
		ON AA1.AA1_FUNCAO = RJ.RJ_FUNCAO
		WHERE RA.RA_DEMISSA = ' '
		%exp:cFuncao%
		AND RA.%NotDel%
		AND AA1.%NotDel%
	EndSql
END REPORT QUERY oReport:Section(1)

While  !oReport:Cancel() .AND. (cAliasSRA)->( !Eof() )	

	cCodTec := ( cAliasSRA )->AA1_CODTEC	
	
	BEGIN REPORT QUERY oReport:Section(2)			
		BeginSql alias cAliasABB		
			SELECT ABB.ABB_CODTEC, ABB.ABB_DTINI, ABS.ABS_LOCAL, ABS.ABS_DESCRI, SA1.A1_COD, SA1.A1_NOME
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
			AND ABB.ABB_DTINI >= %exp:cDataDe%
			AND ABB.ABB_DTFIM <= %exp:cDataAt%
			AND ABB.%NotDel%	
			%exp:cLocDe%		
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
Return Nil

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Func

Função responsavél pela filtro dos atendentes
@Sample At880Func(cAlias)
@author Serviços
@since 02/01/2013
@version P11 R9

@return lRet, retorna .T. se o atendente não estiver igual ao anterior
/*/ 
//----------------------------------------------------------------------------------------------------------------------
Function At880Func(cAlias)

Default cAlias := ""

If !Empty(cAlias)
	If cFunc == (cAlias)->ABB_CODTEC
		lRet := .F.
	Else
		cFunc := (cAlias)->ABB_CODTEC
		lRet := .T.	
	EndIf
Else
	lRet := .F.
EndIf

Return(lRet)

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
Static Function CriaSX1() 
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}  

	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0014)	//"Informe a Data Inicial para           "
Aadd (aHelpPor, STR0015)	//"seleção de Efetivos					   "
Aadd (aHelpEng, STR0014)	//"Informe a Data Inicial para           "
Aadd (aHelpEng, STR0015)	//"seleção de Efetivos					   "
Aadd (aHelpSpa, STR0014)	//"Informe a Data Inicial para           "
Aadd (aHelpSpa, STR0015)	//"seleção de Efetivos					   "
	
PutSx1("TECR880","01","Data De?","Data De?","Data De?","mv_ch1","D",08,0,0,"G","NaoVazio()","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0016)	//"Informe a Data Final para           "
Aadd (aHelpPor, STR0017)	//"seleção de Efetivos					   "
Aadd (aHelpEng, STR0016)	//"Informe a Data Final para           "
Aadd (aHelpEng, STR0017)	//"seleção de Efetivos					   "
Aadd (aHelpSpa, STR0016)	//"Informe a Data Final para           "
Aadd (aHelpSpa, STR0017)	//"seleção de Efetivos					   "
	
PutSx1("TECR880","02","Data Ate?","Data Ate?","Data Ate?","mv_ch2","D",08,0,0,"G","NaoVazio()","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0018)	//"Selecione o local de atendimento que  "
Aadd (aHelpPor, STR0019)	//"será feito a busca dos efetivos       "
Aadd (aHelpEng, STR0018)	//"Selecione o local de atendimento que  "
Aadd (aHelpEng, STR0019)	//"será feito a busca dos efetivos       "
Aadd (aHelpSpa, STR0018)	//"Selecione o local de atendimento que  "
Aadd (aHelpSpa, STR0019)	//"será feito a busca dos efetivos       "
	
PutSx1("TECR880","03","Local De?","Local De?","Local De?","mv_ch3","C",08,0,0,"G","","ABS","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0018)	//"Selecione o local de atendimento que  "
Aadd (aHelpPor, STR0019)	//"será feito a busca dos efetivos       "
Aadd (aHelpEng, STR0018)	//"Selecione o local de atendimento que  "
Aadd (aHelpEng, STR0019)	//"será feito a busca dos efetivos       "
Aadd (aHelpSpa, STR0018)	//"Selecione o local de atendimento que  "
Aadd (aHelpSpa, STR0019)	//"será feito a busca dos efetivos       "
	
PutSx1("TECR880","04","Local Ate?","Local Ate?","Local Ate?","mv_ch4","C",08,0,0,"G","","ABS","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0020)	//"Selecione a função que  				  "
Aadd (aHelpPor, STR0021)	//"será feito a busca dos efetivos       "
Aadd (aHelpEng, STR0020)	//"Selecione a função que  				  "
Aadd (aHelpEng, STR0021)	//"será feito a busca dos efetivos       "
Aadd (aHelpSpa, STR0020)	//"Selecione a função que  				  "
Aadd (aHelpSpa, STR0021)	//"será feito a busca dos efetivos       "
	
PutSx1("TECR880","05","Função","Função","Função","mv_ch5","C",06,0,0,"G","","SRJ","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

	
Return Nil