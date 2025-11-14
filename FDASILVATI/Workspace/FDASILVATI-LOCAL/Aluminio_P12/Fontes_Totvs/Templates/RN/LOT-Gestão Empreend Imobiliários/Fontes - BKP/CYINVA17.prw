#include "rwmake.ch"
#include "COLORS.CH"
#include "FONT.CH"
#include "FOLDER.CH"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA17  ºAutor  ³Ricardo Beraldo     º Data ³  09/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Simulador de Negociacao de Quitacao de Parcelas            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYINVA17(_nOpcao,_cProposta,_cContrato)

Private aSalvAmb:=GetArea()

Private	oDlg17
Private	oLbx
Private cTitulo := "Simulador de Quitacao Parcial ou Total - Contrato: " + _cContrato
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private lMark := .F.
Private aVetor:={}
Private aMarca:={}
Private aRetorno:={}
Private _nPerDes := 0    
Private _cPrefixo := space(3)
Private _bFlagNegociar := .T.
Private _lImpressao := .F.
                       
Private lPrice 		:= .F. 
Private lDescto 	:= .F. 
Private	lVDescto	:= .F.
Private	lResiduo	:= .F.
Private	lMora    	:= .T.
Private	lMulta   	:= .T.
Private	lCmAtraso	:= .T.

Private	_ntPrincipal	:= 0
Private	_ntCM			:= 0
Private _ntPrice		:= 0
Private	_ntParcela		:= 0
Private	_nTotParc 		:= 0
Private _ntPenalidade	:= 0
Private _ntDesconto		:= 0
Private _ntNegociado	:= 0
Private	_ntSaldo  		:= 0
Private _ntResiduo		:= 0
Private _nResiduo		:= 0

Private nJuros  := 0
Private nMulta  := 0

Private	_nSCParcela		:= 0
Private	_nSCResiduo   	:= 0
Private	_nSCPenalidade	:= 0
Private _nSCTotal		:= 0

MontaListBox(.F.,_cProposta,_cContrato)
If !_bFlagNegociar
   	MsgInfo("Ja existe uma negociacao de quitacao em aberto para este contrato. Favor Verificar!")
  	RestArea( aSalvAmb )
	Return
EndIf

//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+
If Len( aVetor ) > 0

   	DEFINE MSDIALOG oDlg17 TITLE cTitulo FROM 000,000 TO 450,760 PIXEL

	@005,005 LISTBOX oLbx FIELDS HEADER  " ",;
	                                      "Parcela",;
	                                      "Tipo",;
	                                      "Vencto",;
	                                      "Principal",;
	                                      "CM Principal",;
	                                      "Price",;
	                                      "CM Price",;	                                      
	                                      "Juros Mora",;
	                                      "Multa",;
	                                      "CM Atraso",;	                                      	                                      	                                      
	                                      "Parcela",;
	                                      "Desconto",;
	                                      "Parc.Neg.";	                                      
	                                      SIZE 370,140 OF oDlg17 PIXEL ;
	                                      ON DBLCLICK( aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1] )

	oLbx:SetArray( aVetor )
	oLbx:bLine := {|| {Iif(aVetor[oLbx:nAt,1],oOk,oNo),;
	                    aVetor[oLbx:nAt, 2],;
	                    aVetor[oLbx:nAt, 3],;
	                    aVetor[oLbx:nAt, 4],;
 			Transform(	aVetor[oLbx:nAt, 5],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt, 6],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt, 7],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt,14],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt, 8],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt, 9],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt,10],"@e 9,999,999.99"),;
  			Transform(	aVetor[oLbx:nAt,11],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt,12],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt,13],"@e 9,999,999.99")}}	                    																                                      

	MostraTotais()

	@150,317 BUTTON "&Recalcular" 			SIZE 60,12 ACTION MontaListBox(.T.,_cProposta,_cContrato)
	@162,317 BUTTON "&Marcar Todos" 		SIZE 60,12 ACTION Marca(.T.,_cProposta,_cContrato)
	@174,317 BUTTON "&Desmarcar Todos" 		SIZE 60,12 ACTION Desmarca(.T.,_cProposta,_cContrato)
	@186,317 BUTTON "&Imprimir"     		SIZE 60,12 ACTION T_ImpNegPag(_cProposta,_cContrato)
	@198,317 BUTTON "&Fechar Negociacao" 	SIZE 60,12 ACTION FechaNegoc(_cProposta,_cContrato)
	@210,317 BUTTON "&Sair" 				SIZE 60,12 ACTION oDlg17:End()

   	@153,05 CHECKBOX "Aplicar Residuo"             	VAR lResiduo
	@151,55 GET _nResiduo  PICTURE "@e 9,999,999.99"	SIZE 040,010 WHEN .F.
	
   	@163,05 CHECKBOX "Aplicar Juros de Mora."    	VAR lMora	  
   	@173,05 CHECKBOX "Aplicar Multa."    			VAR lMulta    
   	@183,05 CHECKBOX "Aplicar C.M. de Atraso."   	VAR lCMAtraso 
   	@193,05 CHECKBOX "Retirar Price."    			VAR lPrice    

   	@203,05 CHECKBOX "Conceder % Desconto" 			VAR lDescto   
	@201,72 GET _nPerDesc    VALID _nPerDesc >= 0 .AND. _nPerDesc <= 100  PICTURE "@e 999.99"	SIZE 020,010			

   	@213,05 CHECKBOX "Desconto em Parcela Vencida." VAR lVDescto 
	
    ACTIVATE MSDIALOG oDlg17 CENTER
