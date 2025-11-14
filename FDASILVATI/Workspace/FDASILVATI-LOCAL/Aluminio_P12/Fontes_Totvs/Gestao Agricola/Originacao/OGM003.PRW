#INCLUDE "OGM003.ch" 
#include "protheus.ch"


/** {Protheus.doc} OGM003
Rotina para cálculo de quebra técnica

@param: 	Nil
@author: 	Fabiane Schulze
@since: 	04/11/2013
@Uso: 		SIGAARM - Originação de Grãos
*/
Function OGM003()

Local oReport		:= Nil

Private cPergunta	:= "OGM0030001"					   
Private cTipoPeriodo, nQuebra
Private dDataCalc
Private oBrowse
Private cAliMKB
Private cAliMKB2
Private aCpMKB
Private cMarca := GetMark()
Private cChave
Private cTesDev	:= Space( TamSX3( "F4_CODIGO"  )[1] )
	
	aMKB :=    {{"OK"         ,"C",02,0},;
				{"CONTRATO" ,"C",TamSX3("NJR_CODCTR")[1],0},;
				{"CODENT" ,"C",TamSX3("NJR_CODENT")[1],0},;
				{"NOMENT" ,"C",TamSX3("NJR_NOMENT")[1],0},;
				{"LOJENT" ,"C",TamSX3("NJR_LOJENT")[1],0},;
				{"NLJENT" ,"C",TamSX3("NJR_NLJENT")[1],0},;				
				{"PERIODO"  ,"D",TamSX3("NJR_DATA")[1],0},;
				{"TIPOPER"  ,"C",09,0},;
				{"QTDE"  ,"N",03,0},;
				{"QUEBRA"  ,"N",10,2},;
				{"SALDO" ,"N",18,2},;
				{"VLRBAS"  ,"N",TamSX3("NJR_VLRBAS")[1],0},;
				{"TABELA"  ,"C",TamSX3("NJR_TABELA")[1],0},;				
				{"PERQUE"  ,"N",TamSX3("NJR_PERQUE")[1],0},;
				{"SAFRA"  ,"C",TamSX3("NJR_CODSAF")[1],0},;
				{"CODPRO"  ,"C",TamSX3("NJR_CODPRO")[1],0},;
				}	
				
	aCpMKB  := {;
				{STR0001 ,"CONTRATO","C",TamSX3("NJR_CODCTR")[1],0, "@!"},; //"Contrato"
				{STR0002  ,"CODENT","C",TamSX3("NJR_CODENT")[1],0, "@!"},; //"Cod. Entidade"
				{STR0003  ,"NOMENT","C",TamSX3("NJR_NOMENT")[1],0, "@!"},;				 //"Nome Entidade"
				{STR0004  ,"LOJENT","C",TamSX3("NJR_LOJENT")[1],0, "@!"},; //"Cod. Loja"
				{STR0005  ,"NLJENT","C",TamSX3("NJR_NLJENT")[1],0, "@!"},;								 //"Nome Loja"
				{STR0006  ,"SAFRA","C",TamSX3("NJR_CODSAF")[1],0, "@!"},;				 //"Safra"
				{STR0007  ,"CODPRO","C",TamSX3("NJR_CODPRO")[1],0, "@!"},;	 //"Produto"
				{STR0009 ,"TIPOPER","C",09,0, "@!"},;     //"Tipo Periodo"
				{STR0010  ,"QTDE","N",03,0, "@E 999"},; //"Quantidade"
				{STR0011 , "SALDO","N",18,2, "@E 9999999999999999.99"},; //"Saldo"
				{STR0012 , "PERQUE","N",03,0, "@E 999"},;							 //"Perc.Quebra"
				{STR0013, "QUEBRA","N",10,2, "@E 99999999.99"};			 //"Quebra"
				} 				

	cAliMKB := ARMACRIATAB({aMKB,{"CONTRATO","OK+CONTRATO","CODENT+SAFRA+CODPRO"}}) 
	cAliMKB2 := ARMACRIATAB({aMKB,{"CONTRATO","PERIODO"}})	

