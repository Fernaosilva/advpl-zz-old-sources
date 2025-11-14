#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหอออออออออออออออออออออออออปฑฑ
ฑฑบPrograma  : ALUFIN21 บ Autor : Katia Cilene Cruz  บ Data :  12/04/2010      บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสอออออออออออออออออออออออออนฑฑ
ฑฑบDescricao : Geracao do Titulo TSA.                                          บฑฑ
ฑฑฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   : ALUFIN21                                                        บฑฑ
ฑฑฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros:                                                                 บฑฑ
ฑฑฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   :                                                                 บฑฑ
ฑฑฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       : Entrada da nota filial de Manaus (Cema Manaus)                  บฑฑ
ฑฑฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao : Ajuste no arquivo de perguntas SX1  30/07/2010                  บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador ณCHAMADOณ Manutencao efetuada                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ16/02/2012ณ Cristiane   ณ237591 ณO excedente sera reenquadrado na tabela,adiณฑฑ
ฑฑณ          ณ             ณ       ณadicional e sucessivamente Tabela estipula-ณฑฑ
ฑฑณ          ณ             ณ       ณda Chamado 237591.                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ13/02/2013ณ Cristiane   ณ262782 ณ Calculo para NF superior a 1.000.000,00   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ12/03/2013ณ Cristiane   ณ262782 ณTirar o vl. do desconto da vl.mercadoria   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ21/11/2013ณ Cristiane   ณ284872 ณTirar tratamento para fornecedor EX.       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ26/05/2015ณAlex Borges  ณ322881 ณAltera็ใo do historico do titulo           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ08/10/15  ณRicardo Lima ณ 332611ณ vincula TSA a nota correta                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ18/04/16  ณRicardo Lima ณ 345339ณ altera o codigo do fornecedor             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ23/12/16  ณRicardo Lima ณ 358444ณ RETIRADA A GERACAO DO TITULO DE TSA       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ALUFIN21( _cFortGer , _nNumT )    

/*
Local _aArea := GetArea()  // Ricardo Lima - 23/10/15
Local _nForTSA := Alltrim(GetMv("CE_FORTSA")) // Ricardo Lima - 18/04/16

//u_ParTSA()  comentado por enquanto

// Carregar variaveis do ExecAuto

lMsErroAuto := .F. 
//_cNumTit    := U_CRWCBV03()         
_cNomFor    := "SUFRAMA"

//  Fornecedor Suframa 001445, centro de custo 9240; natureza 360; TAXA SL;TIPO ZZZ;PREFIXO PRO;EMISSAO NOTA;VENCTO ?    

*--------------------------------------------------------*
*Alterado por Cristiane - 16/02/2012 - 13/02/2013              *
*--------------------------------------------------------*
_nVMercOri  := _nValMerc
_nQtdVez    := 0

If SA2->A2_TIPO = 'X'   // Cristiane 21/11/13
    Return()
/*
   DbSelectarea('PBJ')  
   DbGotop()
   
   IF _nVMercOri >   500000.01        
     IF (_nVMercOri - 500000) > 500000.01
        While _nValMerc > 500000.01 
            _nValMerc := _nValMerc - 500000
            _nQtdVez :=  _nQtdVez+1
        EndDO
     ELSE
      _nValMerc := _nValMerc - 500000
     ENDIF 
   Endif
   
   While ! PBJ->(EOF())

      If _nValMerc >= pbj->pbj_a_lmin .and. _nValMerc <= pbj->pbj_a_lmax
         _nValMerc := pbj->pbj_a_taxa
      Endif
      PBJ->(Dbskip())
   
   Enddo    
   
   IF _nVMercOri >   500000.01      
     IF (_nVMercOri - 500000) > 500000.01
        _nValMerc := _nValMerc + (_nQtdVez*1879)
     Else
        _nValMerc := _nValMerc + 1879
     EndIf 
   EndIf 

Else     

   DbSelectarea('PBI')
   DbGotop()
   
   While ! PBI->(EOF())
*--------------------------------------------------------*
*Alterado por Cristiane - 13/03/2013                           *
*--------------------------------------------------------*
      If (_nValMerc - _nValDesc) >= pbi->pbi_a_lmin .and. (_nValMerc - _nValDesc) <= pbi->pbi_a_lmax
*--------------------------------------------------------*
      
         _nValMerc := pbi->pbi_a_taxa
      
      Endif
      
      PBI->(Dbskip())
   
   Enddo

Endif   
// Ricardo Lima - 20/12/16 
				
  RecLock("SE2",.T.)
   SE2->E2_FILIAL  := xFilial("SE2")
   SE2->E2_NUM     := _nNumT
   SE2->E2_PREFIXO := "PRO"
   SE2->E2_TIPO    := "ZZZ"
   SE2->E2_FORNECE := _nForTSA
   SE2->E2_LOJA    := "01"  
   SE2->E2_NOMFOR  := "Suframa"  
   SE2->E2_NATUREZ := "360"  				
   SE2->E2_EMISSAO := dDataBase
   SE2->E2_VENCTO  := dDataBase+10
   SE2->E2_VENCREA := DataValida(dDataBase+10)
   SE2->E2_HIST    := "TSA - Inclusao Automatica (ALUFIN21) - " + _cFortGer + " "
   SE2->E2_VALOR   := _nValMerc
   SE2->E2_SALDO   := _nValMerc
   SE2->E2_VLCRUZ  := _nValMerc
   SE2->E2_MOEDA   := 1				
   SE2->E2_ORIGEM  := "ALUFIN21"				
   SE2->E2_DIVERG  := "N"
   SE2->E2_FILORIG := xFilial("SE2")	
  MsUnlock() 

*
MsgInfo("Foi gerado o titulo "+SE2->E2_PREFIXO+" "+SE2->E2_NUM+" referente a TSA, no contas a Pagar.")

RestArea(_aArea) // Ricardo Lima - 23/10/15
*
*/
Return .t. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : AJUPAR   บ Autor : Katia Cilene Cruz  บ Data :  12/04/2010 บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Arquivo de parametros para a geracao do titulo TSA Manaus  บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   : AJUPAR                                                     บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros:                                                            บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   :                                                            บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       : Entrada da nota filial de Manaus (Cema Manaus)             บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ParTSA()