Else
   	Aviso( cTitulo, "Nao foi encontrado titulos em aberto para este contrato", {"Ok"} )
Endif

//RestArea( aSalvAmb )

Return .T.

//+-------------------------------------+
//| Carrega o vetor conforme a condicao |
//+-------------------------------------+
Static Function MontaListBox(_bRefresh,_cProposta,_cContrato)

Local _nDesconto := 0, _nNegociado := 0, _nPenalidade := 0
Local _i := 0, _x := 0, _nLF7_PRICE := 0
Private nMulta, nJuros

	_nPrincipal 	:= 0
	_nCMPrincipal   := 0
	_nCMPrice       := 0
    _nPrice			:= 0
	_nParcela		:= 0
	_nMora			:= 0
	_nMulta  		:= 0
	_nPenalidade	:= 0	
	_nCMAtraso		:= 0

	_ntPrincipal	:= 0
	_ntCM			:= 0
	_ntPrice		:= 0
	_ntParcela		:= 0
	_nTotParc 		:= 0
	_ntDesconto		:= 0
	_ntPenalidade	:= 0
	_ntNegociado	:= 0
	_ntResiduo  	:= 0
	
	_nSCParcela   	:= 0
//	_nSCResiduo   	:= 0
	_nSCPenalidade	:= 0
	_nSCTotal     	:= 0
				 
	if _bRefresh        
		For _i := 1 to Len(aVetor)
			aMarca[_i] := aVetor[_i,1]
		Next		
	EndIf
				    
	aVetor:={}
	
	dbSelectArea("LF7")
	LF7->(DbSetOrder(1))
	LF7->(DbSeek(xFilial("LF7")+_cProposta))

	_cPrefixo := LF7->LF7_PREFIX
	
//	SE1->(DbSetOrder(18))
	SE1->(DbOrderNickName("TPL4"))
	If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato))
		While !SE1->(Eof()) .and.	xFilial("SE1")		== 	SE1->E1_FILIAL		.and.;
									SE1->E1_NUM 		==	_cContrato      	.and.;
									SE1->E1_PREFIXO 	==	LF7->LF7_PREFIX

									
			LFD->(DbSetOrder(1))
			LFD->(DbSeek(xFilial("LFD")+SE1->E1_CYTIPO))
	        
		    LF7->(DbSetOrder(2))
		    if LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cProposta+SE1->E1_PARCELA))
				_nLF7_PRICE := 0
				_nLF7_PRICE := LF7->LF7_PRICE
       			
        		// Verificar se ja existe uma negociacao no Z7
				if	LF7->LF7_QUITAR = "S"
					_bFlagNegociar := .F.
				EndIf
      		Else
        	  	SE1->(DbSkip())
          	  	Loop	
    		EndIf

			if SE1->E1_SALDO > 0
			        
	 			_nPrincipal := 	(SE1->E1_SALDO - _nLF7_PRICE)
			    _nPrice		:=	_nLF7_PRICE
      			
