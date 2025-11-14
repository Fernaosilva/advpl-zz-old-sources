#include "protheus.ch" 
#include "fileio.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³A953CONT  ³AUTOR: ³Katia Cilene Cruz      ³DATA: ³ 29/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gerar os lancamentos contabeis, a partir da apuracao de    ³±±
±±³          ³ ICMS.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Allan Bonfim  ³26/03/10³Criar outro lançamento de transferência ICMS  ³±±
±±³               ³        ³incentivado de resultado patrimônio líquido - ³±±
±±³               ³        ³Chamado 192632   							  ³±± 
±±³ Allan Bonfim  ³30/03/10³Alteração do histórico do lançamento de trans-³±±
±±³               ³        ³ferência ICMS incentivado - Chamado 193573    ³±±   
±±³ Allan Bonfim  ³27/07/10³Não gerar lançamento de transferência ICMS 	  ³±±
±±³               ³        ³na CEMA MANAUS - Chamado 200231			      ³±± 
±±³ Allan Bonfim  ³16/12/10³Correção error.log na Apuração ICMS após SPED ³±±
±±³               ³        ³(MV_USASPED = .T.) - Chamado 209414		      ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function A953CONT()

// Acols5 - Variavel private do ponto de entrada        

Local _cArea953 	:= GetArea()
Local _nTarray  	:= len(Acols5) // Variavel padrao  
Local _nTarray2  	:= len(Acols2) // Variavel padrao
Local _x         	:= 1    
Local _nTotDeb   	:= 0
Local _nTotCrd   	:= 0  
Local _nTotCrI   	:= 0
Local _nTotCrE   	:= 0  
Local _nTotCest		:= 0
Local _aCab      	:= {}
Local _aItens    	:= {}  
Local _cCC       	:= ' ' 
Local _cCD       	:= ' ' 
Local _cCCIN     	:= GetMV("CE_CCICI")
Local _cCCUEA    	:= GetMV("CE_CCUEA") //2130333
Local _cCDUEA    	:= GetMV("CE_CDUEA") //9140903
Local _cCCFMP    	:= GetMV("CE_CCFMP") //2130330
Local _cCDFMP    	:= GetMV("CE_CDFMP") //9140901
Local _cCCFTI   	:= GetMV("CE_CCFTI") //2130331
Local _cCDFTI   	:= GetMV("CE_CDFTI") //9140902 
*-------------------------------------------------------------------------------------------*
* Alterado por Allan Bonfim em 26/03/10	   													      	    *
*-------------------------------------------------------------------------------------------*							
Local _cCCIIPL		:= SuperGetMV("CE_CCIIPL",,"2620204")
Local _cCDIIPL		:= SuperGetMV("CE_CDIIPL",,"2630102")
*-------------------------------------------------------------------------------------------*
Local _cHist     	:= " "
Local _nValor    	:= 0
Local _dDataLanc	:= CTOD("")
Local _cSubLote  	:= space(3)
Local _cNumLote
Local _aCab      	:= {}
Local _aItens    	:= {}
Local _cLinha    	:= "000" 
Local _nPosObs   	:= 0
Local _y         	:= 1
Private _nUEA1   	:= 1.5
Private _nUEA2   	:= 1.3
Private _nFMPES  	:= 6
Private _nFTI    	:= 1
Private _cCusto  	:= "9240"+space(5)
Private _cCFOP   	:= "5101"  
Private _cCFOCE  	:= '6101;6151;6149;'+space(50)
Private _nPerCE  	:= 0
Private lMsHelpAuto := .t. // Variavel padrao
Private lMsErroAuto := .f. // Variavel padrao
Private _lCredE  	:= .t.

// No Fonte mata953 '004', '010', '012', '002' estao chumbados, nao existe tabela, parametro, etc... 

// Tela para informar os percentuais UEA, FMPES, UEA, FTI     

