#include "PROTHEUS.CH"
#include "FILEIO.CH"
#INCLUDE "KEXA902A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA902D  บAutor  ณMarcelo L. Hruschka บ Data ณ  14/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta de precos/envelope no Microterminal                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP5 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Kexa902d()

   Local _nPreco    := 000000.00
   Local _nSubTot   := 0
   Local _cProduto  := ""
   Local _cEnvelope := ""
   Local _lProduto  := .F.
   Local _cStatus   := ""
   Local _nQtdEnvCl := 0
   Local _nPosi     := 0
   Local _cOrcament	:= ""
   Local _nValorOrc 	:= 0
   Local _cVendedor	:= ""
      
   While .T.
   	TerCls()
	   TerCBuffer()
	   TerSay(00,00,STR0017)  //"Codigo:"  
      _nPreco   := 000000.00	  
	   _cProduto := Space(15)
	   _lProduto := .F.	  
	   TerGetRead(00,08,@_cProduto,"XXXXXXXXXXXXXXX@",{||IIF(Empty(AllTrim(_cProduto)),.F.,.T.)})
  	   If TerEsc()
	  	   Return
  	   EndIf
	   If Substr(_cProduto,1,1) <> "."	.and.	Substr(_cProduto,1,1) <> ","
    	   // Consulta de precos de produtos/servicos
   	   DbSelectArea("SB1")
         DbSetOrder(1)
	      If DbSeek( _xSB1 + _cProduto )
	         _lProduto := .T.
		      TerSay(01,00,SB1->B1_DESC)
	      Else                 
	         // Verifica o campo B1_CODBAR (Novo implementacao em relacao a versao Grav20.Dll)
	         DbSelectArea("SB1")
	         DbSetOrder(5)      
	         If DbSeek( _xSB1 + _cProduto )
	             _lProduto := .T.
		  	      _cProduto := SB1->B1_COD   
   	             TerCls()
     	         TerSay(00,00,STR0019 + _cProduto)  //"Codigo: "
		         TerSay(01,00,SB1->B1_DESC)
		      Else   
               // Verifica no Cad. de codigo de barras SLK
  	            DbSelectArea("SLK")
		         DbSetOrder(1)
 		         DbSeek(_xSLK+_cProduto)
				   If AllTrim(_cProduto) == AllTrim(SLK->LK_CODBAR)
		  	         _cProduto := SLK->LK_CODIGO
			         DbSelectArea("SB1")
			         DbSetOrder(1)
     	            If DbSeek( _xSB1 + _cProduto )         
      	            _lProduto := .T.     	       
     	               TerCls()
     	               TerSay(00,00,STR0019 + _cProduto)  //"Codigo: "
		               TerSay(01,00,SB1->B1_DESC + STR0078 + Str(SLK->LK_QUANT,3,0))	//" Qtd.: "
                  Endif
               Endif
            Endif      
         Endif   
	      If _lProduto
  	         DbSelectArea("SB0")
 	         DbSetOrder(1)
 	         If DbSeek( _xSB0 + _cProduto )
               _nPreco := VerTab(2)
            Endif   
            TerSay(00,24,STR0079 + Str(_nPreco,9,2))  //"Preco: "
         Else
            TerSay(01,00,STR0018)  //"Produto nao cadastrado !!!"
         Endif   
	   ElseIf Substr(_cProduto,1,1) == ","
	 	 // Consulta orcamentos
         While .t.
            _cOrcament := AllTrim(Substr(_cProduto,2,10))
	        TerCls()
	        TerSay(00,00,STR0080 + _cOrcament)  //"Orcamento: "
  	        TerSay(00,23,STR0003)  //"Cliente:"
  	        dbSelectArea("SL1")
  	        dbSetOrder(1)
  	        If	dbSeek ( _xSL1 + _cOrcament )
  	            _cCliente 	:= 	SL1->L1_CLIENTE
  	            _cLoja		:=	SL1->L1_LOJA
  	            _nValorOrc	:=	SL1->L1_VLRLIQ
  	            _cVendedor	:=	SL1->L1_VEND
  	            
  	            TerSay(00,32,_cCliente+_cLoja) 
	          	TerSay(01,00,STR0081 + Str(_nValorOrc,9,2))  //"Valor....:  "
	          	TerSay(01,23,STR0082 + _cVendedor)  //"Vended.: "
	        Else
                TerSay(01,00,STR0083)  //"Orcamento nao foi registrado !!!"               
            Endif   
            Exit
         End 
      Else
         // Consulta de Envelopes          
         While .t.
            _cEnvelope := StrZero(Val(AllTrim(Substr(_cProduto,2,10))),10)
	         TerCls()
	         TerSay(00,00,STR0002 + _cEnvelope) //"Envelope: "
  	         TerSay(00,23,STR0003)  //"Cliente:"
  	         _cCliente  := Space(06) 	        
  	         _cLoja     := Space(02)
  	         _nQtdEnvCl := 0
  	         If !GetMv("MV_ENTRVIA")
	            DbSelectArea("PA1")
	            DbSetOrder(1)
               If DbSeek( _xPA1 + _cEnvelope )
                  _nPosi := PA1->(Recno())
                  While !PA1->(Eof()) .and. PA1->PA1_FILIAL == _xPA1 .and. PA1->PA1_ENVELO == _cEnvelope
                     _nQtdEnvCl++
                     PA1->(DbSkip())
                  End
                  If _nQtdEnvCl == 1
                     PA1->(DbGoTo(_nPosi))
                     _cCliente := PA1->PA1_CODCLI
                     _cLoja    := PA1->PA1_LOJA
                  Endif
               Endif
            Endif
            If !Empty(AllTrim(_cCliente+_cLoja))
               TerSay(00,32,_cCliente+_cLoja)   
            Else
               _cCliente := Space(06)
               _cLoja    := Space(02)
   	         TerCBuffer()
	            TerGetRead(00,32,@_cCliente,"XXXXXX@",) 
  	            If TerEsc()
  	               Exit
  	            Endif  
  	            
	            TerGetRead(00,38,@_cLoja,"XX@",) 
  	            If TerEsc()
  	               Exit
  	            Endif  
  	              	            
  	            If Empty(_cCliente)
  	               _cCliente := Trim(GetMv("MV_CLIPAD")) 
  	               _cLoja    := "01"
  	            Endif
  	            If Len(AllTrim(_cCliente)) < 6 .And. Empty(_cLoja)