If TRepInUse()

	AjustaSX1()
	Pergunte( cPergunta, .f. )
	oReport := ReportDef()
	oReport:PrintDialog()

EndIf

Return( Nil )


/** {Protheus.doc} ReportDef
Funcao para geracao do relatório

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OGR020 - Impressao de Movimentos da Entidade
*/
Static Function ReportDef()
Local oReport
Local oSection1
Local aOrdem    := {}

oReport := TReport():New( "OGM003", STR0014, cPergunta, {| oReport | PrintReport( oReport ) }, STR0015) //"Cálculo de Quebra Técnica"###"Este relatorio ira realizar o cálculo de quebra técnica."
//oReport:SetLandScape() // define se o relatorio saira deitado
oReport:HideParamPage() // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine( .f. )

Aadd( aOrdem, STR0016 ) // "Sequência" //"Codigo" //'Código'

oSection1 := TRSection():New( oReport, STR0017, {"(cAliMKB)"},aOrdem ) //"Cálculo de Quebra"
oSection1:SetTotalInLine(.F.)
		
TRCell():New(oSection1,"(cAliMKB)->CONTRATO" ,"(cAliMKB)",STR0001,,TamSX3("NJR_CODCTR")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Contrato"
TRCell():New(oSection1,"(cAliMKB)->CODENT" ,"(cAliMKB)",STR0002,,TamSX3("NJR_CODENT")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Cod. Entidade"
TRCell():New(oSection1,"(cAliMKB)->NOMENT" ,"(cAliMKB)",STR0003,,TamSX3("NJR_NOMENT")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Nome Entidade"
TRCell():New(oSection1,"(cAliMKB)->LOJENT" ,"(cAliMKB)",STR0004,,TamSX3("NJR_LOJENT")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Cod. Loja"
TRCell():New(oSection1,"(cAliMKB)->NLJENT" ,"(cAliMKB)",STR0005,,TamSX3("NJR_NLJENT")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Nome Loja"
TRCell():New(oSection1,"(cAliMKB)->SAFRA" ,"(cAliMKB)",STR0006,,TamSX3("NJR_CODSAF")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Safra"
TRCell():New(oSection1,"(cAliMKB)->CODPRO" ,"(cAliMKB)",STR0007,,TamSX3("NJR_CODPRO")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Produto"
TRCell():New(oSection1,"(cAliMKB)->TIPOPER" ,"(cAliMKB)",STR0009,,09,/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Tipo Periodo"
TRCell():New(oSection1,"(cAliMKB)->QTDE" ,"(cAliMKB)",STR0010,"@E 999",03,/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Quantidade"
TRCell():New(oSection1,"(cAliMKB)->SALDO" ,"(cAliMKB)",STR0011,"@E 9999999999999999.99",18,/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Saldo"
TRCell():New(oSection1,"(cAliMKB)->PERQUE" ,"(cAliMKB)",STR0012,"@E 999",03,/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Perc.Quebra"
TRCell():New(oSection1,"(cAliMKB)->QUEBRA" ,"(cAliMKB)",STR0013,"@E 99999999.99",10,/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo" //"Quebra"

//TRCell():New(oSection1,"(cAliMKB)->PERIODO" ,"(cAliMKB)","Período",,10,/*lPixel*/,/*{|| code-block de impressao }*/) //"Campo"
//TRCell():New(oSection1,"(cAliMKB)->SALDO" ,"(cAliMKB)","Saldo","@E 999,999,999.99999",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Informado"
//TRCell():New(oSection1,"nQuebra","",'Quebra',"@E 999,999,999.99999",14,/*lPixel*/, {||nQuebra} /*{|| code-block de impressao }*/)

oSection2 := TRSection():New( oReport, STR0018, {"(cAliMKB)"},aOrdem ) //"Resultado"
		
TRCell():New(oSection2,"cDocFis" ,"",STR0019,,10,/*lPixel*/,{|| cDocFis })  //"Documento"
TRCell():New(oSection2,"cCodEnt" ,"",STR0020,,TamSX3("NJR_CODENT")[1],/*lPixel*/,{|| cCodEnt })  //"Cod. Ent"
TRCell():New(oSection2,"cNomEnt" ,"",STR0021,,TamSX3("NJR_NOMENT")[1],/*lPixel*/,{|| cNomEnt })  //"Nome Ent"
TRCell():New(oSection2,"cSafra" ,"",STR0006,,TamSX3("NJR_CODSAF")[1],/*lPixel*/,{|| cSafra }) //"Campo" //"Safra"
TRCell():New(oSection2,"cCodPro" ,"",STR0007,,TamSX3("NJR_CODPRO")[1],/*lPixel*/,{|| cProduto }) //"Campo" //"Produto"
TRCell():New(oSection2,"cErro" ,"",STR0022,,100,/*lPixel*/,{|| cErro })  //"Desc. Erro"

Return( oReport )


/** {Protheus.doc} PrintReport
Funcao para impressão do relatório

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OGR020 - Impressao de Movimentos da Entidade
*/
Static Function PrintReport( oReport )
	
	Local oS1 := oReport:Section( 1 )
	Local oS2 := oReport:Section( 2 )
	
	Local lRetorno	:= .t.
	Local nQtdFco	:= 0
	Local nQtdFis	:= 0
	Local oMdlNJI	:= Nil
	Local oNJI		:= Nil
	Local oNNN		:= Nil	
	Local nX		:= 1
	Local nCont    := 1	
	Local aErro := {}
	
	Private cErro, cDocFis, cCodEnt, cNomEnt, cSafra, cProduto
    
	dbSelectArea(cAliMKB)
	ZAP
	
	dbSelectArea(cAliMKB2)
	ZAP    
    
    oReport:SetMeter(NJR->(LastRec()))
    oS1:Init()
    oReport:IncMeter()
    
    GeraInfo()		   
	
	dbSelectArea(cAliMKB)
	(cAliMKB)->( dbSetOrder(3) )
	(cAliMKB)->( dbGoTop() )
	While !(cAliMKB)->(Eof())	
		
		cChave := (cAliMKB)->CODENT + (cAliMKB)->SAFRA + (cAliMKB)->CODPRO
	
		While !(cAliMKB)->( Eof() ) .And. (cAliMKB)->CODENT + (cAliMKB)->SAFRA + (cAliMKB)->CODPRO == cChave		
			
			oS1:PrintLine()		
			
			(cAliMKB)->(dbSkip())
		EndDo	
				
		//dbSelectArea(cAliMKB)			
		//(cAliMKB)->(dbSkip())
	EndDo				
	
	dbSelectArea(cAliMKB)
	(cAliMKB)->( dbGoTop() )		
	
	oS1:Finish()
	
	oS2:Init()
	
	dbSelectArea(cAliMKB)
	(cAliMKB)->( dbSetOrder(3) )
	(cAliMKB)->( dbGoTop() )
	While !(cAliMKB)->(Eof())	
	
		BEGIN TRANSACTION
		
    		cChave := (cAliMKB)->CODENT + (cAliMKB)->SAFRA + (cAliMKB)->CODPRO
    		oMdlNJI := FWLoadModel( "OGA240" )	
    		oMdlNJI:SetOperation( 3 )
    		oMdlNJI:Activate()
    		oNJI := oMdlNJI:GetModel( "NJIUNICO" )
    		oNNN := oMdlNJI:GetModel( "NNNUNICO" )	
    		
    		oNJI:SetValue( "NJI_CODENT"	, (cAliMKB)->CODENT  )
    		oNJI:SetValue( "NJI_LOJENT"	, (cAliMKB)->LOJENT  )
    		oNJI:SetValue( "NJI_TABELA"	, (cAliMKB)->TABELA  )
    	//	oNJI:SetValue( "NJI_PLACA"	, NJR->( NJR_PLACA  ) )
    	//	oNJI:SetValue( "NJI_CODTRA"	, NJR->( NJR_CODTRA ) )
    		oNJI:SetValue( "NJI_DEVQUE"	, '1' )
    		oNJI:SetValue( "NJI_TPFORM"	, "1" )
    		oNJI:SetValue( "NJI_MODELO" 	, "S" )
    		oNJI:SetValue( "NJI_TIPO"	, "6" )	 //devolução por deposito
    	
    		While !(cAliMKB)->( Eof() ) .And. (cAliMKB)->CODENT + (cAliMKB)->SAFRA + (cAliMKB)->CODPRO == cChave		
    			
    			dbSelectArea( "NJR" )
    			dbSetOrder( 1 )
    			if dbSeek( xFilial( "NJR" ) + (cAliMKB)->CONTRATO )
    									
    				If RecLock( "NJR", .F. )					
    					NJR->NJR_QTDQUE := NJR->NJR_QTDQUE + (cAliMKB)->QUEBRA
    					NJR->NJR_DTULTC := (cAliMKB)->PERIODO
    					
    					msUnLock()
    				EndIf		
    				
    				///********* TES - INICIO
    				cTesDev := NJR->(NJR_TESEST)
    		
    				If !Empty(NJR->(NJR_TESQTE))
    					cTesDev := NJR->(NJR_TESQTE)	//TES QUEBRA TECNICA
    				Else
    					//TES DEVOLUCAO
    					dbSelectArea("SF4")
    					SF4->( dbSetOrder( 1 ) )
    					If SF4->( dbSeek( FWxFilial( "SF4" ) + NJR->(NJR_TESEST) ) )
    							
    						If !Empty (SF4->(F4_TESDV))
    							cTesDev := SF4->(F4_TESDV)
    			EndIf	
    							
    					EndIf	
    				EndIf	
    				///********* TES - FINAL
    				
    			EndIf	
    		
    			nQtdFis := Round( (cAliMKB)->QUEBRA, TamSX3( "NNN_QTDFIS" )[2] )	
    			nQtdFco := Round( (cAliMKB)->QUEBRA, TamSX3( "NNN_QTDFCO" )[2] )			
    				
    			oNNN:SetValue( "NNN_ITEM"	, cvaltochar(nCont) 	)
    			oNNN:SetValue( "NNN_CODCTR"	, (cAliMKB)->CONTRATO	)
    			oNNN:SetValue( "NNN_QTDFCO"	, nQtdFco             	)
    			oNNN:SetValue( "NNN_QTDFIS"	, nQtdFis             	)
    			oNNN:SetValue( "NNN_VLRUNI"	, Round( (cAliMKB)->VLRBAS , TamSX3( "NNN_VLRUNI" )[2] ) )
    			oNNN:SetValue( "NNN_VLRTOT"	, ( (cAliMKB)->VLRBAS * nQtdFis ) )	
    			oNNN:SetValue( "NNN_DATQUT"	, (cAliMKB)->PERIODO 	)
    			oNNN:SetValue( "NNN_QTDQUT"	, (cAliMKB)->QTDE		)	
    			
    			///********* TES - INICIO
    			oNNN:SetValue( "NNN_TES"		, cTesDev				)  
    			///********* TES - FINAL
    			nCont++		
    			
    			cCodEnt		:= (cAliMKB)->CODENT
    			cNomEnt  	:= (cAliMKB)->NOMENT	
    			cSafra   	:= (cAliMKB)->SAFRA	
    			cProduto 	:= (cAliMKB)->CODPRO	
    						
    			(cAliMKB)->(dbSkip())
    		EndDo	
    		
    		cErro := STR0023 //'Documento criado'
    		
    		If oMdlNJI:VldData()
    			cDocFis 	:= oMdlNJI:GetValue( "NJIUNICO", "NJI_CODIGO" )
    		    lRetorno 		:= oMdlNJI:CommitData()
    	
    			If .Not. lRetorno
    				cDocFis := ""
    			EndIf
    		Else
    			aErro 		:= oMdlNJI:GetErrorMessage()
    			cDocFis		:= oMdlNJI:GetValue( "NJIUNICO", "NJI_CODIGO" )
    			
    			cErro := AllToChar( aErro[6] ) 
    			
    			lRetorno := .f.
    		EndIf		
    			
    		oS2:PrintLine()	
    			
    		oMdlNJI:DeActivate()
    			
    		if .Not. lRetorno
    			DisarmTran()		
    		Endif
		
		END TRANSACTION
			
		//dbSelectArea(cAliMKB)			
		//(cAliMKB)->(dbSkip())
	EndDo				
	
	oS2:Finish()
	
	dbSelectArea(cAliMKB)
	(cAliMKB)->( dbGoTop() )		
	

	If oReport:Cancel() 
		Return( Nil )
	EndIf	
	
Return( .t. )


Static Function GeraInfo( )

    Local dDtIni 	:= CTOD("  /  /  ")
    Local dDtCalc 	:= CTOD("  /  /  ")
    Local dDtPer 	:= CTOD("  /  /  ")
    
    Local nx 		:= 0
    Local nSaldo 	:= 0
    Local nSaldoT 	:= 0
    Local nQValor 	:= 0     
    Local nQuebra 	:= 0

   dbSelectArea("NJR")
	NJR->(dbSetOrder(1))
	NJR->(dbGoTop())
	While !NJR->(EOF())    
    
		If NJR->NJR_FILIAL == xFilial('NJR') .AND. NJR->NJR_CODCTR >= MV_PAR01 .And. NJR->NJR_CODCTR <= MV_PAR02 .And. NJR->NJR_TIPO = '3' .And.;
		   NJR->NJR_STATUS = 'I' .And. NJR->NJR_CODENT >= MV_PAR03 .And. NJR->NJR_CODENT <= MV_PAR04 .And.;
		   NJR->NJR_LOJENT >= MV_PAR05 .And. NJR->NJR_LOJENT <= MV_PAR06 .And.;
		   NJR->NJR_CODSAF >= MV_PAR07 .And. NJR->NJR_CODSAF <= MV_PAR08 .And.;
		   NJR->NJR_CODPRO >= mv_par09 .And. NJR->NJR_CODPRO <= mv_par10 .And.;
		   NJR->NJR_PERQUE <> 0	
		   
        	// Calcular os saldos em cada data de quebra, a partir do último cálculo, ou da data início, até a data de corte  
        	IF EMPTY(NJR->NJR_DTULTC)
            	dDtIni := NJR->NJR_DATA + NJR->NJR_CARENC
        	ELSE
            	dDtIni = NJR->NJR_DTULTC
            
            	IF NJR->NJR_PERIOD == '3' .Or. (NJR->NJR_PERIOD == '2';
               		.AND. DAY(dDtIni) >= 15) // dia 01 do mês  seguinte
                 	dDtIni := IIF(MONTH(dDtIni) = 12,  CTOD("01/01/" + str(YEAR(dDtIni) + 1)), CTOD("01/" + STR(MONTH(dDtIni) + 1) + STR(YEAR(dDtIni))) )
            	ELSEIF NJR->NJR_PERIOD == '2'
                   dDtIni := CTOD("15/" + str(MONTH(dDtIni)) + "/" + str(YEAR(dDtIni)))    
            	ELSEIF NJR->NJR_PERIOD == '1' //Diário
            		dDtIni := dDtIni + 1                   
            	ENDIF                                    
            	               
        	endIF 		   
        
        	//IF dDtIni > dDtCorte
        	//	 dbSkip()
       		//ENDIF
        	
        	// Faz o cálculo de quebra somente se a data do período é menor que a data de corte informada no programa
        	IF dDtIni <= mv_par13	        		
        
        		dDtCalc := dDtIni
        		nSaldoT := 0
        		
        		While .t. 
        		
					If RecLock( (cAliMKB2), .T. )
						PERIODO 	:= dDtCalc
						CONTRATO 	:= NJR->NJR_CODCTR
						CODENT 		:= NJR->NJR_CODENT
						NOMENT 		:= Posicione("NJ0",1,xFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0_NOME")					
						SAFRA		:= NJR->NJR_CODSAF		
						CODPRO		:= NJR->NJR_CODPRO		
						PERQUE 		:= NJR->NJR_PERQUE	
						LOJENT 		:= NJR->NJR_LOJENT	
						NLJENT		:= Posicione("NJ0",1,xFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0_NOMLOJ")
						VLRBAS 		:= NJR->NJR_VLRBAS
						TABELA		:= NJR->NJR_TABELA												
						QTDE   		:= 1					
							
		            	IF NJR->NJR_PERIOD == '3'
		            		TIPOPER := STR0024	      		//'Mensal'
		            	ELSEIF NJR->NJR_PERIOD == '2'
		            		TIPOPER := STR0025	            //'Quinzenal'
		            	ELSEIF NJR->NJR_PERIOD == '1' 
		            		TIPOPER := STR0026 				//'Diario'
		            	ENDIF  						
													
						msUnLock(cAliMKB2)
					EndIf   
						
            		IF NJR->NJR_PERIOD == '3' .OR. ; 
              			(NJR->NJR_PERIOD == '2' .AND. day(dDtCalc) >= 15) // dia 01 do mês  seguinte
                 		dDtCalc := IIF(MONTH(dDtCalc) = 12,  CTOD("01/01/" + str(YEAR(dDtCalc) + 1)), CTOD("01/" + str(month(dDtCalc) + 1) + "/" + str(YEAR(dDtCalc))) )
            		ELSEIF NJR->NJR_PERIOD == '2'
                		dDtCalc := CtoD( "15/" + Str( Month( dDtCalc ) ) + "/" + Str( Year( dDtCalc ) ) )
            		ELSEIF NJR->NJR_PERIOD == '1' //Diário
            			dDtCalc := dDtCalc + 1                   
            		ENDIF   
            		
            		IF  dDtCalc > mv_par13
                		Exit
            		Endif
            	Enddo

				dbSelectArea( "NNN" )
				dbSetOrder( 2 )
				dbSeek( xFilial( "NNN" )  + NJR->NJR_CODCTR )
								
				While !Eof() .And. NNN->NNN_FILIAL = xFilial( "NNN" ) .And. NNN->NNN_CODCTR = NJR->NJR_CODCTR		
						
					dbSelectArea( "NJI" )
					dbSetOrder( 1 )
					If dbSeek( xFilial("NJI") + NNN->NNN_CODIGO )	
					
						if ((NJI->NJI_DATA + NJR->NJR_CARENC) <= mv_par13) //.And. NJI->NJI_DEVQUE == '0' 
								 
							If NJI->NJI_MODELO == 'E' // Entrada				
								nSaldo		:= NNN->NNN_QTDFIS
							else // Saída	
								nSaldo 		:= NNN->NNN_QTDFIS * -1				
							EndIf
									
							dbSelectArea(cAliMKB2)
							(cAliMKB2)->( dbSetOrder(1) )
							(cAliMKB2)->( dbGoTop() )
								
							While !(cAliMKB2)->( Eof() )
								if PERIODO >= (NJI->NJI_DATA + NJR->NJR_CARENC)
									if RecLock( (cAliMKB2), .F. )
										SALDO := SALDO + nSaldo

										msUnLock() 
									Endif 
																			
								endif
								
								dbSelectArea(cAliMKB2)
								(cAliMKB2)->( dbSkip() )
							EndDo	
									
							dbSelectArea(cAliMKB2)
							(cAliMKB2)->( dbGoTop() )	
																							
						endif
					endif
						
				NNN->(dbSkip())
				EndDo  
				
				dbSelectArea(cAliMKB2)
				(cAliMKB2)->( dbSetOrder(1) )						
				(cAliMKB2)->( dbSeek(NJR->NJR_CODCTR) )
				While !(cAliMKB2)->( Eof())
				
					if SALDO = 0
				
						RecLock( (cAliMKB2), .F. )
							(cAliMKB2)->(dbDelete())
						(cAliMKB2)->(msUnLock())		
					ENDIF
									
					dbSelectArea(cAliMKB2)
					(cAliMKB2)->( dbSkip() )		
				EndDo	
				
				dbSelectArea(cAliMKB2)
				(cAliMKB2)->( dbGoTop() )	
				
				nQValor := 0
				dbSelectArea(cAliMKB2)
				(cAliMKB2)->( dbSetOrder(1) )
				(cAliMKB2)->( dbSeek(NJR->NJR_CODCTR) )
				While !(cAliMKB2)->( Eof() ) .And. (cAliMKB2)->CONTRATO == NJR->NJR_CODCTR				
	        							        						
					nQuebra := ((cAliMKB2)->SALDO - nQValor) * (NJR->NJR_PERQUE / 100)
					
					if RecLock((cAliMKB2), .F. )					
						(cAliMKB2)->QUEBRA :=  nQuebra								
						msUnLock(cAliMKB2)
					EndIf
					
					nQValor := nQValor + nQuebra								
					(cAliMKB2)->( dbSkip() )					
				Enddo
				
				dbSelectArea(cAliMKB2)
				(cAliMKB2)->( dbGoTop() )					
           	
        	Endif	
	
			dbselectarea(cAliMKB2) 
			(cAliMKB2)->(dbsetOrder(1))
			(cAliMKB2)->( dbSeek(NJR->NJR_CODCTR) )
			While !(cAliMKB2)->(Eof())
				
				dbselectarea(cAliMKB) 
				(cAliMKB)->(dbsetOrder(1))
				if dbSeek(NJR->NJR_CODCTR)		
					
					if RecLock((cAliMKB), .F. )			
						QTDE     := QTDE + (cAliMKB2)->QTDE
						QUEBRA   := QUEBRA + (cAliMKB2)->QUEBRA
						PERIODO  := (cAliMKB2)->PERIODO
						msUnLock(cAliMKB) 
					endIf							
				Else
				
					if RecLock((cAliMKB), .T. )			
					    CONTRATO := (cAliMKB2)->CONTRATO
						CODENT   := (cAliMKB2)->CODENT
						NOMENT   := (cAliMKB2)->NOMENT
						PERIODO  := (cAliMKB2)->PERIODO
						TIPOPER  := (cAliMKB2)->TIPOPER
						QTDE     := (cAliMKB2)->QTDE
						QUEBRA   := (cAliMKB2)->QUEBRA
						SALDO	  := (cAliMKB2)->SALDO
						SAFRA	  := (cAliMKB2)->SAFRA		
						CODPRO	  := (cAliMKB2)->CODPRO		
						PERQUE   := (cAliMKB2)->PERQUE
						LOJENT   := (cAliMKB2)->LOJENT		
						NLJENT   := (cAliMKB2)->NLJENT
						VLRBAS   := (cAliMKB2)->VLRBAS
						TABELA	  := (cAliMKB2)->TABELA	
						msUnLock(cAliMKB) 
					endIf
				Endif
				dbSelectArea(cAliMKB2)			
				(cAliMKB2)->(dbSkip())
			EndDo	
			
			dbSelectArea(cAliMKB2)
			(cAliMKB2)->( dbGoTop() )					
				        	
		endif
	
	NJR->(dbSkip())	
	EndDo	  


Return

/*
+--------+--------------------------------------------------------------+
| Funcao | AjustaSX1()                                                  |
| Autor  | Ricardo Tomasi                                               |
| Data   | 10 de Maio 2004                                              |
| Descri | Ajusta dicionario de perguntas.                              |
+--------+--------------------------------------------------------------+
*/
Static Function AjustaSX1()
Local sAlias	:= Alias()
Local aRegs		:= {}
Local i			:= 0
Local j			:= 0
Local cPergunta := 'OGM0030001'
Local cVariavel := ""
Local lAchou := .F.

dbSelectArea( "SX1" )
dbSetOrder( 1 )

aAdd( aRegs, { cPergunta, "01", OemToAnsi(PadR(STR0027,19)+"?")	, "", "", "mv_cha", "C", 6, 					0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NJR", "" } ) //"Contrato de"
aAdd( aRegs, { cPergunta, "02", OemToAnsi(PadR(STR0028,19)+"?")	, "", "", "mv_chb", "C", 6, 					0, 0, "G", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NJR", "" } ) //"Contrato ate"
aAdd( aRegs, { cPergunta, "03", OemToAnsi(PadR(STR0029,19)+"?")	, "", "", "mv_chc", "C", TamSX3("A1_COD")[1],	0, 0, "G", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NJ0", "" } ) //"Entidade de"
aAdd( aRegs, { cPergunta, "04", OemToAnsi(PadR(STR0030,19)+"?")	, "", "", "mv_chd", "C", TamSX3("A1_COD")[1],	0, 0, "G", "", "mv_par04", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NJ0", "" } ) //"Entidade ate"
aAdd( aRegs, { cPergunta, "05", OemToAnsi(PadR(STR0031,19)+"?")	, "", "", "mv_che", "C", 2, 					0, 0, "G", "", "mv_par05", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", 	"" } ) //"Loja de"
aAdd( aRegs, { cPergunta, "06", OemToAnsi(PadR(STR0032,19)+"?")	, "", "", "mv_chf", "C", 2, 					0, 0, "G", "", "mv_par06", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", 	"" } ) //"Loja ate"
aAdd( aRegs, { cPergunta, "07", OemToAnsi(PadR(STR0033,19)+"?")	, "", "", "mv_chg", "C", 15, 					0, 0, "G", "", "mv_par07", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NJU", "" } ) //"Safra de"
aAdd( aRegs, { cPergunta, "08", OemToAnsi(PadR(STR0034,19)+"?")	, "", "", "mv_chh", "C", 15, 					0, 0, "G", "", "mv_par08", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "NJU", "" } ) //"Safra ate"
aAdd( aRegs, { cPergunta, "10", OemToAnsi(PadR("Produto  de",19)+"?")	, "", "", "mv_chl", "C", 15, 					0, 0, "G", "", "mv_par09", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "" } ) //"Produto  de"
aAdd( aRegs, { cPergunta, "11", OemToAnsi(PadR("Produto ate",19)+"?")	, "", "", "mv_chm", "C", 15, 					0, 0, "G", "", "mv_par10", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SB1", "" } ) //"Produto ate"
aAdd( aRegs, { cPergunta, "14", OemToAnsi(PadR(STR0037,19)+"?")	, "", "", "mv_chk", "D", 8, 					0, 0, "G", "", "mv_par13", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } ) //"Data de Corte"

dbGoTop()

For i :=1 to Len( aRegs )
	//If .Not. dbSeek( cPergunta + aRegs[ i, 2 ] )
	lAchou := (dbSeek( cPergunta + aRegs[ i, 2 ] )) 
	cVariavel := FieldGet( 6 )  //"mv_ch?"
	If (cVariavel != aRegs[ i, 6 ]) .OR. ( .NOT. lAchou )
		RecLock( "SX1", .t. )
		For j := 1 to FCount()
			If j <= Len( aRegs[ i ] )
				FieldPut( j, aRegs[ i, j ] )
			EndIf
		Next
		MsUnlock()
	EndIf
Next i

dbSelectArea( sAlias )
Return( )

