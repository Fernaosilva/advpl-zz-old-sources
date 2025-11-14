#INCLUDE 'rwmake.ch'
/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: CRFAT003 | AUTOR.: Marcos César                |DATA.: 03/06/05   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Execblock para validar saldo de terceiro no pedido de venda.      ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||29/07/2015||Gilberto||Ajuste no gatilho c6_serie de nota de compl.cham. 324832 ||
||21/01/2016||Alex B. ||Correção do tamanho do Campo Num NF Origem. Cham. 339700 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/
User Function CRFAT003
_cAliasAnt  := GetArea()
nPosPrcVen  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_PRCVEN"})
_nPrcVen    :=  aCols[n,nPosPrcVen]
nPosNfOri   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_NFORI"})
_cNfOri     := aCols[n,nPosNfOri]
nPosSeriOri := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_SERIORI"})
_cSerOri    := aCols[n,nPosSeriOri]
nPosProduto := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_PRODUTO"})
_cProd      := aCols[n,nPosProduto]
nPosQtdVen  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_QTDVEN"})
_nQtdVen    := aCols[n,nPosQtdVen]
nPosItem    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_ITEM"}) //Daniel
_cItem      := aCols[n,nPosItem]   
nPosCf    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="C6_CF"})
_cCf  := aCols[n,nPosCf] 


//Daniel inicio
_nqlib := 0
_cCliente := M->C5_CLIENTE
_cLoja    := M->C5_LOJACLI  
_cSC6PED  := ""

Dbselectarea("SC6") // Ira procurar pedidos com a nota fiscal de origem cadastrada igual a informada
DBSETORDER(5)//Cliente+loja+produto+nf original+serieori+item
DbSeek(xFilial("SC6")+_cCliente+_cLoja+_cProd+_cNfOri+_cSerOri)
	While _cNfOri == SC6->C6_NFORI .and. _cSerOri == SC6->C6_SERIORI .and. _cProd == SC6->C6_PRODUTO 
	  	_cSC6PED := C6_NUM
		_cSC6ITM := C6_ITEM
		Dbselectarea("SC9")
		DBSETORDER(1)
		DbSeek(xFilial("SC9")+_cSC6PED+_cSC6ITM)
		IF EMPTY(SC9->C9_NFISCAL)
			_nqlib :=  _nqlib + SC9->C9_QTDLIB
		ENDIF
	SC6->(DBSKIP())
	ENDDO	
//ENDIF
*          
_cInfQ := TRANSFORM(_nqlib,"@E 99,999,999.99" )
//Fim Daniel
             
DBSelectArea("SB6")
DBSetOrder(5)
IF DbSeek(xFilial("SB6")+_cNfOri+_cSerOri+_cProd)
	IF _nQtdVen > (SB6->B6_SALDO - _nqlib)
		Alert("O Saldo em terceiro não é suficiente para esta movimentação","ATENÇÃO",.T.,3000)
		aCols[n,nPosQtdVen] := SB6->B6_SALDO - _nqlib // Daniel
		if _nqlib > 0                             //Daniel
		_cIQb6 := TRANSFORM(SB6->B6_SALDO,"@E 99,999,999.99" )
		alert("A qtde liberada em pedidos igual a:"+alltrim(_cInfQ)+",e a qtde em poder de terceiros:"+alltrim(_cIQb6),"atencao",.t.,3000)
		endif                                     //Fim Daniel
	ENDIF         
	_nPrcVen := SB6->B6_PRUNIT
ELSE 
    IF  !Alltrim(_cCf) $ ('6556_5556_6551_5551') //#GFJ20150729- ajuste no gatilho c6_serie para notas de compl.
		Alert("Nota Fiscal de Origem "+ALLTRIM(_cNfOri)+"-"+ALLTRIM(_cSerOri)+" e Produto "+ALLTRIM(_cProd)+" não encontrado","ATENÇÃO",.T.,3000)
	
		//aCols[n,nPosNfOri]   := SPACE(6)         
		aCols[n,nPosNfOri]   := StrZero(Val(_cNfOri),TamSX3("C6_NFORI")[1]) // Alex Borges 21/01/2016 Chamado - 339700
  	ENDIF	
ENDIF

RestArea(_cAliasAnt)

RETURN(_nPrcVen)
