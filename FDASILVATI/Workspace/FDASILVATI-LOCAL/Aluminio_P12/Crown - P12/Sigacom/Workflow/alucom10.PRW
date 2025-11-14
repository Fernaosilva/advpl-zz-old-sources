#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUCOM10  บAutor  ณ Luiz Cesar         บ Data ณ  Set/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Job verifica pedidos nao respondidos                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Workflow                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function ALUCOM10(_aParams, _oProcess)

If ValType(_aParams) == 'A'
	_lViaMenu := .f.
	WfPrepEnv(_aParams[1], _aParams[2])
	cFilAnt := _aParams[2]
	CHKFILE("SA2")
	CHKFILE("SC7")
	CHKFILE("SCR")
	CHKFILE("SX6")	
	OkProc(_aParams)
Else
	_lViaMenu := .t.
	_aParams := { cEmpAnt, cFilAnt } // passa os dados da empresa corrente via parametro
	Processa( { || OkProc(_aParams) }, 'Processando Pedidos nao respondidos...' )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OkProc   บAutor  ณ Luiz Cesar         บ Data ณ  SET/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento do programa.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ALUCOM10.prw                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function OkProc(aParams)

Local  _nStart := 0
Local _cNumero := " "
Local _lProcesso := .f.
Local _cMailComp	:= GETMV("CE_MAILCMP")
Local _aTipoPro  := &(GETMV("CE_TPPRO3"))

if Valtype(_aTipoPro)<>"A"
   Return
Endif
	
_nStart:=0
If Select("TRC9") > 0
   DbSelectArea("TRC9")
   DbcloseArea("TRC9")
EndIf 
	
_cQ9 := " SELECT CR_FILIAL,CR_NUM,C7_CECONFD,CR_DATALIB "
_cQ9 += " FROM  "+RetSqlName("SCR")+" CR, "+RetSqlName("SC7")+" C7 "
_cQ9 += "  WHERE CR_FILIAL='"+xFilial("SCR")+"'  " 
_cQ9 += "    AND CR_DATALIB='" +dtos((ddatabase-1))+ "'"
_cQ9 += "   AND CR.D_E_L_E_T_<>'*' "
_cQ9 += "   AND CR_FILIAL=C7_FILIAL "
_cQ9 += "   AND CR_NUM=C7_NUM "
_cQ9 += "   AND C7.D_E_L_E_T_<>'*' "
//
_nPrimeir:=1
_quantos:=Len(_aTipoPro)
For _ii:= 1 to _quantos
	_cQ9 += IF(_nPrimeir=1," and("," or ")+" Substr(C7.C7_PRODUTO,1,"+STRZERO(Len(ALLTRIM(_aTipoPro[_II])),2,0)+")= '"+ALLTRIM(_aTipoPro[_II])+"' "+Chr(13)+Chr(10)
	_nPrimeir:=_nPrimeir+1
Next
_cQ9 += ") AND  C7.C7_QUJE        <  C7.C7_QUANT   "
_cQ9 += " AND   C7.C7_RESIDUO    <>  'S'             "
_cQ9 += " AND   C7.C7_CECONFD    NOT IN('SRC')            "
_cQ9 += " AND   C7.C7_CE_FERW     =  ' ' "
_cQ9 += " AND   SubStr(C7.C7_CEULTHO,1,8) <> '"+Dtos(dDataBase)+"' "
//
_cQ9 += " GROUP BY CR_FILIAL,CR_NUM,C7_CECONFD,CR_DATALIB "
_cQ9 += " ORDER BY CR_FILIAL,CR_NUM,C7_CECONFD,CR_DATALIB "
                                    
memoWrite("qrylwkf.sql", _cQ9)
	
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQ9),"TRC9",.F.,.T.)

While !TRC9->(eof())

   _cNumero  := TRC9->CR_NUM
   _cFilial  := TRC9->CR_FILIAL

   _oProcess:= TWFProcess():New("000017", "Pedido de Compras NAO Respondido")
   _oProcess:NewVersion(.T.)
   _oProcess:NewTask( "Pedido de Compras NAO Respondido", "\WORKFLOW\HTML\PDCONFIRMA4.HTM" ) 
   _oHtml   := _oProcess:oHTML
   _oHtml:ValByName( "CROWN"     , SM0->M0_NOMECOM  )
   _oHtml:ValByName("c1_filial"  , _cFilial)
   _oHtml:ValByName("c1_num"	 , _cNumero)

   SC7->(dbSetOrder(1))
   SC7->(dbSeek(xfilial("SC7")+TRC9->CR_NUM))
    
   SA2->(dbsetOrder(1))
   SA2->(dbSeek(xfilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA))

   _oHtml:ValByName("c1_fornece"  , SC7->C7_FORNECE)
   _oHtml:ValByName("c1_nome"	  , SA2->A2_NOME)

   _aArea:=GetArea()
   PswOrder(2)
   If PswSeek(SC7->C7_COMPRAD)
      _cMailCompr :=PswRet(1)[1][14]
   EndIf

   ConOut('WPD : ENVIANDO WF PEDIDO nao Respondido '+_cNumero+' PARA '+_cMailComp)
   _oProcess:cTo      := _cMailComp
   _oProcess:cSubject := "Fornecedor NAO Respondeu Confirmacao do PEDIDO "
   _oProcess:cCC:=nil
   _oProcess:cBCC:=nil
   _oProcess:Start()
   _oProcess:Finish()

   _nStart++
   _lProcesso:= .t.

   DbSelectArea('TRC9')
   DbSkip()            
End   
	
If Select("TRC9") > 0
   DbSelectArea("TRC9")
   DbcloseArea("TRC9")
EndIf

If !_lProcesso
	ConOut('Nao Houve Processamento Pedidos nao respondidos')
Else
	ConOut('E-Mails Enviados: '+Str(_nStart)+" Pedidos nao respondidos ")
EndIf                                                                  
 
Return