If sm0->m0_codigo+sm0->m0_codfil $ '0301/0101'
   
   u_PercImp()                                 
   
   _nTotCri := 0 

   For _y=1 to _nTarray2  

      If Alltrim(Acols2[_y][1]) $ Alltrim(_cCFOCE)
      
         _nTotCri += Acols2[_y][4]
         
      Endif         
      
      _lCredE := .T.
        
      
   Next 
   
Endif   

DbSelectArea("SX5")
MsSeek(xFilial("SX5")+"09"+"FIS")
            
RecLock("SX5")  
_cNUMLote := SOMA1(Alltrim(SX5->X5_DESCRI))
SX5->X5_DESCRI := strzero(val(_cNumLote),6)
MsUnlock()

DbSelectArea("CT2")
_aCab:= {{"dDataLanc" ,ddatabase,NIL},;
{"cLote" ,Padr(_cNumlote,TamSx3("CT2_LOTE")[1]) ,NIL},;
{"cSubLote" ,GetMV("MV_SUBLOTE") ,NIL}}

For _x:= 1 to _nTarray  

    _cHist    := ''
    _aItens   := {}    
    _cNumLote := ''

    If Alltrim(Acols5[_x][1]) = '004'
      
       _nTotDeb := 0   
       _nTotDeb := Acols5[_x][4]
       _cHist   := "TRANSF.ICMS A RECUPERAR P/ICMS A RECOLHER" 
       
    ElseIF Alltrim(Acols5[_x][1]) = '010'  
      
       _nTotCrd := 0
       _nTotCrd := Acols5[_x][4]
       _cHist   := "TRANSF.ICMS A RECUPERAR P/ICMS A RECOLHER"         
       _cCC       := GetMV("CE_CCICM") //1140301
       _cCD       := GetMV("CE_CDICM") //2130306
              
       _cLinha := SOMA1(Alltrim(_cLinha))  
         
       Begin Transaction
         
          Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
          {"CT2_LINHA" ,_clinha , NIL},;
          {"CT2_MOEDLC","01" , NIL},;
          {"CT2_DC" ,"3" , NIL},;
          {"CT2_DEBITO",_cCD , NIL},;
          {"CT2_CREDIT",_cCC , NIL},;
          {"CT2_DCD" ,CtbDigCont(_cCD), NIL},;
          {"CT2_DCC" ,CtbDigCont(_cCC), NIL},;                
          {"CT2_VALOR" ,IIf(_nTotDeb > _nTotCrd,_nTotCrd, _nTotDeb) , NIL},;
          {"CT2_ORIGEM","CTBE102" , NIL},;
          {"CT2_HP" ,"" , NIL},;
          {"CT2_HIST" ,_cHist , NIL}})

          If len(_aCab) > 0 
             MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
          Endif   
         
          If lMsErroAuto
             DisarmTransaction()
             Break
          Endif
         
          If lMsErroAuto
             MostraErro()
             RestArea(_cArea953)
             Return(Acols5)
          Endif
         
       End Transaction      
       
          
    Endif
      
    If sm0->m0_codigo+sm0->m0_codfil $ '0301/0101' .and. _lCredE  .and. _nTotCrd > 0   
                                        
       _nTotCri  := _nTotCri-_nTotCrd 
             
       _nPos012 := aScan(aCols5,{|x| x[2] = "012.01"}) 
                   
          If _nPos012 > 0
          
             aCols5[_nPos012][4] := round((_nTotCri*_nPerce)/100,2)
          
          Else
*-------------------------------------------------------------------------------------------*
* Alterado por Allan Bonfim em 16/12/2010	   													        *
*-------------------------------------------------------------------------------------------*      
             AADD(aCOLS5,{"012","012.01", "Credito de Estimulo", round((_nTotCri*_nPerce)/100,2),"","","",.F.})
