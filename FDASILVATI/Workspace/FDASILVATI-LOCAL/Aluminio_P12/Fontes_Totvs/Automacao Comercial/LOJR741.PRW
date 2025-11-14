#INCLUDE "REPORT.CH"   
#INCLUDE "LOJR741.CH"

Static cAlias1	:= ""	// Pega o proximo Alias Disponivel

//-------------------------------------------------------------------
/*/{Protheus.doc} LOJR741
Relatorio de nota de entrada classificada com divergencia

@author  Varejo
@version P11.8
@since   15/12/2014
@return  	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LOJR741()

Local oReport		:= Nil //Obj relatorio

cAlias1	:= GetNextAlias()	// Pega o proximo Alias Disponivel

// Verifica as perguntas selecionadas            
Pergunte("LOJR741",.T.)

// Variaveis utilizadas para parametros    
                    
// MV_PAR01          // Filial De ?                            
// MV_PAR02          // Filial Até ?
// MV_PAR03          // Fornecedor De ?                 
// MV_PAR04          // Fornecedor até ?                            
// MV_PAR05          // Data de ?                 
// MV_PAR06          // Data até ?                
// MV_PAR07          // Tipo de relatório    

//Interface de impressao
oReport:=LOJR741Def() 
oReport:PrintDialog() 	

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} LOJR741Def
Rotina que define os itens que serao apresentados

@author  Varejo
@version P11.8
@since   15/12/2014
@return  	
@obs     
@sample
/*/
//-------------------------------------------------------------------                      
Static Function LOJR741Def()

Local oReport		:=	Nil				//Objeto relatorio TReport (Release 4)
Local oSection1 	:=	Nil				//Objeto secao 1 do relatorio (Lista, campos das tabelas) 
Local cTitulo   	:= ""				//Titulo do relatorio 

//Tipo de relatorio Analítico | Sintético
If MV_PAR07 == 1
	cTitulo := STR0001 //"Relatório de notas com divergências - Analítico"	
Else
	cTitulo := STR0002 //"Relatório de notas com divergências - Sintético"	
EndIf

oReport := TReport():New("LOJR741",cTitulo,"LOJR741",{|oReport| LOJR741RPT( oReport )}, STR0003 )// "Notas classificadas com divergência"

//TIPO ANALITICO
If MV_PAR07 == 1

	//Define a secao1 do relatorio, informando que o arquivo principal 
	oSection1 := TRSection():New( oReport, STR0003  ,{ "SF1","SD2","SA2","SB1" } )	//"Notas classificadas com divergências"  
	oSection1 :SetLineStyle()

	//Define as celulas que irao aparecer na secao1
 	
	/*Linha 1*/
	TRCell():New(oSection1,"D1_DOC"			,"SD1"		,,,15,,,"LEFT")	  
	TRCell():New(oSection1,"D1_SERIE"		,"SD1" 	,,,15,,,"LEFT")
	TRCell():New(oSection1,"F1_EMISSAO"	,"SF1" 	,,,15,,,"LEFT")
	TRCell():New(oSection1,"F1_FORNECE"	,"SF1"		,,,15,,,"LEFT")
	TRCell():New(oSection1,"A2_NOME"		,"SA2" 	,,,45,,,"LEFT")	  	
	
	
	/*Linha 2*/
	TRCell():New(oSection1,"D1_ITEM"		,"SD1"		,,,15,,,"LEFT")	  
	TRCell():New(oSection1,"D1_COD"			,"SD1" 	,,,15,,,"LEFT")
	TRCell():New(oSection1,"B1_DESC"		,"SB1" 	,,,15,,,"LEFT")
	TRCell():New(oSection1,"D1_QUANT"		,"SD1" 	,,,15,,,"LEFT")
	TRCell():New(oSection1,"D1_QTDCONF"	,"SD1"		,,,15,,,"LEFT")	
	TRCell():New(oSection1,"DIFERENCA"		,""			,STR0010,,15,,,"LEFT")	//"Diferença"
  	
Else  

	//TIPO SINTETICO

	//Define a secao1 do relatorio, informando que o arquivo principal 
	oSection1 := TRSection():New( oReport, STR0003 ,{ "SF1","SD2"} )	// "Notas classificadas com divergências"   

	TRCell():New(oSection1,"NOTA"  		,"",STR0004					,,,,{|| (cAlias1)->F1_DOC   		})	//"Documento"
	TRCell():New(oSection1,"SERIE" 		,"",STR0005					,,,,{|| (cAlias1)->F1_SERIE   		})	//"Serie"
	TRCell():New(oSection1,"FORNECE" 	,"",STR0006					,,,,{|| (cAlias1)->F1_FORNECE  + " - " + (cAlias1)->A2_NOME 	})	//"Fornecedor"
	TRCell():New(oSection1,"DATA"  		,"",STR0007					,,,,{|| (cAlias1)->F1_EMISSAO   	})	//"Data"
	TRCell():New(oSection1,"TOTAL"		,"",STR0008) 													//"Total"
			
   	TRFunction():New(oSection1:Cell("TOTAL"),NIL,"SUM",, STR0009 ,,,.F.)        //"Total de Notas de Entrada classificadas com divergências"

	oSection1:Cell("NOTA"):SetSize (15)
	oSection1:Cell("SERIE"):SetSize (15) 
	oSection1:Cell("FORNECE"):SetSize (40) 
	oSection1:Cell("DATA"):SetSize (15) 
	oSection1:Cell("TOTAL"):SetSize (10)       

