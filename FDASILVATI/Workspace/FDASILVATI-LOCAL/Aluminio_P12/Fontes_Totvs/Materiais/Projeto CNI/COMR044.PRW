#Include "Protheus.Ch"
#Include "Report.Ch"
     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCOMR044   บAutor  ณTiago Tudisco       บ Data ณ  24/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio usado para listar itens fornecidos por fornecedor บฑฑ
ฑฑบ          ณcom ultimo preco e data do mesmo.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CNI                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function COMR044()
Local oReport
Local cPerg := "COMR044"
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ณ CriaSx1 - Cria o Cadastro de Perguntas						 ณ
//ณ Desabilita Pergunte antes dos parametros e impressao		 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
CriaSX1( cPerg )
Pergunte( cPerg, .F. )

oReport := DefCell(cPerg)
oReport:PrintDialog()

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDefCell   บAutor  ณTiago Tudisco       บ Data ณ  11/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que define as celular a serem exibidas no relatorio  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CNI                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DefCell(cPerg)
Local oReport	:= NIL
Local oSection1	:= NIL				
Local oSection2	:= NIL				

Local cTitulo := "Relat๓rio de Itens por Fornecedor - ฺltima Data e Pre็o"

Local cAlias1 	:= GetNextAlias()	// Sugestao da Lista	- Alias do Select para Secao 1 - Fornecedores
Local cAlias2  	:= GetNextAlias()	// Categoria			- Alias do Select para Secao 2 - Produtos
      
Local lPageBreak := .F.
Local aOrd := {}//Vetor com os tipos de ordenacao

//Define o Relatorio - TReport
oReport:=TReport():New("RelItensPreco",cTitulo,cPerg,{|oReport| DefPrint(oReport,cPerg,cAlias1,cAlias2)},;
"Este relat๓rio irแ imprimir informa็๕es referentes aos itens fornecidos pelos fornecedores especificados e seus produtos, contendo a ๚ltima data de compra e pre็o.")
 
oReport:SetLandscape()			// Escolhe o padrao de Impressao como Paisagem
oReport:nFontBody  := 9			// Tamanho da fonte inicial do Reltorio
oReport:nLineHeight:= 25		// Largura da Linha

oSection1:=TRSection():New( oReport,"Fornecedor",{"SD1"},,,,,,,,,,1 )
oSection1:PageBreak (lPageBreak)
oSection1:SetLineStyle()  

TRCell():New(oSection1,"D1_FORNECE"	,"SD1","Fornecedor "	,,06,,,,,,,,,,,.T.)
TRCell():New(oSection1,"A2_NOME"	,"SA2"," "				,,40,,,,,,,,,,,.T.)

oSection2 := TRSection():New(oSection1,"Produtos",{"SD1"},,,,,,,,,,3)
oSection2:SetLineStyle()  
                                                          
TRCell():New(oSection2,"D1_COD"		,"SD1" ,""  ,,10,,,,,,,,,,,)
TRCell():New(oSection2,"B1_DESC"	,"SB1" ,""	,,30,,,,,,,,,,,)
TRCell():New(oSection2,"D1_GRUPO"	,"SD1" ,""	,,05,,,,,,,,,,,)
TRCell():New(oSection2,"BM_DESC"	,"SBM" ,""	,,30,,,,,,,,,,,)
TRCell():New(oSection2,"D1_VUNIT"	,"SD1" ,""	,,15,,,,,,,,,,,)
TRCell():New(oSection2,""		    ,""    ,""  ,,5,,,,,,,,,,,)
TRCell():New(oSection2,"DTEMIS"		,"SD1" ,""	,,10,,,,,,,,,,,)

Return( oReport )        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDefPrint  บAutor  ณTiago Tudisco       บ Data ณ  11/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao responsavel por imprimir o relatorio                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CNI                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DefPrint(oReport,cPerg,cAlias1,cAlias2)
Local oSection1	:= oReport:Section(1)                   // Secao do Fornecedor
Local oSection2	:= oReport:Section(1):Section(1)		/// Secao dos Produtos
Local lFooter  	:= .T.		
Local nRow												// Variavel para pular a pagina na quebra da secao 1
Local cOrder 	:= ""

Local cAntForn	:= " "
Local cAntProd  := " "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuery com os resultados a serem exibidosณ
//ณna Secao 1                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	BEGIN REPORT QUERY oSection1
		BeginSQL alias cAlias1    

			SELECT 	DISTINCT SD1.D1_FORNECE,D1_LOJA,SA2.A2_NOME
			FROM 	%Table:SD1% SD1, %Table:SA2% SA2
			WHERE	SD1.D1_FILIAL 	= %xFILIAL:SD1% 							AND
					SD1.D1_FORNECE 	= SA2.A2_COD 								AND
					SD1.D1_LOJA		= SA2.A2_LOJA								AND
					SD1.D1_FORNECE	BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 	AND
					SD1.D1_LOJA		BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%	AND
					SD1.D1_EMISSAO	BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%	AND
					SD1.%NotDel%
			ORDER BY SD1.D1_FORNECE 
	
		EndSQL                    
		
	END REPORT QUERY oSection1 	 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuery com os resultados a serem exibidosณ
