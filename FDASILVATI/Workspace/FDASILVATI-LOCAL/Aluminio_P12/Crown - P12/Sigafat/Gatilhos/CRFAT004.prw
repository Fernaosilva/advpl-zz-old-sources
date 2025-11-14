#INCLUDE 'rwmake.ch'
/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: CRFAT004 | AUTOR.: Marcos César                |DATA.: 09/06/05   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Execblock para validar saldo poder de terceiro na entrada da nota ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 || 
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||Alberto  ||23/07/07    || Correcao da variavel NPOSPRODUTO                      ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/
User Function CRFAT004
_cAliasAnt  := GetArea()  
nPosVunit   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_VUNIT"})
_nVunit     :=  aCols[n,nPosVunit]
nPosNFOri   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_NFORI"})
_cNfOri     := aCols[n,nPosNFOri]
nPosSeriOri := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_SERIORI"})
_cSerOri    := aCols[n,nPosSeriOri]
*------------------------------*
* Alterado por Alberto - 23/07/07
*------------------------------*
nPosProduto := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_COD"})
_cProd      := aCols[n,nPosProduto] 
*------------------------------*
nPosQuant   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_QUANT"})
_nQuant     := aCols[n,nPosQuant]    
cTes        := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_TES"})
_cTes       := aCols[n,cTes]
*
_cProdCon   := "" 
_cRet       := ""

DBSelectArea("SF4")
DBSetOrder(1) 
DbSeek(xFilial("SF4")+_cTes)
_cRet   := SF4->F4_NFRET

IF _cRet == "S" 

DBSelectArea("SB1")
DBSetOrder(1) 
DbSeek(xFilial("SB1")+_cProd)
_cProdCon   := SB1->B1_CODRET
 
DBSelectArea("SD1")
DBSetOrder(1) 
DbSeek(xFilial("SD1")+_cNfOri+ca100for+cLOJA+_cSerOri+_cProdCon)    
Alert("O Produto sera substituido na movimentacao pelo cod:"+_cProdCon)

DBSelectArea("SB6")
DBSetOrder(5)
 IF DbSeek(xFilial("SB6")+_cNfOri+_cSerOri+_cProdCon)
   IF _nQuant > SB6->B6_SALDO
    Alert("O Saldo de terceiro não é suficiente para esta movimentação.","ATENÇÃO",.T.,3000)
    aCols[n,nPosQuant] := SB6->B6_SALDO
  ENDIF
  ELSE
  Alert("Nota Fiscal de Origem "+ALLTRIM(_cNfOri)+"-"+ALLTRIM(_cSerOri)+" e Produto "+ALLTRIM(_cProdCon)+" não encontrado","ATENÇÃO",.T.,3000) 
  *           		
  aCols[n,nPosNfOri]   := SPACE(6)
  aCols[n,nPosSeriOri] := SPACE(3)
  aCols[n,nPosProduto] := SPACE(15)
ENDIF               
     
  
ELSE
DBSelectArea("SB6")
DBSetOrder(5)
 IF DbSeek(xFilial("SB6")+_cNfOri+_cSerOri+_cProd)
   IF _nQuant > SB6->B6_SALDO
    Alert("O Saldo de terceiro não é suficiente para esta movimentação","ATENÇÃO",.T.,3000)
    aCols[n,nPosQuant] := SB6->B6_SALDO
  ENDIF
  _nVunit := SB6->B6_PRUNIT  
ELSE
  Alert("Nota Fiscal de Origem "+ALLTRIM(_cNfOri)+"-"+ALLTRIM(_cSerOri)+" e Produto "+ALLTRIM(_cProd)+" não encontrado","ATENÇÃO",.T.,3000) 
  *           		
  aCols[n,nPosNfOri]   := SPACE(6)
  aCols[n,nPosSeriOri] := SPACE(3)
  aCols[n,nPosProduto] := SPACE(15)
ENDIF               
*
ENDIF
RestArea(_cAliasAnt)
RETURN(_nVunit)