EndIf
                    
Return oReport 


//-------------------------------------------------------------------
/*/{Protheus.doc} LOJR741RPT
Rotina responsavel pela impressao do relatorio
@param	  oReport  - Obejto de relatorio
@author  Varejo
@version P11.8
@since   15/12/2014
@return  	
@obs     
@sample
/*/
//-------------------------------------------------------------------   
Static Function LOJR741RPT(oReport)

Local oSection1 	:= oReport:Section(1) 		//Objeto secao 1 do relatorio (Lista, campos das tabelas SB1)
Local cFiltro		:= ""   						//String contendo o filtro de busca a ser utilizado com DBF   

MakeSqlExpr("LOJR741")      

// MV_PAR01          // Filial De ?                            
// MV_PAR02          // Filial Até ?
// MV_PAR03          // Fornecedor De?                 
// MV_PAR04          // Fornecedor até?                            
// MV_PAR05          // Data de?                 
// MV_PAR06          // Data até?                
// MV_PAR07          // Tipo de relatório  

// FILIAL
If !Empty(MV_PAR01) .OR. !Empty(MV_PAR02)
	cFiltro += 	" AND (F1_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "') "           
Endif

// FORNECEDOR
If !Empty(MV_PAR03) .OR. !Empty(MV_PAR04)
	cFiltro += 	" AND (F1_FORNECE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "') "           
Endif

//DATA
If !Empty(MV_PAR13) .OR. !Empty(MV_PAR14)
	cFiltro += 	" AND (F1_EMISSAO BETWEEN '" + DTOS(MV_PAR05) + "' AND '" + DTOS(MV_PAR06) + "') "           
Endif

cFiltro := "%"+cFiltro+"%"
    

//Inicializa a secao 1
oSection1:BeginQuery()	   
	
//TIPO ANALITICO
If MV_PAR07 == 1	

	BeginSQL alias cAlias1                          	
   		SELECT 	
   			D1_DOC    		,
   			D1_SERIE  		,
   			F1_FORNECE		,
   			F1_EMISSAO 	,
   			A2_NOME	 	,
   			D1_ITEM		,	
			D1_COD			,
			D1_QUANT		,
			D1_QTDCONF		,
			B1_DESC		,
			(D1_QTDCONF - D1_QUANT) DIFERENCA
	   	FROM %table:SF1% SF1
	   	INNER JOIN %table:SD1% SD1 ON SF1.F1_DOC = SD1.D1_DOC AND  SF1.F1_SERIE = SD1.D1_SERIE 
	   	INNER JOIN %table:SB1% SB1 ON SD1.D1_COD = SB1.B1_COD
	   	INNER JOIN %table:SA2% SA2 ON SF1.F1_FORNECE = SA2.A2_COD  AND
	   	SD1.%notDel% AND SA2.%notDel% AND SB1.%notDel%
	   	WHERE SF1.%notDel% %Exp:cFiltro%
	   	AND SF1.F1_STATCON = '4' //Nota classificada com divergencia  
	   	AND SD1.D1_QUANT <> SD1.D1_QTDCONF 		   
	   	ORDER BY F1_DOC
	EndSql  

	//TIPO SINTETICO
Else

	BeginSQL alias cAlias1                          	
   		SELECT 	
   			F1_DOC    		,
   			F1_SERIE  		,
   			F1_FORNECE		,
   			F1_EMISSAO 	,
   			A2_NOME	 	,
   			COUNT(F1_DOC) AS TOTAL   			
	   	FROM %table:SF1% SF1
	   	INNER JOIN %table:SA2% SA2 ON SF1.F1_FORNECE = SA2.A2_COD 
	   	WHERE SF1.%notDel% %Exp:cFiltro%
	   	AND SF1.F1_STATCON = '4' //Nota classificada com divergencia
   		GROUP BY F1_DOC,F1_SERIE	,F1_FORNECE,F1_EMISSAO, A2_NOME	     
	   	ORDER BY F1_DOC
	EndSql  

EndIf    

oSection1:EndQuery() 
	
//Quebra a linha, caso existam muitas colunas
oSection1:SetLineBreak()

//Executa a impressao dos dados, de acordo com o filtro ou query
oSection1:Print()    

Return Nil


