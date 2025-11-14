#Include 'Protheus.ch'
#Include 'GPER030AUS.ch'
#Include 'report.ch'

/*
_____________________________________________________________________


Programa:  GPER030AUS   Autor: Raquel Hager          Data:  22/11/11 
 
Desc.:     Localização Austrália - Recibo de Pagamento  
Uso:       AP                                                       
_____________________________________________________________________
*/

Function GPER030AUS()
Local   oReport
Private cAlias    := "SRA"                                        
Private aInfo     := {}
Private cProcesso := ""
Private cPeriodo  := ""

			//Variaveis utilizadas para parametros                          
			// mv_par01        //  Processo                                      
			// mv_par02        //  Roteiro                       
			// mv_par03        //  Periodo                                  
			// mv_par04        //  Numero de Pagamento                                   
			// mv_par05        //  Filial                                    
			// mv_par06        //  Matricula                                 
			// mv_par07        //  Categoria 
			// mv_par08        //  Situacao 
			// mv_par09        //  Mensagem                                 

			oReport:=ReportDef()      			

			oReport:SetEdit(.F.)                  // Nao permite personilizar o relatorio, desabilitando o botao <Personalizar>		
			oReport:PrintDialog() 				  // Dialog de configuracao de Impressao
		    oReport:HideFooter()                 // Desabilita rodape
 

Return



/*
_____________________________________________________________________


Programa:  ReportDef   Autor: Raquel Hager           Data:  22/11/11 
 
Desc.:     Essa função tem como objetivo definir as seções, células,   
           totalizadores do relatório.
Uso:       AP                                                       
_____________________________________________________________________
*/



Static Function ReportDef()
// Grupo de Perguntas      
	Local cPerg      := "GPER030AUS"
// Declaracao de Sections	                                                             
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4 
	Local oSection5
	Local oSection6 
	Local oSection7
	Local oBreakPg  
// Variavel utilizada para ordenacao
	Private aOrd     := {"Matricula", "Nome"} 