*-------------------------------------------------------------------------------------------*          
          Endif

          _cHist    := "TRANSF. ICMS INCENTIVADO Mes " + strzero(month(ddatabase),2) + '/' + strzero(year(ddatabase),4)   
          _aItens   := {}  
          _cCD      := GetMV("CE_CDICM") //2130306
           
          _cLinha := SOMA1(Alltrim(_cLinha))   
           
          Begin Transaction
           
             Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
             {"CT2_LINHA" ,_cLinha , NIL},;
             {"CT2_MOEDLC","01" , NIL},;
             {"CT2_DC" ,"3" , NIL},;
             {"CT2_DEBITO",_cCD , NIL},;
             {"CT2_CREDIT",_cCCIN , NIL},;
             {"CT2_DCD" ,CtbDigCont(_cCD), NIL},;
             {"CT2_DCC" ,CtbDigCont(_cCC), NIL},;
             {"CT2_VALOR" , round((_nTotCri*_nPerce)/100,2), NIL},;
             {"CT2_ORIGEM","CTBE102" , NIL},;
             {"CT2_HP" ,"" , NIL},;
             {"CT2_HIST" ,_cHist , NIL}})
         
             If len(_aCab) > 0 
                MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
             Endif   
         
             If lMsErroAuto
                DisarmTransaction()
                Break
             Endif
         
             If lMsErroAuto
                MostraErro()
                RestArea(_cArea953)
                Return(Acols5)
             Endif
         
          End Transaction  
                           
*-------------------------------------------------------------------------------------------*
* Alterado por Allan Bonfim em 26/03/10	   												   				*
*-------------------------------------------------------------------------------------------*
			*-------------------------------------------------------------------------------------------*
			* Alterado por Allan Bonfim em 27/07/10	   												   				*
			*-------------------------------------------------------------------------------------------*
			If SM0->M0_CODIGO+SM0->M0_CODFIL <> '0101'                                       
			*-------------------------------------------------------------------------------------------*			
				_cHist    := "DESTINACAO SUBV INVEST ICMS MES " + strzero(month(ddatabase),2) + '/' + strzero(year(ddatabase),4)   
				_aItens   := {}  

				_cLinha := SOMA1(Alltrim(_cLinha))   
           
				Begin Transaction
           
    	      		Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
	        	   	{"CT2_LINHA" ,_cLinha , NIL},;
	   		        {"CT2_MOEDLC","01" , NIL},;
             		{"CT2_DC" ,"3" , NIL},;
             		{"CT2_DEBITO",_cCDIIPL , NIL},;
		            {"CT2_CREDIT",_cCCIIPL , NIL},;
		            {"CT2_DCD" ,CtbDigCont(_cCD), NIL},;
		            {"CT2_DCC" ,CtbDigCont(_cCC), NIL},;
		            {"CT2_VALOR" , round((_nTotCri*_nPerce)/100,2), NIL},;
		            {"CT2_ORIGEM","CTBE102" , NIL},;
		            {"CT2_HP" ,"" , NIL},;
		            {"CT2_HIST" ,_cHist , NIL}})
         
             		If len(_aCab) > 0 
                		MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
 		            Endif   
         
         		    If lMsErroAuto
                		DisarmTransaction()
	        	        Break
    		   		Endif
         
             		If lMsErroAuto
                		MostraErro()
                		RestArea(_cArea953)
                		Return(Acols5)
             		Endif
         
          		End Transaction 
         	EndIf
*-------------------------------------------------------------------------------------------*

          _lCredE := .F.
          
          If sm0->m0_codigo+sm0->m0_codfil = '0101'    
      
          If _nUEA1 > 0
*-------------------------------------------------------------------------------------------*
* Alterado por Allan Bonfim em 16/12/2010	   													        *
*-------------------------------------------------------------------------------------------*            
             AADD(aCOLS5,{"OBS","", "UEA Cred. R$ " + alltrim(str(round((_nTotCri*_nUEA1)/100,2))),0,"","","",.F.})  