//ณna Secao 2                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	BEGIN REPORT QUERY oSection2
		BeginSQL alias cAlias2    
			
			Column DTEMIS 	AS date
					
			SELECT SD1.D1_FORNECE, SD1.D1_COD, SB1.B1_DESC, SD1.D1_GRUPO, SBM.BM_DESC,SD1.D1_VUNIT, MAX(SD1.D1_EMISSAO) AS DTEMIS 
			FROM SD1010 SD1, SB1010 SB1, SBM010 SBM, SF4010 SF4
			WHERE	SD1.D1_FILIAL	= %xFILIAL:SD1%								AND
					SD1.D1_COD		= SB1.B1_COD								AND
					SD1.D1_GRUPO	= SBM.BM_GRUPO								AND
					SD1.D1_TES		= SF4.F4_CODIGO								AND
					SD1.D1_FILIAL	= SF4.F4_FILIAL								AND
					SD1.D1_TIPO		= 'N'										AND
					SF4.F4_UPRC		= 'S'										AND
					SD1.D1_FORNECE	= %report_param:(cAlias1)->D1_FORNECE%		AND
					SD1.D1_LOJA		= %report_param:(cAlias1)->D1_LOJA%		AND   
					SD1.D1_EMISSAO	BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%	AND
					SD1.%NotDel%                     
			GROUP BY SD1.D1_FORNECE, SD1.D1_COD, SD1.D1_VUNIT, SB1.B1_DESC, SD1.D1_GRUPO, SBM.BM_DESC
			ORDER BY DTEMIS DESC, SD1.D1_FORNECE,SD1.D1_COD
 		
	EndSQL
END REPORT QUERY oSection2
                                  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLoop de impressao das linhas do relatorioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While !oReport:Cancel() .AND. (cAlias1)->(!Eof())   //Regra de impressao 
	oSection1:Init()    
	/// Executa a query da secao 2
	oSection2:ExecSql()	
   
	If  !(cAlias2)->(Eof()) //imprime cabecalho (Secao 1)
		oSection1:PrintLine()
	    
		//IMPRESSAO SECAO 2        
		nRow := oReport:Row()//LINHA ATUAL 
		
		oReport:PrintText("     Produto"		,nRow,oSection2:Cell('D1_COD'):ColPos()	)
		oReport:PrintText("     Descri็ใo"		,nRow,oSection2:Cell('B1_DESC'):ColPos()	)
		oReport:PrintText("    Grupo"			,nRow,oSection2:Cell('D1_GRUPO'):ColPos()	)
		oReport:PrintText("    Descri็ใo"		,nRow,oSection2:Cell('BM_DESC'):ColPos()	)
		oReport:PrintText("           ฺlt. Pre็o"	,nRow,oSection2:Cell('D1_VUNIT'):ColPos()	)
		oReport:PrintText("    Dt. ฺlt. Pre็o"  ,nRow,oSection2:Cell('DTEMIS'):ColPos())
		oReport:SkipLine() 

		While !oReport:Cancel() .And. !(cAlias2)->(Eof())

   			If !(cAntForn == (cAlias2)->D1_FORNECE .And. cAntProd == (cAlias2)->D1_COD)	   	

	   			cAntForn := (cAlias2)->D1_FORNECE 
		   		cAntProd := (cAlias2)->D1_COD
		   		
				oSection2:Init()
				oSection2:PrintLine()

			EndIf
			                 	
			(cAlias2)->(DbSkip())
		End                              
		
		
		oReport:SkipLine()//Pula uma linha
		oReport:FatLine() //Desenha uma Linha
	
	EndIf
     oSection2:Finish()
	(cAlias1)->(DbSkip())  
End
oSection1:Finish()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaSx1   บAutor  ณTiago Tudisco       บ Data ณ  11/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para criar o grupo de perguntas do relatorio COMR042 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CNI                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaSx1( cPerg )

PutSx1( cPerg, "01", "Fornecedor de?"  	, " ", " ", "MV_CH01" , "C", 6 ,0,0,"G","","SA2" 	,,,"MV_PAR01","","","",""		,"","","","","","","","","","","","" )
PutSx1( cPerg, "02", "Fornecedor at้?" 	, " ", " ", "MV_CH02" , "C", 6 ,0,0,"G","","SA2" 	,,,"MV_PAR02","","","","ZZZZZZ"	,"","","","","","","","","","","","" )
PutSx1( cPerg, "03", "Loja de?"     	, " ", " ", "MV_CH03" , "C", 2 ,0,0,"G","","" 		,,,"MV_PAR03","","","",""		,"","","","","","","","","","","","" )    
PutSx1( cPerg, "04", "Loja at้?"    	, " ", " ", "MV_CH04" , "C", 2 ,0,0,"G","","" 		,,,"MV_PAR04","","","","ZZ"		,"","","","","","","","","","","","" )
PutSx1( cPerg, "05", "Perํodo de?"     	, " ", " ", "MV_CH05" , "D", 8 ,0,0,"G","","" 		,,,"MV_PAR05","","","",""		,"","","","","","","","","","","","" )    
PutSx1( cPerg, "06", "Perํodo at้?"    	, " ", " ", "MV_CH06" , "D", 8 ,0,0,"G","","" 		,,,"MV_PAR06","","","",""		,"","","","","","","","","","","","" )

Return                                  		