//     			_nCMPrincipal   := SE1->E1_CYCMP + ((SE1->E1_CYCMFP+SE1->E1_CYCMFJ) * (_nPercPrincipal / 100))
//     			_nCMPrice       := SE1->E1_CYCMJ + ((SE1->E1_CYCMFP+SE1->E1_CYCMFJ) * (_nPercPrice / 100))
     			_nCMPrincipal   := SE1->E1_CYCMP + SE1->E1_CYCMFP
     			_nCMPrice       := SE1->E1_CYCMJ + SE1->E1_CYCMFJ
       			
				// Calculo de Penalidades                                   
				aRetorno	:= {}       
				nMulta 		:= 0
				nJuros 		:= 0

				aRetorno 	:= T_FA070POS()
				_nMulta		:= aRetorno[1,1]
				_nMora		:= aRetorno[1,2]
				_nCMAtraso	:= aRetorno[1,3]				
    	
				_nDesconto := 0
							
				if !lMora
					_nDesconto := _nDesconto + _nMora
				EndIf
					
				if !lMulta
					_nDesconto := _nDesconto + _nMulta
				EndIf
					
				if !lCMAtraso
					_nDesconto := _nDesconto + _nCMAtraso
				EndIf
       	
				_nPenalidade	:= 	_nMora + _nMulta + _nCMAtraso 
				_nParcela		:=	_nPrincipal + (_nCMPrincipal + _nCMPrice) + _nPrice + _nPenalidade
	   			_nSCParcela   	:= 	_nSCParcela + (_nPrincipal + (_nCMPrincipal + _nCMPrice) + _nPrice)
    			_nSCPenalidade	:= 	_nSCPenalidade + _nPenalidade
    			    						
				if !_bRefresh        
    		    	_nNegociado 	:= 0
	   	 	    else
       	
					if lPrice	// Sem Price                           
						if SUBSTR(DTOS(SE1->E1_VENCTO),1,6) > SUBSTR(DTOS(dDataBase),1,6)
	   		 		    	_nDesconto  := _nDesconto + (_nPrice + _nCMPrice)
	   		 			EndIf
            	 	EndIf                                        
                
			  		If SE1->E1_VENCTO < dDataBase 	// Parcela Vencidas
						If lVDescto 
							If lDescto .and. _nPerDesc > 0
								_nDesconto  := _nDesconto + ((_nParcela * _nPerDesc) / 100)
							EndIf             	
            			EndIf 
           	 		Else							// Parcela Nao Vencidas
						If lDescto .and. _nPerDesc > 0
							if lPrice
								_nDesconto  := _nDesconto + (((_nParcela - (_nPrice+_nCMPrice)) * _nPerDesc) / 100)
							Else 
								_nDesconto  := _nDesconto + ((_nParcela * _nPerDesc) / 100)
							EndIf
						EndIf             	
            		EndIf

			  		_nNegociado := _nParcela - _nDesconto                
    	    	EndIf
	
			
         	   	// Caso a parcela nao esteja marcada, desconsidera os calculos de Price e Desconto
				if _bRefresh
					_x += 1
					if  !aMarca[_x]
						_nDesconto     	:= 0
    	    			_nNegociado 	:= 0
					Else
						_ntPenalidade	:= _ntPenalidade + _nPenalidade
					EndIf
				
				EndIf
	
		
				aAdd(aVetor,{	lMark,;
								SE1->E1_PARCELA,;
								Alltrim(LFD->LFD_DESC),;
								SE1->E1_VENCTO,;
								_nPrincipal,;
								_nCMPrincipal,;
		    	   	            _nPrice,;
					 		    _nMora,;
							    _nMulta,;
							    _nCMAtraso,;
								_nParcela,;
        	       				_nDesconto,;
            	            	_nNegociado,;
            	            	_nCMPrice})


				// Totais
				_ntPrincipal	:= _ntPrincipal 	+ _nPrincipal
				_ntCM			:= _ntCM 			+ (_nCMPrincipal + _nCMPrice)
		   	 	_ntPrice		:= _ntPrice			+ _nPrice
        		_ntDesconto		:= _ntDesconto 		+ _nDesconto
           	 	_ntNegociado	:= _ntNegociado		+ _nNegociado
                                    
				if _bRefresh
					aVetor[Len(aVetor),1] := aMarca[Len(aVetor)]
					if  aVetor[Len(aVetor),1]
						_ntParcela	:= _ntParcela	+ _nParcela
						_nTotParc	:= _nTotParc	+ (_nParcela - (_nPenalidade + _nDesconto))
					EndIf
				Else
					aAdd(aMarca,{lMark})		
		   		EndIf
	    
			EndIf

	   		SE1->(DbSkip())
		End
	
        


		if !_bRefresh        
			//	Busca Residuo
  			LF8->(DbSetOrder(1))
  			If LF8->(DbSeek(xFilial("LF8")+_cProposta))
  				While !LF8->(Eof()) .and.	LF8->LF8_FILIAL 	== xFilial("LF8") .and.; 
  											LF8->LF8_PROPOS	== _cProposta  
  					_nResiduo += LF8->LF8_RESTOT
  					LF8->(DbSkip())
 				End
  				_nSCResiduo := _nResiduo
  			Else
  				_nSCResiduo := 0	
  			Endif
     	EndIf
	    
		// Considera Residuo na Negociacao
		if _bRefresh        
			if lResiduo
				_ntNegociado	:= _ntNegociado + _nResiduo
				_ntResiduo  	:= _nResiduo
			Else
				_ntResiduo  	:= 0
			EndIf
		EndIf	
		
	EndIf
    


	if _bRefresh        
		oLbx:Refresh()
		MostraTotais()

 	// Verifica Marcacao
		VerifMarca() 
	EndIf
	