*-------------------------------------------------------------------------------------------*         
             _cLinha := SOMA1(Alltrim(_cLinha))
             _aItens := {}
             _cHist  := "Contrib. UEA " + strzero(month(ddatabase),2) + '/' + strzero(year(ddatabase),4)   

             Begin Transaction
             
                Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
                {"CT2_LINHA" ,_cLinha , NIL},;
                {"CT2_MOEDLC","01" , NIL},;
                {"CT2_DC" ,"3" , NIL},;
                {"CT2_DEBITO",_cCDUEA , NIL},;
                {"CT2_CREDIT",_cCCUEA , NIL},;
                {"CT2_DCD" ,CtbDigCont(_cCDUEA), NIL},;
                {"CT2_DCC" ,CtbDigCont(_cCCUEA), NIL},;
                {"CT2_CCD" ,_cCusto, NIL},;            
                {"CT2_VALOR" ,round((_nTotCri*_nUEA1)/100,2), NIL},;
                {"CT2_ORIGEM","CTBE102" , NIL},;
                {"CT2_HP" ,"" , NIL},;
                {"CT2_HIST" ,_cHist , NIL}})

                If len(_aCab) > 0
                   RestArea(_cArea953)        
                   MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
                Endif   

                If lMsErroAuto
                   DisarmTransaction()
                   Break
                Endif
         
                If lMsErroAuto
                   MostraErro()
                   RestArea(_cArea953)
                   Return(Acols5)
                Endif
         
             End Transaction  


          Endif   
           
          If  _nFMPES > 0  
         
*-------------------------------------------------------------------------------------------*
* Alterado por Allan Bonfim em 16/12/2010	   													        *
*-------------------------------------------------------------------------------------------*
             AADD(aCOLS5,{"OBS","", "FMPES R$ " + alltrim(str(round((_nTotCri*_nFMPES)/100,2))),0,"","","",.F.})
*-------------------------------------------------------------------------------------------*            
             _cLinha := SOMA1(Alltrim(_cLinha))
             _aItens := {}         
             _cHist  := "Contrib. FMPES " + strzero(month(ddatabase),2) + '/' + strzero(year(ddatabase),4)               
             
             Begin Transaction
         
                Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
                {"CT2_LINHA" ,_cLinha , NIL},;
                {"CT2_MOEDLC","01" , NIL},;
                {"CT2_DC" ,"3" , NIL},;
                {"CT2_DEBITO",_cCDFMP , NIL},;
                {"CT2_CREDIT",_cCCFMP , NIL},;
                {"CT2_DCD" ,CtbDigCont(_cCDFMP), NIL},;
                {"CT2_DCC" ,CtbDigCont(_cCCFMP), NIL},;            
                {"CT2_CCD" ,_cCusto, NIL},;            
                {"CT2_VALOR" ,round((_nTotCri*_nFMPES)/100,2), NIL},;
                {"CT2_ORIGEM","CTBE102" , NIL},;
                {"CT2_HP" ,"" , NIL},;
                {"CT2_HIST" ,_cHist , NIL}}) 
            
                If len(_aCab) > 0
                   RestArea(_cArea953)
                   MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
                Endif       

                If lMsErroAuto
                   DisarmTransaction()
                   Break
                Endif
         
                If lMsErroAuto
                   MostraErro()
                   RestArea(_cArea953)                   
                   Return(Acols5)
                Endif
         
             End Transaction  
                       
          Endif
      
       Endif  
       
    Endif   
      
Next

_nTotCre := 0 

For _y=1 to _nTarray2  

   If sm0->m0_codigo+sm0->m0_codfil = '0101' .and. Alltrim(Acols2[_y][1]) = Alltrim(_cCFOP)
      
      _nTotCre += Acols2[_y][3]
        
   Endif   
      
Next 