// Criacao dos componentes de impressão                                    
DEFINE REPORT oReport NAME "GPER030AUS"  TITLE OemToAnsi(STR0001) PARAMETER cPerg ACTION {|oReport| PrintReport(oReport) }  DESCRIPTION OemToAnsi(STR0002) 
    
    
    // Section 1 - Dados do Empregador
    DEFINE SECTION oSection1 OF oReport   ORDERS aOrd TABLE "SRA","SM0"
    
    	DEFINE CELL NAME "filial"	              OF oSection1   Size 35           Title OemToAnsi(STR0003)
		DEFINE CELL NAME "abn"	                  OF oSection1   Size 15           Title OemToAnsi(STR0004)                  Block { || SubStr(aInfo[8],1,11)} 
		DEFINE CELL NAME "f_prev_e"               OF oSection1   Size 30           Title OemToAnsi(STR0005)
              
    // Section 2 - Dados do Funcionário
	DEFINE SECTION oSection2 OF oSection1 ORDERS aOrd TABLE "SRA"

		DEFINE CELL NAME "dt_pagamento"           OF oSection2   Size  TamSX3("RCH_DTPAGO")[1]+10                      Title OemToAnsi(STR0006)
		DEFINE CELL NAME "pe_pagamento"	          OF oSection2   Size  25											   Title OemToAnsi(STR0007)
	 
    // Section 3  - Dados do Funcionário
	DEFINE SECTION oSection3 OF oSection2 ORDERS aOrd TABLE "SRA","SRJ"
	
	    DEFINE CELL NAME "matricula"	          OF oSection3   Size  TamSX3("RA_MAT")[1]+TamSX3("RA_NOME")[1]       Title OemToAnsi(STR0008)
		DEFINE CELL NAME "RJ_DESC"	              OF oSection3   Size  TamSX3("RJ_DESC")[1]                            
	
		DEFINE CELL NAME "separ1"                 OF oSection3   Size 5                          Title " "
		
		DEFINE CELL NAME "RGE_SANUAL"	          OF oSection3   Size  TamSX3("RGE_SANUAL")[1]   Title OemToAnsi(STR0009) Picture "@E 999,999,999.99"  Align Right
		DEFINE CELL NAME "salario_hora"	          OF oSection3   Size  TamSX3("RGE_SANUAL")[1]   Title OemToAnsi(STR0010) Picture "@E 999,999,999.99"  Align Right
		
		DEFINE CELL NAME "separ2"                 OF oSection3   Size 5                          Title " "
		
		DEFINE CELL NAME "f_prev_f"              OF oSection3    Size 30                         Title OemToAnsi(STR0005)
	
	// Section 4  - Títulos
	DEFINE SECTION oSection4 OF oSection3   
	
		DEFINE CELL NAME "titulo_p"               OF oSection4  Size 46                        Title " " Block{|| OemToAnsi(STR0011) }  Align Center		
		DEFINE CELL NAME "titulo_d"               OF oSection4  Size 47                        Title " " Block{|| OemToAnsi(STR0012) }  Align Center		
		DEFINE CELL NAME "titulo_b"               OF oSection4  Size 47                        Title " " Block{|| OemToAnsi(STR0013) }  Align Center

	   	
    // Section 5  - Verbas
	DEFINE SECTION oSection5 OF oSection4 
	
		DEFINE CELL NAME "CODVERBP"               OF oSection5  Size 3  Title OemToAnsi(STR0014)  Align Center  
		DEFINE CELL NAME "DESVERBP"    			  OF oSection5  Size 20 Title OemToAnsi(STR0015) 			   
		DEFINE CELL NAME "HORVERBP"    			  OF oSection5  Size 8  Title OemToAnsi(STR0016)  Align Right		
		DEFINE CELL NAME "VALVERBP"               OF oSection5  Size 12 Title OemToAnsi(STR0017)  Align Right			   
		
		DEFINE CELL NAME "separ1"                 OF oSection5  Size 5  Title " "
		
		DEFINE CELL NAME "CODVERBD"               OF oSection5  Size 3  Title OemToAnsi(STR0014)  Align Center 
		DEFINE CELL NAME "DESVERBD"               OF oSection5  Size 20 Title OemToAnsi(STR0015)			    
		DEFINE CELL NAME "HORVERBD"               OF oSection5  Size 8  Title OemToAnsi(STR0016)  Align Right	   
		DEFINE CELL NAME "VALVERBD"               OF oSection5  Size 12 Title OemToAnsi(STR0017)  Align Right			
		
		DEFINE CELL NAME "separ2"                 OF oSection5  Size 5  Title " "
		
		DEFINE CELL NAME "CODVERBB"               OF oSection5  Size 3  Title OemToAnsi(STR0014)  Align Center
		DEFINE CELL NAME "DESVERBB"               OF oSection5  Size 20 Title OemToAnsi(STR0015)			   
		DEFINE CELL NAME "HORVERBB"               OF oSection5  Size 8  Title OemToAnsi(STR0016)  Align Right				
		DEFINE CELL NAME "VALVERBB"               OF oSection5  Size 12 Title OemToAnsi(STR0017)  Align Right	
		
		
    
    // Section 6  - Totais
	DEFINE SECTION oSection6   OF oSection5 ORDERS aOrd TABLE "SRA"  
	 
	           		   		
		DEFINE CELL NAME "TOTVALP"            OF oSection6    Size 12  Title OemToAnsi(STR0018)    Align Right  Picture "@E 999,999,999.99"			    
	    
	    DEFINE CELL NAME "separ1"             OF oSection6    Size 10  Title " "                   Align Center Block {|| "(-)" }
		
		DEFINE CELL NAME "TOTVALD"            OF oSection6    Size 18  Title OemToAnsi(STR0019)    Align Right  Picture "@E 999,999,999.99"		
		
		DEFINE CELL NAME "separ2"             OF oSection6    Size 10  Title " "                   Align Center  Block {|| "(=)" }
		
		DEFINE CELL NAME "TOTAL"               OF oSection6   Size 18  Title OemToAnsi(STR0020)    Align Right  Picture "@E 999,999,999.99"                                                 		
		
		
	// Section 7  - Mensagem Rodape
   	DEFINE SECTION oSection7   OF oSection6  TABLE "SRA"	
		
        DEFINE CELL NAME "Msg"               OF oSection7   Size 99   Title OemToAnsi(STR0021) 
        
        // Quebra de pagina
        DEFINE BREAK oBreakPg 	OF oSection7 WHEN {||(cAlias)->RA_FILIAL + (cAlias)->RA_MAT }
	    oBreakPg:SetPageBreak(.T.) 
       
	    
	   