Return                               

// -----------------------------------------------------------------------------                                                                       
Static Function MostraTotais()
Local x:=0,y:=0

    x:=-05
    y:=032                                                                         
    

	@x+155,y+90 to @x+210,y+175 TITLE " SALDO DO CONTRATO "

	_nSCTotal := _nSCParcela + _nSCResiduo + _nSCPenalidade

	@x+165,y+105 SAY "Parcelas:"
	@x+175,y+106 SAY "Residuo:"
	@x+185,y+097 SAY "Penalidades:"
	@x+195,y+115 SAY "Total:"
		
	@x+163,y+131 GET _nSCParcela	 PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+173,y+131 GET _nSCResiduo    PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+183,y+131 GET _nSCPenalidade PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+193,y+131 GET _nSCTotal      PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	
  	@x+155,y+184 to @x+218,y+270 TITLE " NEGOCIADO "
	
	@x+165,y+198 SAY "Parcelas:"
	@x+175,y+194 SAY "Residuo:"
	@x+185,y+190 SAY "Penalidades:"
	@x+195,y+193 SAY "Descontos:"
	@x+205,y+194 SAY "Negociado:"
	@x+230,y+203 SAY "Saldo:"      
	
	_ntSaldo := _nSCTotal - (_nTotParc + _ntPenalidade + _ntDesconto  + iif(!lResiduo,0,_nResiduo))
//	_ntSaldo := _nSCTotal - (_ntParcela + _ntPenalidade + _ntDesconto  + iif(!lResiduo,0,_nResiduo))

	@x+163,y+225 GET _ntParcela	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+173,y+225 GET _ntResiduo	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+183,y+225 GET _ntPenalidade	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+193,y+225 GET _ntDesconto   PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+203,y+225 GET _ntNegociado 	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+218,y+225 GET _ntSaldo		PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.

Return