If sm0->m0_codigo+sm0->m0_codfil = '0101' .and. _nTotCre > 0
              
   If _nUEA2 > 0   
           
*-------------------------------------------------------------------------------------------*
* Alterado por Allan Bonfim em 16/12/2010	   													        *
*-------------------------------------------------------------------------------------------*
   	  AADD(aCOLS5,{"OBS","", "UEA Fat. R$ " + alltrim(str(round((_nTotCre*_nUEA2)/100,2))),0,"","","",.F.})
*-------------------------------------------------------------------------------------------*         	  
      _cLinha := SOMA1(Alltrim(_cLinha))
      _aItens := {} 
      _cHist  := "Contrib. UEA " + strzero(month(ddatabase),2) + '/' + strzero(year(ddatabase),4)         
      
      Begin Transaction 
         Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
         {"CT2_LINHA" ,_cLinha , NIL},;
         {"CT2_MOEDLC","01" , NIL},;
         {"CT2_DC" ,"3" , NIL},;
         {"CT2_DEBITO",_cCDUEA , NIL},;
         {"CT2_CREDIT",_cCCUEA , NIL},;
         {"CT2_DCD" ,CtbDigCont(_cCDUEA), NIL},;
         {"CT2_DCC" ,CtbDigCont(_cCCUEA), NIL},;
         {"CT2_CCD" ,_cCusto, NIL},;            
         {"CT2_VALOR" ,(_nTotCre*_nUEA2)/100, NIL},;
         {"CT2_ORIGEM","CTBE102" , NIL},;
         {"CT2_HP" ,"" , NIL},;
         {"CT2_HIST" ,_cHist , NIL}})

         If len(_aCab) > 0
            RestArea(_cArea953)
            MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
         Endif                
         
         If lMsErroAuto
            DisarmTransaction()
            Break
         Endif
        
         If lMsErroAuto
            MostraErro()
            RestArea(_cArea953)
            Return(Acols5)
         Endif
         
      End Transaction           

   Endif
            
         
   If _nFTI > 0  
         
*-------------------------------------------------------------------------------------------*
* Alterado por Allan Bonfim em 16/12/2010	   													        *
*-------------------------------------------------------------------------------------------*
      AADD(aCOLS5,{"OBS","", "FTI R$ " + alltrim(str(round((_nTotCre*_nFTI)/100,2))),0,"","","",.F.})
*-------------------------------------------------------------------------------------------*             
      _cLinha := SOMA1(Alltrim(_cLinha))
      _aItens := {}
      _cHist  := "Contrib. FTI " + strzero(month(ddatabase),2) + '/' + strzero(year(ddatabase),4)   

      Begin Transaction
      
         Aadd(_aItens, {{"CT2_FILIAL",xFilial("CT2") , NIL},;
         {"CT2_LINHA" ,_cLinha , NIL},;
         {"CT2_MOEDLC","01" , NIL},;
         {"CT2_DC" ,"3" , NIL},;
         {"CT2_DEBITO",_cCDFTI , NIL},;
         {"CT2_CREDIT",_cCCFTI , NIL},;
         {"CT2_DCD" ,CtbDigCont(_cCDFTI), NIL},;
         {"CT2_DCC" ,CtbDigCont(_cCCFTI), NIL},;          
         {"CT2_CCD" ,_cCusto, NIL},;            
         {"CT2_VALOR" ,(_nTotCre*_nFTI)/100, NIL},;
         {"CT2_ORIGEM","CTBE102" , NIL},;
         {"CT2_HP" ,"" , NIL},;
         {"CT2_HIST" ,"FTI" , NIL}}) 
       
         If len(_aCab) > 0
            RestArea(_cArea953)
            MSExecAuto( {|X,Y,Z| CTBA102(X,Y,Z)},_aCab,_aItens,3)       
         Endif 
         
         If lMsErroAuto
            DisarmTransaction()
            Break
         Endif
         
         If lMsErroAuto
            MostraErro()
            RestArea(_cArea953)
            Return(Acols5)
         Endif
         
      End Transaction           
            
   Endif   

