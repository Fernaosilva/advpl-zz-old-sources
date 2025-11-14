#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TECR870.CH"

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECR870

Relatorio de Armas Movimentadas - GESP
@author Serviços
@since 06/01/2013
@version P11 R9

@return Nil,Não Retorna Nada
/*/ 
//----------------------------------------------------------------------------------------------------------------------
Function TECR870()
Local cPerg  	:= "TECR870"
Local cAlias 	:= ""
Local oSA1		:= Nil                //Objeto para armazenar a secao pai

Local nLoc		:= TamSX3("ABS_LOCAL")[1] 	//Variavel para ajustar tamanho do campo Codigo do local de atendimento
Local nLocDes	:= TamSX3("ABS_DESCRI")[1]	//Variavel para ajustar tamanho do campo Descrição do local de atendimento
Local nNome	:= TamSx3("RA_NOME")[1]		//Variavel para ajustar tamanho do campo Nome do Funcionario
Local nGuia	:= TamSx3("TFQ_NGUIA")[1]	//Variavel para ajustar tamanho do campo Numero da Guia
Local nJust	:= TamSx3("TFQ_JUSTIF")[1]	//Variavel para ajustar tamanho do campo Justificativa

	
cAlias	:= GetNextAlias()	

//Criação das Perguntas
CriaSx1()
   
Pergunte(cPerg, .F.)
	
//Relatório
DEFINE REPORT oReport NAME "TECR870" TITLE STR0001 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport, cPerg, cAlias)} //"Armas Movimentadas"
	oReport:SetLandscape() //Escolher o padrão de Impressao como Paisagem 
	 
	 //sessao 1
	DEFINE SECTION oSA1 OF oReport TITLE STR0002 TABLES "SA1" BREAK HEADER //"Clientes"
      
      //Celulas secao 1
			DEFINE CELL NAME "Cod. Local"		OF oSA1 TITLE STR0003			SIZE nLoc		BLOCK {|| If (MV_PAR01 == 1,(cAlias)->ABS_LOCAL,(cAlias)->TER_CODIGO)}	//"Cod. Local"
	   		DEFINE CELL NAME "Descri"			OF oSA1 TITLE STR0004 			SIZE nLocDes 	BLOCK {|| If (MV_PAR01 == 1,(cAlias)->ABS_DESCRI,(cAlias)->TER_DESCRI)}	//"Descrição"
	      	DEFINE CELL NAME "A1_COD"	  		OF oSA1 ALIAS "SA1"								BLOCK {|| If (MV_PAR01 == 1,(cAlias)->A1_COD,"")}	
	      	DEFINE CELL NAME "A1_LOJA"			OF oSA1 ALIAS "SA1"         					BLOCK {|| If (MV_PAR01 == 1,(cAlias)->A1_LOJA,"")}			
	      	DEFINE CELL NAME "A1_NOME"			OF oSA1 ALIAS "SA1"         					BLOCK {|| If (MV_PAR01 == 1,(cAlias)->A1_NOME,"")}	
     		DEFINE CELL NAME "Tipo"				OF oSA1 TITLE STR0005			SIZE 10		BLOCK {|| IIF (MV_PAR01 == 1, STR0006,STR0007)}	//"Tipo"
 	  
	//Sessao 2
	DEFINE SECTION oSession OF oSA1 TITLE STR0008 TABLE "TE0" BREAK HEADER LEFT MARGIN 10	//"Armas"
	
		//Celulas secao 2
   		DEFINE CELL NAME "TE0_COD"		OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_ESPEC"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_ATIVO"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_MARCA"	OF oSession ALIAS "TE0"								BLOCK {|| Posicione("SX5",1,xFilial("SX5")+"79"+(cAlias)->TE0_MARCA,"X5_DESCRI")}
		DEFINE CELL NAME "TE0_CALIBR"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_MODELO"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_VALIDA"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_NUMREG"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_DTREG"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_SINAE"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_SINARM"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_SITUA"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "TE0_DTALOC"	OF oSession ALIAS "TE0"
		DEFINE CELL NAME "Retirado"		OF oSession TITLE STR0009			SIZE nNome		BLOCK {|| (cAlias)->RA_NOME}	//"Retirado Por:"
		DEFINE CELL NAME "Num. Guia"	OF oSession TITLE STR0010			SIZE nGuia		BLOCK {|| IIF (EMPTY((cAlias)->TFQ_NGUIA),STR0012,(cAlias)->TFQ_NGUIA)}//"Guia de Transporte"
		DEFINE CELL NAME "Justif"		OF oSession TITLE STR0011			SIZE nJust		BLOCK {|| IIF (!EMPTY((cAlias)->TFQ_NGUIA),STR0012,STR0013)} //"Justificativa"
		
		
	//Totalizador
	DEFINE FUNCTION FROM oSession:Cell("TE0_COD") OF oSession FUNCTION COUNT TITLE STR0014 //"Total de Armas"		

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
Static Function PrintReport(oReport, cPerg, cAlias)

Local oSection1 	:= oReport:Section(1)	// Objeto secao 1 do relatorio
Local oSection2 	:= oSection1:Section(1)	// Objeto secao 2 do relatorio 
Local cFiltro	   	:= ""      				// String contendo o filtro de busca a ser utilizado com DBF
Local cSQL      	:= ""                 	// String contendo a expressão utilizada na query  
Local cRange		:= ""                    //Contem a expressão Range
Local cBetween	:= "ZZZZZZZZ"				//String para realizar o between nas querys

MakeSqlExp(cPerg)

If (MV_PAR01 == 1) //Local de Atendimento   
	If !Empty(MV_PAR02) //Local de Atendimento De?
		cSQL += "ABS.ABS_LOCAL BETWEEN  '" + MV_PAR02 + "'"
	    If !Empty(MV_PAR03) //Local de Atendimento Ate?
	    	cSQL += " AND '" + MV_PAR03 + "' "
	    Else
	    	cSQL += " AND '" + cBetween +  "' "
	    EndIf
	Else
		cSQL += "ABS.ABS_LOCAL BETWEEN ' ' "
	    If !Empty(MV_PAR03)
	    	cSQL += " AND '" + MV_PAR03 + "' "
	    Else
	    	cSQL += " AND '" + cBetween + "' "
	    EndIf	
	EndIf
	
ElseIf (MV_PAR01 == 2) //Cofre
	If !Empty(MV_PAR04) //Cofre De?
		cSQL += "TER.TER_CODIGO BETWEEN  '" + MV_PAR04 + "'"
	    If !Empty(MV_PAR05) //Local de Atendimento Ate?
	    	cSQL += " AND '" + MV_PAR05 + "' "
	    Else
	    	cSQL += " AND '" + cBetween +  "' "
	    EndIf
	Else
		cSQL += "TER.TER_CODIGO BETWEEN ' ' "
	    If !Empty(MV_PAR05)
	    	cSQL += " AND '" + MV_PAR05 + "' "
	    Else
	    	cSQL += " AND '" + cBetween + "' "
	    EndIf	
	EndIf
		
EndIf

If !Empty(MV_PAR06)
	cRange := SUBSTR(MV_PAR06,2,Len(MV_PAR06))
	cSQL += " AND TE0.TE0_SITUA =" + cRange + " "
EndIf

cSQL := "%"+cSQL+"%" 

If (MV_PAR01 == 1) //Local de Atendimento

	BEGIN REPORT QUERY oSection1
		BeginSql Alias cAlias
			SELECT ABS.ABS_LOCAL, ABS.ABS_DESCRI, SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, 
						TE0.TE0_COD,TE0.TE0_DOC,TE0.TE0_SERIE, TE0.TE0_DTNOTA, TE0.TE0_COMPRA, 
						TE0.TE0_CODFOR, TE0.TE0_LOJA, TE0.TE0_CODPRO, TE0.TE0_ITEM, TE0.TE0_ATIVO, 
						TE0.TE0_MARCA, TE0.TE0_CALIBR, TE0.TE0_MODELO, TE0.TE0_VALIDA,TE0.TE0_NUMREG, 
						TE0.TE0_DTREG, TE0.TE0_SINAE, TE0.TE0_SINARM, TE0.TE0_CDPAIS, 
						TE0.TE0_DTALOC,TE0.TE0_ESPEC,TE0.TE0_LOCAL,TE0.TE0_CODMOV,TE0.TE0_SITUA,
						TFQ.TFQ_RESTRA,TFQ.TFQ_NGUIA,TFQ.TFQ_JUSTIF,TFQ.TFQ_CODIGO,AA1.AA1_CODTEC,AA1.AA1_CDFUNC,SRA.RA_MAT,SRA.RA_NOME
			FROM %Table:ABS% ABS 
				INNER JOIN %Table:TE0% TE0 ON TE0.TE0_LOCAL = ABS.ABS_LOCAL AND TE0.TE0_ENTIDA = 'ABS' AND TE0.%NotDel% 
				LEFT JOIN  %Table:TFQ% TFQ ON TE0.TE0_CODMOV = TFQ.TFQ_CODIGO AND TE0.TE0_COD = TFQ.TFQ_ITARMA AND TFQ.TFQ_ITMOV = '1' AND TFQ.%NotDel%
				LEFT JOIN  %Table:AA1% AA1 ON AA1_CODTEC = TFQ_RESTRA AND AA1.%NotDel%
				LEFT JOIN  %Table:SRA% SRA ON RA_MAT = AA1_CDFUNC AND SRA.%NotDel%
				INNER JOIN %Table:SA1% SA1 ON SA1.A1_COD = ABS.ABS_CODIGO AND SA1.%NotDel%
			WHERE %Exp:cSQL%  AND ABS.%NotDel% 
			ORDER BY ABS.ABS_LOCAL		
		EndSql
	END REPORT QUERY oSection1 
	
	oSection2:SetParentQuery()	
	oSection2:SetParentFilter({|cStage| (cAlias)->ABS_LOCAL == cStage},{|| (cAlias)->TE0_LOCAL })
	oSection1:Print()

ElseIf (MV_PAR01 == 2) //Cofre
	
	BEGIN REPORT QUERY oSection1
		BeginSql Alias cAlias
			SELECT TER.TER_CODIGO, TER.TER_DESCRI, TE0.TE0_COD,TE0.TE0_DOC,TE0.TE0_SERIE, TE0.TE0_DTNOTA, TE0.TE0_COMPRA, 
							TE0.TE0_CODFOR, TE0.TE0_LOJA, TE0.TE0_CODPRO, TE0.TE0_ITEM, TE0.TE0_ATIVO, TE0.TE0_MARCA, TE0.TE0_CALIBR, 
							TE0.TE0_MODELO, TE0.TE0_VALIDA,TE0.TE0_NUMREG, TE0.TE0_DTREG, TE0.TE0_SINAE, TE0.TE0_SINARM, 
							TE0.TE0_CDPAIS, TE0.TE0_DTALOC,TE0.TE0_ESPEC,TE0_LOCAL,TE0.TE0_SITUA,
							TFQ.TFQ_RESTRA,TFQ.TFQ_NGUIA,TFQ.TFQ_JUSTIF,TFQ.TFQ_CODIGO,AA1.AA1_CODTEC,AA1.AA1_CDFUNC,SRA.RA_MAT,SRA.RA_NOME
			FROM %Table:TER% TER 
				INNER JOIN %Table:TE0% TE0 ON TE0.TE0_LOCAL = TER.TER_CODIGO AND TE0.%NotDel% 
				LEFT JOIN  %Table:TFQ% TFQ ON TE0.TE0_CODMOV = TFQ.TFQ_CODIGO AND TE0.TE0_COD = TFQ.TFQ_ITARMA AND TFQ.TFQ_ITMOV = '1' AND TFQ.%NotDel%
				LEFT JOIN  %Table:AA1% AA1 ON AA1_CODTEC = TFQ_RESTRA AND AA1.%NotDel%
				LEFT JOIN  %Table:SRA% SRA ON RA_MAT = AA1_CDFUNC AND SRA.%NotDel%
			WHERE %Exp:cSQL%  AND TER.%NotDel% 
			ORDER BY TER.TER_CODIGO		
		EndSql
	END REPORT QUERY oSection1 
	
	oSection2:SetParentQuery()	
	oSection2:SetParentFilter({|cStage| (cAlias)->TER_CODIGO == cStage},{|| (cAlias)->TE0_LOCAL })
	oSection1:Print()

EndIf

Return Nil	   	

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
Aadd (aHelpPor, STR0015)	//"Selecione o Local que será"
Aadd (aHelpPor, STR0016)	//"realizado a busca"
Aadd (aHelpEng, STR0015)	//"Selecione o Local que será"
Aadd (aHelpEng, STR0016)	//"realizado a busca"
Aadd (aHelpSpa, STR0015)	//"Selecione o Local que será"
Aadd (aHelpSpa, STR0016)	//"realizado a busca"
	
PutSx1("TECR870","01","Local","Local","Local","mv_ch1","N",01,0,0,"C","","","","","mv_par01","Loc. Atendimento","","","","Cofre","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0017)	//"Selecione o local de atendimento que"
Aadd (aHelpPor, STR0018)	//"será feito a busca dos armamentos"
Aadd (aHelpEng, STR0017)	//"Selecione o local de atendimento que"
Aadd (aHelpEng, STR0018)	//"será feito a busca dos armamentos"
Aadd (aHelpSpa, STR0017)	//"Selecione o local de atendimento que"
Aadd (aHelpSpa, STR0018)	//"será feito a busca dos armamentos"
	
PutSx1("TECR870","02","Local De?","Local De?","Local De?","mv_ch2","C",08,0,0,"G","","ABS","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0017)	//"Selecione o local de atendimento que"
Aadd (aHelpPor, STR0018)	//"será feito a busca dos armamentos"
Aadd (aHelpEng, STR0017)	//"Selecione o local de atendimento que"
Aadd (aHelpEng, STR0018)	//"será feito a busca dos armamentos"
Aadd (aHelpSpa, STR0017)	//"Selecione o local de atendimento que"
Aadd (aHelpSpa, STR0018)	//"será feito a busca dos armamentos"
	
PutSx1("TECR870","03","Local Ate?","Local Ate?","Local Ate?","mv_ch3","C",08,0,0,"G","","ABS","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0019)	//"Selecione o Cofre que"
Aadd (aHelpPor, STR0020)	//"será feito a busca dos armamentos"
Aadd (aHelpEng, STR0019)	//"Selecione o Cofre que"
Aadd (aHelpEng, STR0020)	//"será feito a busca dos armamentos"
Aadd (aHelpSpa, STR0019)	//"Selecione o Cofre que"
Aadd (aHelpSpa, STR0020)	//"será feito a busca dos armamentos"
	
PutSx1("TECR870","04","Cofre De?","Cofre De?","Cofre De?","mv_ch4","C",08,0,0,"G","","TER","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0019)	//"Selecione o Cofre que"
Aadd (aHelpPor, STR0020)	//"será feito a busca dos armamentos"
Aadd (aHelpEng, STR0019)	//"Selecione o Cofre que"
Aadd (aHelpEng, STR0020)	//"será feito a busca dos armamentos"
Aadd (aHelpSpa, STR0019)	//"Selecione o Cofre que"
Aadd (aHelpSpa, STR0020)	//"será feito a busca dos armamentos"
	
PutSx1("TECR870","05","Cofre Ate?","Cofre Ate?","Cofre Ate?","mv_ch5","C",08,0,0,"G","","TER","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, STR0021)	//"Selecione a situação  que"
Aadd (aHelpPor, STR0022)	//"será feito a busca dos armamentos"
Aadd (aHelpEng, STR0021)	//"Selecione a situação que"
Aadd (aHelpEng, STR0022)	//"será feito a busca dos armamentos"
Aadd (aHelpSpa, STR0021)	//"Selecione a situação que"
Aadd (aHelpSpa, STR0022)	//"será feito a busca dos armamentos"
	
PutSx1("TECR870","06","Situação","Situação","Situação","mv_ch6","C",02,0,0,"G","","80","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	
	
Return Nil