// -----------------------------------------------------------------------------
// Fecha a Negociacao
Static Function FechaNegoc(_cProposta,_cContrato) 
Local _FlagResiduo := .T., _i := 0
                          
    MontaListBox(.T.,_cProposta,_cContrato)
    
	// Verifica se o residuo foi aplicado
	if _nResiduo > 0 
		For _i := 1 to Len(aVetor)
			if !aVetor[_i,1] 
				_FlagResiduo := .F.
			EndIf
		Next
		if _FlagResiduo .AND. !lResiduo
		   	Aviso(cTitulo, "Quando todas as parcelas sao escolhidas, o Residuo necessariamente deve ser aplicado.", {"Ok"} )
		   	Return
		EndIf
    EndIf
    
	// Verifica Marcacao
	if !VerifMarca() 
	   	Return
	EndIf
	
	If MsgYesNo("Confirma o Fechamento da Negociacao de Quitacao?","Confirmação")	    

		if !_lImpressao
			If MsgYesNo("Ainda nao consta a Impressao da Negociacao. Imprimir Agora ?","Confirmação")	    
				T_ImpNegPag(_cProposta,_cContrato)  
		    EndIf
	    EndIf
	    
	    // Atualiza Z7
		For _i := 1 to Len(aVetor)
			if aVetor[_i,1]  
				dbSelectArea("LF7")
	   	  	   	LF7->(DbSetOrder(2))
		  		if LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cProposta+aVetor[_i,2]))
				    RecLock("LF7",.F.)
				    LF7->LF7_QUITAR  := "S"        
				    LF7->LF7_QSALDO  := aVetor[_i,5] + aVetor[_i,7] // Saldo do E1
				    LF7->LF7_QJUROS  := aVetor[_i,8]
				    LF7->LF7_QMULTA  := aVetor[_i,9]
				    LF7->LF7_QCMATS  := aVetor[_i,10]
				    LF7->LF7_QDESCT := aVetor[_i,12]
				    LF7->LF7_QCM     := aVetor[_i,6]				    
				    LF7->LF7_QDATA   := dDataBase     
       				LF7->(MsunLock())
    			Else
    			
    				_i := Len(aVetor)
    			    
    				//+-------------+
					//| DESMARCA Z7 |
					//+-------------+
					dbSelectArea("LF7")
  	   				LF7->(DbSetOrder(2))
  					if LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cProposta))
						While !LF7->(Eof()) .and. LF7->LF7_FILIAL == xFilial("LF7") .and. LF7->LF7_PREFIX == _cPrefixo .and. LF7->LF7_PROPOS == _cProposta  
							if	LF7->LF7_QUITAR	== "S"
				    			RecLock("LF7",.F.)
						  	  	LF7->LF7_QUITAR  := ""        
						  	  	LF7->LF7_QSALDO  := 0
		   					 	LF7->LF7_QJUROS  := 0
					  		  	LF7->LF7_QMULTA  := 0
		   					 	LF7->LF7_QCMATS  := 0
		   				 		LF7->LF7_QDESCT := 0
				  				LF7->LF7_QCM     := 0				    		   	 		
					    		LF7->LF7_QDATA   := CTOD("")
								LF7->(MsunLock())
							EndIf
			
							LF7->(DbSkip())
						End
					EndIf

    				Alert("ATENCAO - Nao foi possivel encontrar a parcela " + aVetor[_i,2] + " no contrato, nao sera possivel fechar a negociacao. Chame o CPD!")
					oDlg17:End()
					
    			EndIf
			EndIf
		Next
	   	

   	 	// Atualiza Z8 - Residuo
		if lResiduo
			LF8->(DbSetOrder(1))
  			If LF8->(DbSeek(xFilial("LF8")+_cProposta))
  				While !LF8->(Eof()) .and. LF8->LF8_FILIAL == xFilial("LF8") .and. LF8->LF8_PROPOS == _cProposta
  					if LF8->LF8_RESTOT > 0
				   	 	RecLock("LF8",.F.)
				    	LF8->LF8_QUITAR  := "S"        
	   	    			LF8->(MsunLock())
  					EndIf
					LF8->(DbSkip())
 				End
  			Endif
   		EndIf
   	
   		Alert("Fechamento OK!")	
		oDlg17:End()
    EndIf
    
Return                      

// -----------------------------------------------------------------------------
// Marca todas a parcelas do contrato
Static Function Marca(_bRefresh,_cProposta,_cContrato)
Local _i := 0

    lResiduo := .T.
	lMark 	 := .T.
	For _i := 1 to Len(aVetor)
		aVetor[_i,1] := lMark
    Next
    
	MontaListBox(_bRefresh,_cProposta,_cContrato)
return
      
// -----------------------------------------------------------------------------
// Desmarca todas a parcelas do contrato
Static Function Desmarca(_bRefresh,_cProposta,_cContrato)
Local _i := 0

	lMark := .F.
	For _i := 1 to Len(aVetor)
		aVetor[_i,1] := lMark
    Next

	MontaListBox(_bRefresh,_cProposta,_cContrato)
return