Return(oReport)


/*
_____________________________________________________________________


Programa:  PrintReport  Autor: Raquel Hager          Data:  22/11/11  

Desc.:     Imprime o relatorio  de acordo com as secoes/celulas 
           criadas na funcao ReportDef.  
Uso:       AP                                                       
_____________________________________________________________________
*/

Static Function PrintReport( oReport )  
Local oSection1   := oReport:Section(1)  
Local oSection2   := oReport:Section(1):Section(1)
Local oSection3   := oReport:Section(1):Section(1):Section(1)
Local oSection4   := oReport:Section(1):Section(1):Section(1):Section(1)  
Local oSection5   := oReport:Section(1):Section(1):Section(1):Section(1):Section(1)
Local oSection6   := oReport:Section(1):Section(1):Section(1):Section(1):Section(1):Section(1)
Local oSection7   := oReport:Section(1):Section(1):Section(1):Section(1):Section(1):Section(1):Section(1)
Local cProc       := If ( !Empty(mv_par01), mv_par01 , " ")
Local cRot        := If ( !Empty(mv_par02), mv_par02 , " ")
Local cPer        := If ( !Empty(mv_par03), mv_par03 , " ")
Local cNmPg       := If ( !Empty(mv_par04), mv_par04 , " ")
Local cCat        := If ( !Empty(mv_par07), mv_par07 , " ")
Local CSit        := If ( !Empty(mv_par08), mv_par08 , " ") 
Local cMsg        := If ( !Empty(mv_par09), mv_par09 , " none") 
Local nPersel     := 1
Local cSitQuery   := ""
Local cCatQuery   := ""
Local cMatAnt     := ""
Local aMat        := {}
Local aProv       := {}
Local aDes        := {}
Local aBas        := {}  
Local nCont       := 0
Local cValP       := 0
Local cValD       := 0
Local nReg
Local nOrdem
Local cOrder
Local nMaior
Private cRespF   := ""
Private cRespE   := ""


            
	//-- Modifica variaveis para a Query
	For nReg:=1 to Len(cSit)
		cSitQuery += "'"+Subs(cSit,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cSit)
			cSitQuery += "," 
		Endif
	Next nReg     
	cSitQuery := "%" + cSitQuery + "%"
	
	For nReg:=1 to Len(cCat)
		cCatQuery += "'"+Subs(cCat,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cCat)
			cCatQuery += "," 
		Endif
	Next nReg
	cCatQuery := "%" + cCatQuery + "%"
	

	//-- Ordem de Impressao
	nOrdem		:= oReport:GetOrder()
	if nOrdem == 1
		cOrder := "%RA_FILIAL, RA_MAT, RV_TIPOCOD%"
    elseif nOrdem == 2
       cOrder := "%RA_FILIAL, RA_NOME, RV_TIPOCOD%"
    endif

   //-- Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
	MakeSqlExpr("GPER030AUS")

	cAlias	:= GetNextAlias() 
	
	Begin Report Query oSection5
	BeginSql alias cAlias

		SELECT RA_FILIAL,RA_MAT, RGE_SANUAL, RGE_HRSMES, RGE_SUPFUN, RJ_DESC, RC_PD, RV_DESC, RV_TIPOCOD, RC_HORAS, RC_VALOR, RA_NOME, RJ_DESC, RCH_DTINI, RCH_DTFIM,RCH_DTPAGO 
		FROM %table:SRA%
		INNER JOIN %table:RCH%
		ON %table:SRA%.RA_PROCES  = %table:RCH%.RCH_PROCES
		INNER JOIN %table:SRJ%
		ON %table:SRA%.RA_CODFUNC  = %table:SRJ%.RJ_FUNCAO 		
		INNER JOIN %table:SRC%
		ON %table:SRA%.RA_MAT  = %table:SRC%.RC_MAT
		INNER JOIN %table:SRV%
		ON %table:SRC%.RC_PD  = %table:SRV%.RV_COD  
		INNER JOIN %table:RGE%
		ON %table:SRA%.RA_MAT  = %table:RGE%.RGE_MAT
		WHERE   RA_CATFUNC	IN	(%exp:Upper(cCatQuery)%)  AND    
		        RA_SITFOLH  IN	(%exp:Upper(cSitQuery)%)  AND
		        RCH_PROCES  =  %exp:Upper(cProc)%         AND 
		        RCH_PER     =  %exp:Upper(cPer)%          AND 
		        RCH_PERSEL  =  %exp: nPerSel%             AND 
		        RCH_NUMPAG  =  %exp:Upper(cNmPg)%         AND 
		        RCH_ROTEIR  =  %exp:Upper(cRot)%          AND			  
		 	    %table:SRA%.%notDel% AND
		 	    %table:RCH%.%notDel% AND
		 	    %table:SRJ%.%notDel% AND
		 	    %table:SRC%.%notDel% AND
		 	    %table:SRV%.%notDel% AND
		 	    %table:RGE%.%notDel%
			ORDER BY %exp:cOrder%

	EndSql       
	END REPORT QUERY oSection5 PARAM mv_par05, mv_par06
	 
	
	oSection1:SetParentQuery(.T.)
	oSection2:SetParentQuery(.T.)
	oSection3:SetParentQuery(.T.)
	oSection4:SetParentQuery(.T.) 

	// Impressao em em tipo linha
	oSection1:lLineStyle := .T.   
    oSection2:lLineStyle := .T.
    oSection3:lLineStyle := .T.
    oSection4:lLineStyle := .T.
    
    oSection3:SetCols(1)
    	             
	oSection1:Cell("filial"):SetBlock({ || SubStr((cAlias)->RA_FILIAL +  aInfo[3], 1, 30) })
	oSection1:Cell("f_prev_e"):SetBlock({|| cRespE })
	oSection2:Cell("dt_pagamento"):SetBlock({||  Dtoc((cAlias)->RCH_DTPAGO ) })
	oSection2:Cell("pe_pagamento"):SetBlock({|| Dtoc( (cAlias)->RCH_DTINI ) + " to " + Dtoc( (cAlias)->RCH_DTFIM  ) }) 
	oSection3:Cell("matricula"):SetBlock({|| (cAlias)->RA_MAT + " - " + (cAlias)->RA_NOME })
	oSection3:Cell("RJ_DESC"):SetBlock({|| (cAlias)->RJ_DESC })
	oSection3:Cell("RGE_SANUAL"):SetBlock({|| (cAlias)->RGE_SANUAL })
	oSection3:Cell("salario_hora"):SetBlock({|| (cAlias)->RGE_SANUAL/(cAlias)->RGE_HRSMES }) 
	oSection3:Cell("f_prev_f"):SetBlock({|| If ( (cRespF == cRespE ) , oSection3:Cell("f_prev_f"):Hide(), EvaL({|| oSection3:Cell("f_prev_f"):Show(), cRespF}) ) })  
	
	oSection6:Cell("TOTVALP"):SetBlock({|| cValP })
	oSection6:Cell("TOTVALD"):SetBlock({|| cValD })
	oSection6:Cell("TOTAL"):SetBlock({|| cValP - cValD }) 
    

    If (cMsg != " none")  
	    oSection7:Cell("Msg"):SetBlock({|| cMsg })
     EndIf
    
	oSection1:OnPrintLine({|| fInfo(@aInfo,(cAlias)->RA_FILIAL) , FdPrev((cAlias)->RA_FILIAL, (cAlias)->RGE_SUPFUN) })	                                                                   
    
    
    // Tratamento para colunamento de verbas
	While (cAlias)->( !Eof() )
		If (cMatAnt != (cAlias)->RA_FILIAL+(cAlias)->RA_MAT)

			oReport:SkipLine()
			oReport:FatLine()
			oReport:SkipLine()
			oReport:PrtCenter("PAY SLIP")
			oReport:SkipLine(2)
			oReport:FatLine()
			oReport:SkipLine()
			  
			// Informacoes do empregador
     		oSection1:Init()
     		oSection1:PrintLine()
     		oSection1:Finish()         
     				
     		// Informacoes do funcionario
     		oSection2:Init()
     		oSection2:PrintLine()
     		oSection2:Finish()
     				
         	oSection3:Init()
         	oSection3:PrintLine()
         	oSection3:Finish()
         			
            // Titulo - Proventos/Descontos/Bases
            oSection4:Init()
            oSection4:PrintLine()
            oSection4:Finish()				

			cMatAnt := (cAlias)->RA_FILIAL+(cAlias)->RA_MAT
			aMat  := {}  
			aProv := {}
			aDes  := {}
			aBas  := {}
					
			While (cAlias)->(!Eof()) .And. (cMatAnt == (cAlias)->RA_FILIAL+(cAlias)->RA_MAT)
				DO CASE
					// Verbas de Provento
					CASE (cAlias)->RV_TIPOCOD == "1"
						// Carrega matriz de provento
						AADD(aProv, {(cAlias)->RC_PD, (cAlias)->RV_DESC, (cAlias)->RC_HORAS, (cAlias)->RC_VALOR})
					// Verbas de Desconto
					CASE (cAlias)->RV_TIPOCOD == "2"
						// Carrega matriz de desconto
						AADD(aDes, {(cAlias)->RC_PD, (cAlias)->RV_DESC, (cAlias)->RC_HORAS, (cAlias)->RC_VALOR})
					// Verbas de Base
					CASE (cAlias)->RV_TIPOCOD == "3" .OR.  (cAlias)->RV_TIPOCOD == "4"
						// Carrega matriz de base
						AADD(aBas, {(cAlias)->RC_PD, (cAlias)->RV_DESC, (cAlias)->RC_HORAS, (cAlias)->RC_VALOR})
				END CASE
				(cAlias)->(dbSkip())	     
			End
	
			AADD(aMat,aProv)
			AADD(aMat,aDes)
			AADD(aMat,ABas) 
			nMaior := MAX(Len(aProv),MAX(Len(aDes),Len(aBas)))    
	           
	        oSection5:Init()
	        For nCont := 1 to nMaior    
				    
				oSection5:Cell("CODVERBP"):SetValue( if((nCont <= Len(aMat[1])), aMat[1,nCont,1], "") ) 
				oSection5:Cell("DESVERBP"):SetValue( if((nCont <= Len(aMat[1])), SubStr(aMat[1,nCont,2],1,20) , "") )
				oSection5:Cell("HORVERBP"):SetValue( if((nCont <= Len(aMat[1])), Transform(aMat[1,nCont,3],"@E 999.99") , "") )
				oSection5:Cell("VALVERBP"):SetValue( if((nCont <= Len(aMat[1])), Transform(aMat[1,nCont,4],"@E 999,999,999.99"), "") )
			   	If( nCont <= Len(aMat[1]) )
					If (cValToChar(aMat[1,nCont,4]) != "")
						cValP += aMat[1,nCont,4]
					Endif 
				Endif
						                                                     
				oSection5:Cell("CODVERBD"):SetValue( if((nCont <= Len(aMat[2])), aMat[2,nCont,1], "") )
				oSection5:Cell("DESVERBD"):SetValue( if((nCont <= Len(aMat[2])), SubStr(aMat[2,nCont,2],1,20), "") )
				oSection5:Cell("HORVERBD"):SetValue( if((nCont <= Len(aMat[2])), Transform(aMat[2,nCont,3],"@E 999.99") , "") )
				oSection5:Cell("VALVERBD"):SetValue( if((nCont <= Len(aMat[2])), Transform(aMat[2,nCont,4],"@E 999,999,999.99"), "") )			   
				If( nCont <= Len(aMat[2]) )
					If ( cValToChar(aMat[2,nCont,4]) != "")
						cValD += aMat[2,nCont,4]
					Endif
				Endif
						
				oSection5:Cell("CODVERBB"):SetValue( if((nCont <= Len(aMat[3])), aMat[3,nCont,1], "") )
				oSection5:Cell("DESVERBB"):SetValue( if((nCont <= Len(aMat[3])), SubStr(aMat[3,nCont,2],1,20), "") )
				oSection5:Cell("HORVERBB"):SetValue( if((nCont <= Len(aMat[3])), Transform(aMat[3,nCont,3],"@E 999.99") , "") )
				oSection5:Cell("VALVERBB"):SetValue( if((nCont <= Len(aMat[3])), Transform(aMat[3,nCont,4],"@E 999,999,999.99"), "") ) 
		 
				    
				oSection5:PrintLine()
			Next nCont 
	        oSection5:Finish()			
		    
		    // Totais
            oSection6:Init()
            oSection6:PrintLine()
            oSection6:Finish()
            
            
            // Mensagem
            If (cMsg != " none")
                oReport:SkipLine()                  
	            oSection7:Init() 
	            oReport:SkipLine(2)
	            oSection7:PrintLine()
	            oSection7:Finish()
            EndIf	  
                  
					
		EndIf
    EndDo  
    
    