Endif  
          
RestArea(_cArea953)

Return(Acols5)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³PERCIMP   ³AUTOR: ³Katia Cilene Cruz      ³DATA: ³ 07/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Percentuais Lancados em Cema Manaus para calcular impostos ³±±
±±³          ³ Credito Estimulo                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia (JMJ)   ³120210  ³ Validacao centro de custo                    ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function PercImp()

Local _oBtn1,_oBtn2,_oBtn3,_oDlg
Local _cAprov
Local _oBut1,_oBut2,_oBitMap
Local _lOk := .F.                       
Local _cParCcd := GetMv("MV_CRWCC91")

If sm0->m0_codigo+sm0->m0_codfil $ '0301'  

 _nUEA1   := 0
 _nUEA2   := 0
 _nFMPES  := 0
 _nFTI    := 0
 _cCusto  := space(9)
 _cCFOP   := space(4)  
_cCFOCE  := '6101;6151;6149;'+space(50)

Endif

DEFINE MSDIALOG _oDlg FROM 50,100 TO 480,430 TITLE ' Percentuais dos Impostos - Credito Estimulo ' PIXEL

   @  15,02 TO 190,163 LABEL "" OF _oDlg PIXEL                               
   @  35,08 SAY 'UEA Cred Est : ' SIZE 50,9 Of _oDlg PIXEL // UEA Cred Estimulo
   @  55,08 SAY 'UEA Fat Brut : ' SIZE 50,9 Of _oDlg PIXEL // UEA Faturamento Bruto
   @  75,08 SAY 'FMPES        : ' SIZE 50,9 Of _oDlg PIXEL // FMPES
   @  95,08 SAY 'FTI          : ' SIZE 50,9 Of _oDlg PIXEL // FTI     
   @ 115,08 SAY 'Centro Custo : ' SIZE 50,9 Of _oDlg PIXEL // Centro de Custo
   @ 135,08 SAY 'CFOP Fat Liq : ' SIZE 50,9 Of _oDlg PIXEL // CFOP
   @ 155,08 SAY 'CFOP Cred Est: ' SIZE 50,9 Of _oDlg PIXEL // CFOP
   @ 175,08 SAY 'Perc Cred Est: ' SIZE 50,9 Of _oDlg PIXEL // CFOP   
   @  35,73 MSGET _nUEA1  WHEN .T. SIZE 70,10 Picture '@E 99.99' Of _oDlg PIXEL
   @  55,73 MSGET _nUEA2  WHEN .T. SIZE 70,10 Picture '@E 99.99' Of _oDlg PIXEL 
   @  75,73 MSGET _nFMPES WHEN .T. SIZE 70,10 Picture '@E 99.99' Of _oDlg PIXEL
   @  95,73 MSGET _nFTI   WHEN .T. SIZE 70,10 Picture '@E 99.99' Of _oDlg PIXEL  
   @ 115,73 MSGET _cCusto Of _oDlg PIXEL SIZE 70,10 F3 "CTT" VALID substr(_cCusto,1,1) $ _cParccd
   @ 135,73 MSGET _cCFOP  WHEN .T. SIZE 70,10 Picture '9999!' Of _oDlg PIXEL             
   @ 155,73 MSGET _cCFOCE  WHEN .T. SIZE 70,10 Picture '@S20' Of _oDlg PIXEL
   @ 175,73 MSGET _nPerce  WHEN .T. SIZE 70,10 Picture '@E 99.99' Of _oDlg PIXEL      
                                                             
   @ 195,130 BUTTON _oBut2 PROMPT 'OK' SIZE 30,12 Of _oDlg PIXEL Action (_lOk:=.F.,_oDlg:End()) 

ACTIVATE MSDIALOG _oDlg CENTERED

Return _lOk           