Static Function VerifMarca()
Local	_i := 0, _bNenhuma := .T., _nPriMarca := 0, _bPriMarca := .F., _nUltDesmarca := 0, _bFlagMarca := .F.
Local _nQtdMarca := 0, _nUltMarca := 0
	For _i := 1 to Len(aVetor)
      	if aVetor[_i,1] = .T.
   	    	_bNenhuma := .F.
   	   	EndIf
	Next

	if _bNenhuma
		return .T.
	endif
		
	// VENCIDAS E DO MES
	For _i := 1 to Len(aVetor)
		if SUBSTR(DTOS(aVetor[_i,4]),1,6) <= SUBSTR(DTOS(dDataBase),1,6)

			if 	aVetor[_i,1] = .T. .AND. !_bPriMarca 
				_nPriMarca := _i
				_bPriMarca := .T.					
			EndIf
		
			if aVetor[_i,1] = .T.	
				_nUltMarca := _i
				_nQtdMarca += 1 
			EndIf
		EndIf	
   	Next	

	if _nQtdMarca > 0
		if ((_nUltMarca - 1) + 1) > _nQtdMarca
			Aviso( cTitulo, "Para a Quitacao de PARCELAS VENCIDAS ou DO MES, devem ser selecionadas as primeiras parcelas. Verifique as parcelas marcadas.", {"Ok"} )
			_bFlagMarca := .F.
		Else
			_bFlagMarca := .T.
 		EndIf
 	Else                                                    
 	
 	
		_bFlagMarca := .T.                           
    EndIf

	// A VENCER
	if _bFlagMarca
		_nPriMarca 		:= 0
		_bPriMarca 		:= .F.
		_nUltDesmarca 	:= 0
		For _i := 1 to Len(aVetor)
			if SUBSTR(DTOS(aVetor[_i,4]),1,6) > SUBSTR(DTOS(dDataBase),1,6)   	
				if 	aVetor[_i,1] = .T. .AND. !_bPriMarca
					_nPriMarca := _i
					_bPriMarca := .T.					
				EndIf
			
				if aVetor[_i,1] = .F.	
					_nUltDesMarca := _i
				EndIf
			EndIf		
   	 	Next	

		if !_bPriMarca
			_nPriMarca := _nUltDesMarca
		endif

		if _nUltDesmarca > _nPriMarca
			Aviso( cTitulo, "Para a Quitacao de PARCELAS NAO VENCIDAS, devem ser selecionadas as ultimas parcelas. Verifique as parcelas marcadas.", {"Ok"} )
			_bFlagMarca := .F.
		Else
			_bFlagMarca := .T.
 		EndIf

		if _bFlagMarca
			_nQtdMarca := 0
			For _i := 1 to Len(aVetor)
				if SUBSTR(DTOS(aVetor[_i,4]),1,6) <= SUBSTR(DTOS(dDataBase),1,6)
					if aVetor[_i,1] = .F.	
						_nQtdMarca += 1 
					EndIf
				EndIf	
   			Next

			if _bPriMarca .AND. _nQtdMarca > 0 
				Aviso( cTitulo, "Primeiro efetue a Quitacao das PARCELAS VENCIDAS e DO MES. Verifique as parcelas marcadas.", {"Ok"} )
				_bFlagMarca := .F.
			EndIf					
      	EndIf

	EndIf
	    
Return _bFlagMarca



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR03  º Autor ³ Ricardo Beraldo    º Data ³  05/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Negociacao de Pagamento.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function ImpNegPag(_cProposta,_cContrato)

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Negociacao de Pagamento"
Local cPict         := ""
Local titulo       	:= "NEGOCIACAO DE PAGAMENTO"
Local nLin         	:= 80

Local Cabec1       	:= "PAR TIPO        VENCTO   PRINCIPAL  CM PRINC.     PRICE    CM PRICE      MORA      MULTA    CM ATSO    PARCELA   DESCONTO   PARC.NEG."
Local Cabec2       	:= "XXX XXXXXXXXXX XXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX"
Local imprime      	:= .T.
Local aOrd 			:= {}

Private lEnd        := .F.
Private lAbortPrint := .F.
//Private CbTxt       := ""
Private limite      := 80
Private tamanho     := "G"
Private nomeprog    := "CYINVA17" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt      	:= Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "CYINVA17" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	:= "LF7"