//  	               _cCliente := PadR(AllTrim(_cCliente),6," ") + "01"
						_cLoja    := "01"
  	            Endif                                       
  	            If Len(AllTrim(_cCliente)) == 6 .And. Empty(_cLoja)
//  	               _cCliente := AllTrim(_cCliente)+"01"
						_cLoja    := "01"
  	            Endif   
                TerSay(00,23,STR0004 + _cCliente + _cLoja)  //"Cliente: "
            Endif    
  	         DbSelectArea("SA1")
  	         DbSetOrder(1)
  	         If DbSeek(_xSA1+_cCliente+_cLoja)
  	            DbSelectArea("PA1")
  	            DbSetOrder(1)
               If DbSeek(_xPA1+_cEnvelope+_cCliente+_cLoja)
                  _cStatus := STR0036  //"SEM STATUS"
		            DbSelectArea("PC6")
		            If DbSeek(_xPC6+PA1->PA1_FLGSTA)
			            _cStatus := PC6->PC6_DESCRI
 		            Endif
		            DbSelectArea("PA2")
 		            DbSetOrder(1)
 		            _nSubTot := 0
		            If DbSeek(_xPA2+_cEnvelope+_cCliente+_cLoja)
			            While !PA2->(Eof()) .And. PA2->PA2_FILIAL == _xPA2 .And. ;
			                                       PA2->PA2_ENVELO == _cEnvelope .And. ;
				                                   (PA2->PA2_CLIENT+PA2->PA2_LOJA) == _cCliente+_cLoja
  				            _nSubTot += Round(PA2->PA2_QUANT*PA2->PA2_VRUNIT,2)
				            PA2->(DbSkip())
			            End
		            Endif    
		            TerSay(01,00,STR0069 + Str(_nSubTot,9,2))  //"Valor...:  "
		            TerSay(01,23,Substr(AllTrim(_cStatus),1,17))
               Else
                  TerSay(01,00,STR0084)  //"Envelope nao foi registrado !!!"               
               Endif
            Else
              TerSay(01,00,STR0085)  //"Cliente inexistente !!!"
            Endif   
            Exit
         End   
	  Endif
	  TerInkey(0)
   End
   
Return nil   	     