Return(.T.)


/*
_____________________________________________________________________


Programa:  FdPrev  Autor: Raquel Hager          Data:  22/11/11  

Desc.:     Retorna Fundo de Previdência
Uso:       AP   
Parametros: cCont    - Filial do Funcionario.
            cCodFunf - Codigo de Fundo de Previdencia do 
                       funcionario.                                                    
_____________________________________________________________________
*/
function FdPrev(cCont, cCodFunF)
Local nPos2
Local nPos3                  
Local nPos4
Local cCodFP2
Local cFundoF
Local cFundoE
    
	dbSelectArea("SRA")	
	dbSetOrder(1)
	dbSeek((cAlias)->RA_FILIAL+(cAlias)->RA_MAT)

	// AUS_S00101 - Tabela auxiliar S001 
	// S001 - Filial[1], Mês/Ano, Sequência , Fundo[4], Payroll Tax
	// AUS_S00701 - Tabela auxiliar S007
	// S007 - Filial[1], Mês/Ano, Sequência , Código[4], Descrição[5]
	//Empregador
	nPos3     := fPosTab("S001", cCont, "=", 1)   
	If(nPos3 == 0)
   		nPos3 := fPosTab("S001",Space(TamSX3("RA_FILIAL")[1]), "=", 1)
   		If (nPos3 == 0) 
			cFundoE   := " "
			cCodFp2   := " "
   		Else
	   		cCodFp2   := fTabela("S001", nPos3,4)
			nPos4     := fPosTab("S007", cCodFp2, "=", 4)
			cFundoE   := fTabela("S007", nPos4,5)
			cRespE    := SubStr(cFundoE ,1,30)
   		EndIf
    Else
		cCodFp2   := fTabela("S001", nPos3,4)
		nPos4     := fPosTab("S007", cCodFp2, "=", 4)
		cFundoE   := fTabela("S007", nPos4,5)
		cRespE    := SubStr(cFundoE ,1,30)	  
    EndIf
	
	// Funcionario
	// Se codido de Fundo do funcionario e igual codigo de Fundo do empregador	
	If(cCodFunF == cCodFp2) 
		cRespF    := SubStr(cFundoE ,1,30) 		  
	else
	    nPos2     := fPosTab("S007", cCodFunF, "=", 4) 	
	    cFundoF   := fTabela("S007", nPos2,5)
	    cRespF    := SubStr(cFundoF ,1,30) 	
	EndIf 
	
	
return nil		