MontaListBox(.T.,_cProposta,_cContrato)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ FUNCTION ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
EXECUTA A IMPRESSAO DOS DADOS DO RELATORIO                       
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local  _i //cQry, nOrdem,

Private _aTotal := {}	// Array de Totais
aAdd(_aTotal,{"","","","",0,0,0,0,0,0,0,0,0,0})

_lImpressao := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(Len(aVetor))

Cabec(Titulo,"","",NomeProg,Tamanho,nTipo)
nLin := 6
@nLin,01 PSAY "Proposta: " + LEB->LEB_PROPOS
@nLin,25 PSAY "Contrato: " + LEB->LEB_CONTRA
@nLin,50 PSAY "Dt.Venda: " + DTOC(LEB->LEB_DTVEND)
nLin += 1

dbSelectArea("SA1")
SA1->(DbSetOrder(1))
if SA1->(DbSeek( xFilial("SA1") + LEB->LEB_TITULA + LEB->LEB_LOJA))
	@nLin,01 PSAY "Cliente : " + LEB->LEB_TITULA + "-" + LEB->LEB_LOJA + " " + SA1->A1_NOME
Else
	@nLin,01 PSAY "Cliente : " + LEB->LEB_TITULA + "-" + LEB->LEB_LOJA + " " + "?????????????"
EndIf		
nLin += 2
@nLin,01 PSAY Cabec1
nLin += 1
@nLin,01 PSAY	"--- ---------- -------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ----------"
//             	"XXX XXXXXXXXXX XXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX XXXXXXXXXX"
nLin += 1

		      		
For _i := 1 to Len(aVetor)
	if aVetor[_i,1]  

	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³ Verifica o cancelamento pelo usuario...                             ³
   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	   	If lAbortPrint
   		   	@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
    	  	Exit
   		Endif

   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³ Impressao do cabecalho do relatorio. . .                            ³
   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   		If nLin > 75 // Salto de Página. Neste caso o formulario tem 55 linhas...
      		Cabec(Titulo,"","",NomeProg,Tamanho,nTipo)
			nLin := 6
			@nLin,01 PSAY Cabec1
			nLin += 1
			@nLin,01 PSAY	"--- ---------- -------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ----------"
			nLin += 1
   		Endif

		@nLin,001 PSAY aVetor[_i,02]
		@nLin,005 PSAY aVetor[_i,03]
		@nLin,016 PSAY DTOC(aVetor[_i,04])
		@nLin,025 PSAY Transform(aVetor[_i,05],"@E 999,999.99")
		@nLin,036 PSAY Transform(aVetor[_i,06],"@E 999,999.99")
		@nLin,047 PSAY Transform(aVetor[_i,07],"@E 999,999.99")
				
		@nLin,058 PSAY Transform(aVetor[_i,14],"@E 999,999.99")

		@nLin,069 PSAY Transform(aVetor[_i,08],"@E 999,999.99")
		@nLin,080 PSAY Transform(aVetor[_i,09],"@E 999,999.99")
		@nLin,091 PSAY Transform(aVetor[_i,10],"@E 999,999.99")
		@nLin,102 PSAY Transform(aVetor[_i,11],"@E 999,999.99")
		@nLin,113 PSAY Transform(aVetor[_i,12],"@E 999,999.99")
		@nLin,124 PSAY Transform(aVetor[_i,13],"@E 999,999.99")
										
		_aTotal[1,05] += aVetor[_i,05]
		_aTotal[1,06] += aVetor[_i,06]
		_aTotal[1,07] += aVetor[_i,07]
		_aTotal[1,08] += aVetor[_i,08]
		_aTotal[1,09] += aVetor[_i,09]
		_aTotal[1,10] += aVetor[_i,10]
		_aTotal[1,11] += aVetor[_i,11]
		_aTotal[1,12] += aVetor[_i,12]
		_aTotal[1,13] += aVetor[_i,13]
		_aTotal[1,14] += aVetor[_i,14]

	   	nLin += 1 // Avanca a linha de impressao
	EndIf
Next