_cPerg := "DADOSTSA  "
_aRegs := {}

aAdd(_aRegs,{_cPerg,"01","Prefixo Titulo TSA ","","","mv_ch1","C",3,0,0,"G","","mv_par01","PRO","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Tipo Titulo TSA    ","","","mv_ch2","C",3,0,0,"G","","mv_par02","TX ","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Fornecedor TSA     ","","","mv_ch3","C",6,0,0,"G","","mv_par03","001445","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Loja Fornec. TSA   ","","","mv_ch4","C",2,0,0,"G","","mv_par04","01","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"05","Natureza Tit. TSA  ","","","mv_ch5","C",3,0,0,"G","","mv_par05","360","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"06","Historico Tit. TSA ","","","mv_ch6","C",20,0,0,"G","","mv_par06","TSA","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

VdPerg(_cPerg,_aRegs)    //--> Cria as perguntas. Funcao na Biblioteca YpfxFun.prw

Pergunte(_cPerg,.t.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออหออออออออออออออออออออออออออออหออออออออออออออออออออปฑฑ
ฑฑบPrograma  : VdPerg   บ Autor : Katia Cilene Cruz  บ Data :   30/07/2010บฑฑ
ฑฑฬอออออออออออออออออออออสออออออออออออออออออออออออออออสออออออออออออออออออออนฑฑ
ฑฑบDescricao : Valida็ใo  parametros para a geracao do titulo TSA Manaus  บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   : AJUPAR                                                     บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros:                                                            บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   :                                                            บฑฑ
ฑฑฬอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       : Entrada da nota filial de Manaus (Cema Manaus)             บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VdPerg(_cPerg, _aRegs)

Local _j      := 0
Local _i      := 0

DbSelectArea("SX1")
DbSetOrder(1)

For _i := 1 to Len(_aRegs)
	
	If !DbSeek( _cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			FieldPut( _j, _aRegs[_i,_j] )
		Next
		MsUnlock()
	Endif
	
Next

Return
