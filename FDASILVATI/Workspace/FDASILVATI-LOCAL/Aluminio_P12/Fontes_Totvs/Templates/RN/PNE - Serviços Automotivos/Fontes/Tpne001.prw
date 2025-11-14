#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TPNE001  บ Autor ณ GILDESIO CAMPOS    บ Data ณ 12.12.01    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบObjetivo  ณ Atualiza a GetDados do orcamento (SL1/SL2) com base na Su- บฑฑ
ฑฑบ          ณ gestao de Orcamento                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObserv.   ณ EXECBLOCK CHAMADO PELO GATILHO L2_PRODUTO/019              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TEMPLATE LOJA DE PNEUS - SIGALOJA                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function TPNE001() 
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Declaracao de Variaveis                                             ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/    
Local _lPrimeiraVez:=.T.

Private cString := ""
Private _nPosComp := 0
Private _nPosDesc := 0
Private _nPosQuant:= 0
Private _cProduto :=""
Private _cDescComp := ""   

ChkTemplate("PNEUS")

_aArea := GetArea()

/*       
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Inicializacao das variaveis de Memoria                              ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู       
*/
_nPosComp := aScan(aHeader,{|_x| Upper(Alltrim(_x[2])) == "L2_PRODUTO"}) 
_nPosDesc := aScan(aHeader,{|_x| Upper(Alltrim(_x[2])) == "L2_DESCRI"}) 
_nPosQuant:= aScan(aHeader,{|_x| Upper(Alltrim(_x[2])) == "L2_QUANT"}) 

dbSelectArea("LA5")
dbSetOrder(1)

If DbSeek(xFilial("LA5")+aCols[n,_nPosComp])
    
	_cProduto := LA5->LA5_PRODUT

	dbSelectArea("LA6")
	dbSetOrder(1)
    dbSeek(xFilial("LA6")+_cProduto)    

    While !Eof() .and. (xFilial() == LA6->LA6_FILIAL) .And. (_cProduto == LA6->LA6_PRODUT)

	    If !_lPrimeiraVez
	       AAdd(aCols,Array(Len(aHeader)+1))
	       AEval(aHeader,{|x,y| aCols[Len(aCols)][y]:=Criavar(x[2])})
	       aCols[Len(aCols)][Len(aHeader)+1] := .F.
	       n:=Len(aCols)
	    Else
	        _cCodComp := LA6->LA6_CODCOM
	    Endif
       _lPrimeiraVez:=.F.

       aCols[n,_nPosComp]  := LA6->LA6_CODCOM
       
       dbSelectArea("SB1")
	   dbSetOrder(1)
       If dbSeek(xFilial("SB1")+LA6->LA6_CODCOM)    
          aCols[n,_nPosDesc] := SB1->B1_DESC       
       Else
          aCols[n,_nPosDesc] := ""
       EndIf   
       
       aCols[n,_nPosQuant] := LA6->LA6_QUANT      
/*       
      ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
      ณ Executa Gatilhos para atualizar linhas da GetDados                  ณ
      ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู       
*/
       dbSelectArea("SX3")
       dbSetOrder(2)
       dbSeek("L2_PRODUTO")
       L2_PRODUTO := aCols[n,_nPosComp]   // Atualiza o conteudo do campo para executar gatilho corretamente
       
       RunTrigger(2,n)
/*       
      ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
      ณ Posiciona no proximo registro do arquivo inicial                    ณ
      ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู       
*/
       dbSelectArea("LA6")
	   dbSetOrder(1)
       dbSkip()
    End
Endif
RestArea(_aArea)
Return (_cCodComp)