@nLin,01 PSAY	"                        ---------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ---------- ----------"
nLin += 1
@nLin,010 PSAY "TOTAL:"
@nLin,025 PSAY Transform(_aTotal[1,05],"@E 999,999.99")
@nLin,036 PSAY Transform(_aTotal[1,06],"@E 999,999.99")
@nLin,047 PSAY Transform(_aTotal[1,07],"@E 999,999.99")
@nLin,058 PSAY Transform(_aTotal[1,14],"@E 999,999.99")
@nLin,069 PSAY Transform(_aTotal[1,08],"@E 999,999.99")
@nLin,080 PSAY Transform(_aTotal[1,09],"@E 999,999.99")
@nLin,091 PSAY Transform(_aTotal[1,10],"@E 999,999.99")
@nLin,102 PSAY Transform(_aTotal[1,11],"@E 999,999.99")
@nLin,113 PSAY Transform(_aTotal[1,12],"@E 999,999.99")
@nLin,124 PSAY Transform(_aTotal[1,13],"@E 999,999.99")
nLin += 1

If nLin > 65 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,"","",NomeProg,Tamanho,nTipo)
	nLin := 6
Else
	nLin += 1
	@nLin,01 PSAY	"------------------------------------------------------------------------------------------------------------------------------------"
	nLin += 1
Endif

@nLin,001 PSAY	"PARAMETROS:"
@nLin,058 PSAY	"|"
@nLin,060 PSAY	"SALDO DO CONTRATO:"
@nLin,088 PSAY	"|"
@nLin,090 PSAY	"NEGOCIADO:"
nLin += 1

@nLin,001 PSAY	"Aplicar Residuo: " + IIF(lResiduo,"SIM [R$ " + alltrim(Transform(_nResiduo,"@E 999,999.99")) + "]","NAO")
@nLin,058 PSAY	"|"
@nLin,060 PSAY	"Parcelas   : " + Transform(_nSCParcela,"@e 999,999,999.99")
@nLin,088 PSAY	"|"
@nLin,090 PSAY	"Parcelas   : " + Transform(_ntParcela,"@e 999,999,999.99")
nLin += 1

@nLin,001 PSAY	"Aplicar Juros de Mora: " + IIF(lMora,"SIM","NAO")
@nLin,058 PSAY	"|"
@nLin,060 PSAY	"Residuo    : " + Transform(_nSCResiduo,"@e 999,999,999.99")
@nLin,088 PSAY	"|"
@nLin,090 PSAY	"Residuo    : " + Transform(_ntResiduo,"@e 999,999,999.99")
nLin += 1	

@nLin,001 PSAY	"Aplicar Multa: " + IIF(lMulta,"SIM","NAO")
@nLin,058 PSAY	"|"
@nLin,060 PSAY	"Penalidade : " + Transform(_nSCPenalidade,"@e 999,999,999.99")
@nLin,088 PSAY	"|"
@nLin,090 PSAY	"Penalidades: " + Transform(_ntPenalidade,"@e 999,999,999.99")
nLin += 1

@nLin,001 PSAY	"Aplicar CM Atraso: " + IIF(lCMAtraso,"SIM","NAO")
@nLin,058 PSAY	"|"
@nLin,060 PSAY	"Total      : " + Transform(_nSCTotal,"@e 999,999,999.99")
@nLin,088 PSAY	"|"
@nLin,090 PSAY	"Descontos  : " + Transform(_ntDesconto,"@e 999,999,999.99")
nLin += 1

@nLin,001 PSAY	"Retirar Price: " + IIF(lPrice,"SIM","NAO")
@nLin,058 PSAY	"|"
@nLin,088 PSAY	"|"                                                           
@nLin,090 PSAY	"Negociado  : " + Transform(_ntNegociado,"@e 999,999,999.99")
nLin += 1

@nLin,001 PSAY	"Conceder % Desconto: " + IIF(lDescto,"SIM [" + alltrim(Transform(_nPerDesc,"@E 999.99")) + "%]","NAO")
@nLin,058 PSAY	"|"
@nLin,088 PSAY	"|"
nLin += 1

@nLin,001 PSAY	"Descto em Parcela Vencida: " + IIF(lVDescto,"SIM","NAO")
@nLin,058 PSAY	"|"
@nLin,088 PSAY	"|"
@nLin,090 PSAY	"Saldo      : " + Transform(_ntSaldo,"@e 999,999,999.99")
nLin += 1
@nLin,01 PSAY	"------------------------------------------------------------------------------------------------------------------------------------"
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return