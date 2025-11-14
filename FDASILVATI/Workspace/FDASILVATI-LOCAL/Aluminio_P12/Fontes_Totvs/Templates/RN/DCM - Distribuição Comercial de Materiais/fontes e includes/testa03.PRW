#INCLUDE "testa03.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTESTA03a  บ Autor ณ EWERTON C TOMAZ    บ Data ณ  09/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ MarkBrowse com filtro de pedidos para liberacao do confe-  บฑฑ
ฑฑบ          ณ rente                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
                             
Template Function TESTA03a

CHKTEMPLATE("DCM")  

T_TESTA03(1)
Return

///////////////////////////////
//////////////////////////////
Template Function TESTA03b

CHKTEMPLATE("DCM")  

T_TESTA03(2)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTESTA03   บAutor  ณMicrosiga           บ Data ณ  08/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/   

Template Function TESTA03(_nTipo)
Local _nX

CHKTEMPLATE("DCM")  

Private _cMarca  := GetMark()
Private cCadastro:= If(_nTipo=1,STR0001,; //"Pedidos somente com bloqueio do conferente"
								STR0002) //"Pedidos para estorno de conferencia"
Private cDelFunc := ".T."
Private cString:="SC9"
Private _lFiltra:=.f.
Private _cOper
Private _lSair:=.f.
Private cQueryCad := ""
Private aFields := {}  
Private cArq    := "" 
Private _nCount := 0
Private _cCampos  := "C9_PEDIDO,C9_ITEM,C9_SEQUEN,B1_CODBAR,C6_DESCRI,C9_QTDLIB,C9_PRODUTO,C9_CLIENTE,C9_DATALIB,C5_VEND1,B1_COD"
Private _aArqSel  := {'SC5','SC6','SC9','SB1'}
Private _cArqSel2 := RetSqlName("SC5")+" , "+;
                     RetSqlName("SC6")+" , "+;
                     RetSqlName("SC9")+" , "+;
                     RetSqlName("SB1")+"  "
Private _cOrdem   := ''
Private _cPesqPed := Space(6)

DbSelectArea("SX6")
DbSetOrder(1)
If !GetMV("MV_IMPETIC", .T.)
   RecLock("SX6",.T.)
   REPLACE X6_FIL     WITH ""
   REPLACE X6_VAR     WITH "MV_IMPETIC"
   REPLACE X6_TIPO    WITH "C"
   REPLACE X6_DESCRIC WITH "Identifica se imprime etiqueta na conferencia"
   REPLACE X6_DESC1   WITH "ou nao. S para Sim - N para Nao"
   REPLACE X6_CONTEUD WITH "N"
   MsUnlock()
Endif                                          

@ 100,005 TO 500,750 DIALOG oDlgPedL TITLE cCadastro
aCampos := {}
DbSelectArea('SX3')
DbSetOrder(1)
AADD(aCampos,{'000','C9_OK','',''})
For _nX := 1 To Len(_aArqSel)
	DbSeek(_aArqSel[_nX])
	While !Eof() .And. X3_ARQUIVO = _aArqSel[_nX]
	   If ALLTRIM(X3_CAMPO) $ _cCampos
    	  AADD(aCampos,{StrZero(AT(ALLTRIM(X3_CAMPO),_cCampos),3,0),Alltrim(X3_CAMPO),Alltrim(X3_TITULO),If(X3_TIPO='N',X3_PICTURE,'')})
	   Endif   
	   DbSkip()
	End     
Next
ASort(aCampos,,,{|x,y|x[1]<y[1]})

aCampos2 := {}
For _nX := 1 To Len(aCampos)
    AADD(aCampos2,{aCampos[_nX,2],aCampos[_nX,3],aCampos[_nX,4]})
Next
aCampos := {}
aCampos := aCampos2
Cria_TC9()
DbSelectArea('TC9')
@ 006,005 TO 190,325 BROWSE "TC9" MARK "C9_OK" FIELDS aCampos Object _oBrwPed
@ 006,330 BUTTON STR0003    SIZE 40,15 ACTION Confirma(_nTipo) //"_Confirma Conf."
@ 026,330 BUTTON STR0004 SIZE 40,15 ACTION MarcaPed() //"_Marca/Desmarca"
If _nTipo = 1
   @ 046,330 BUTTON STR0005    SIZE 40,15 ACTION Acerto() //"_Ajuste Pedido"
   @ 066,330 BUTTON STR0006          SIZE 40,15 ACTION BuscaPed() //"_Ajuste Volume"
Endif   
@ 183,330 BUTTON STR0007                              SIZE 40,15 ACTION Close(oDlgPedL) //"_Sair"
                          
Processa({|| Monta_TC9(_nTipo) } ,STR0008) //"Selecionando Informacoes dos Pedidos..."

_oBrwPed:bMark := {|| Marcar()}

@ 193,005 SAY STR0009+Alltrim(Str(_nCount,6,0))+STR0010 //"Foram processados "###" registro(s)"
/*
@ If(_nTipo=1,086,046),330 SAY STR0011 //"Pesquisa Pedido"
@ If(_nTipo=1,096,056),335 GET _cPesqPed    Valid Pesquisa() F3 "SC5"
*/
ACTIVATE DIALOG oDlgPedL CENTERED

DbSelectArea("TC9")
DbCloseArea()
FErase(cArq+OrdBagExt())

Return(.T.)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConfirma  บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/   

Static Function Confirma(_nTipoPar)
_lLib := .F.
_cPed := ''
If !MsgYesNo(STR0012+If(_nTipoPar=1,STR0013,STR0014)+STR0015) //'Confirma a '###'liberacao'###'estorno'###' dos pedidos marcados ?'
   Return(.T.)
Endif
DbSelectArea('TC9')
DbGoTop()
While !Eof()
   If TRIM(C9_OK) == _cMarca       
      DbSelectArea('SC9')
      DbSetOrder(1)
      If DbSeek(xFilial('SC9')+TC9->C9_PEDIDO+TC9->C9_ITEM+TC9->C9_SEQUEN)
         While !Eof() .And. TC9->C9_PEDIDO+TC9->C9_ITEM+TC9->C9_SEQUEN = SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_SEQUEN
         	If !Empty(SC9->C9_CARGA) .And. _nTipoPar<>1
	         	MsgStop(STR0016+TC9->C9_PEDIDO+STR0017+SC9->C9_CARGA+STR0018) //'Pedido: '###' nao pode ser Estornado, pois esta na carga: '###' Contacte Depto Logistica.'
	         	Return(.T.)
         	Endif
            If ALLTRIM(SC9->C9_BLEST) = ''
               RecLock('SC9',.F.)
               SC9->C9_BLCONF := If(_nTipoPar=1,'OK','')
               SC9->C9_BLINF  := RTRIM(FUNNAME())+' '+Upper(cUserName)+" "+dtoc(Date())+" "+time()+" h"
               MsUnLock()
               _lLib := .T.
               If _cPed <> TC9->C9_PEDIDO .And. _nTipoPar = 1
                  BuscaPed(TC9->C9_PEDIDO)
                  _cPed := TC9->C9_PEDIDO
               Endif
               DbSelectArea('TC9')      
               RecLock('TC9',.F.)
               DbDelete()
               MsUnlock()
               Exit
            Endif
            DbSkip()
         End        
      Endif      
      DbSelectArea('TC9')      
   EndIf
   DbSkip()   
End  
If !_lLib 
   MsgBox(If(_nTipoPar=1,STR0019,STR0020)+STR0021,STR0022,'INFO') //'Liberacoes'###'Estornos'###' efetuadas com sucesso !'###'Conferencia'
   DbGoTop()
   SysRefresh()   
   //Close(oDlgPedL)
Else   
   MsgStop(STR0023+If(_nTipoPar=1,STR0024,STR0025)) //'Nenhum pedido marcado para '###'liberacao !'###'estorno !'
Endif
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPesquisa  บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*
Static FUNCTION Pesquisa()
If !Empty(_cPesqPed)
   DbSeek(_cPesqPed)
   SysRefresh()
Endif
Return(.T.)
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMarcar    บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Static Function Marcar()
DbSelectArea('TC9')
RecLock('TC9',.F.)
If Empty(TC9->C9_OK)
   TC9->C9_OK := _cMarca
Endif   
MsUnlock()
SysRefresh()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMarcaPed  บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  

Static Function MarcaPed()
DbSelectArea('TC9')
_cPedCorr := TC9->C9_PEDIDO
_nRec := Recno()
While !Eof() .And. TC9->C9_PEDIDO = _cPedCorr
   RecLock('TC9',.F.)
   TC9->C9_OK := If(Empty(TC9->C9_OK),GetMark(),ThisMark())
   MsUnlock()
   DbSkip()
End   
DbGoTo(_nRec)
SysRefresh()
DlgRefresh(oDlgPedL)
Return(.T.)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcerto    บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  

Static Function Acerto()
T_TESTA05()
MsgStop(STR0026) //'Voce deve reiniciar a rotina de conferencia !'
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCria_TC9  บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Static Function Cria_TC9()
Local _nX

DbSelectArea('SX3')
DbSetOrder(1)
AADD(aFields,{"C9_OK"     ,"C",02,0})
For _nX := 1 To Len(_aArqSel)
	DbSeek(_aArqSel[_nX])
	While !Eof() .And. X3_ARQUIVO = _aArqSel[_nX]
	   If ALLTRIM(X3_CAMPO) $ _cCampos
    	  AADD(aFields,{X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL})
	   Endif   
	   DbSkip()
	End     
Next
cArq:=Criatrab(aFields,.T.)
DBUSEAREA(.t.,,cArq,"TC9")
Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMonta_TC9 บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  

Static Function Monta_TC9(_nTipoPar)
Local _nX

_nCount := 0
_nCount2:= 0
_nCount3:= 0

For _nX := 1 To 2
    If _nX = 1
   	   cQueryCad := "SELECT Count(*) AS TOTAL FROM "+_cArqSel2+" WHERE "
   	Else 
   	   cQueryCad := "SELECT "
   	   cQueryCad += _cCampos
   	   cQueryCad += " FROM "+_cArqSel2+" WHERE "
   	Endif
	cQueryCad += RetSqlName("SC9")+".D_E_L_E_T_ <> '*' AND "
	cQueryCad += RetSqlName("SC5")+".D_E_L_E_T_ <> '*' AND "
	cQueryCad += RetSqlName("SC6")+".D_E_L_E_T_ <> '*' AND "	
	cQueryCad += RetSqlName("SB1")+".D_E_L_E_T_ <> '*' AND "		
	cQueryCad += "C9_PEDIDO = C5_NUM AND "
	cQueryCad += "C9_PEDIDO = C6_NUM AND "	
	cQueryCad += "C9_PRODUTO = C6_PRODUTO AND "		
	cQueryCad += "C9_PRODUTO = B1_COD AND "			
	cQueryCad += "C9_FILIAL = '"+xFilial("SC9")+"' AND "
	cQueryCad += "C5_FILIAL = '"+xFilial("SC5")+"' AND "
	cQueryCad += "C6_FILIAL = '"+xFilial("SC6")+"' AND "		
	cQueryCad += "B1_FILIAL = '"+xFilial("SB1")+"' AND "			
	cQueryCad += "C9_BLEST = '' AND "
	If _nTipoPar = 1
   	   cQueryCad +=	"C9_BLCONF = '' AND "
   	   cQueryCad +=	"C9_BLEST  = '' AND "   	   
   	   cQueryCad +=	"C9_BLCRED = '' AND "   	      	   
   	   cQueryCad +=	"C9_BLPRE  <> '' "   	      	   
   	Else
   	   cQueryCad +=	"C9_BLCONF = 'OK' "
   	Endif      	   
    If _nX = 2
  	   cQueryCad += "ORDER BY C9_PEDIDO, C9_ITEM, C9_SEQUEN"
  	Endif   

	TCQUERY cQueryCad NEW ALIAS "CAD"
	If _nX = 1
	   _nCount := CAD->TOTAL
	   DbCloseArea()
	Endif
Next	

TcSetField("CAD","C9_DATALIB","D")
DbSelectArea("CAD")                  

ProcRegua(_nCount)

While CAD->(!EOF())
	IncProc()
	RecLock("TC9",.T.)
    For _nX := 1 To Len(aFields)
        If aFields[_nX,1] <> 'C9_OK' 
           If aFields[_nX,2] = 'C'
              _cX := 'TC9->'+aFields[_nX,1]+' := Alltrim(CAD->'+aFields[_nX,1]+')'
           Else
              _cX := 'TC9->'+aFields[_nX,1]+' := CAD->'+aFields[_nX,1]           
           Endif   
           _cX := &_cX           
        Endif   
    Next
    TC9->C9_OK := ThisMark()
	MsUnLock()
	CAD->(DBSkip())
End  
DbSelectArea("CAD")                  
DbCloseArea()
DbSelectArea("TC9")                  
DbGoTop()

_cIndex:=Criatrab(Nil,.F.)
_cChave:="C9_PEDIDO+C9_ITEM+C9_SEQUEN"
IndRegua("TC9",_cIndex,_cChave,,,STR0027) //"Ordenando registros selecionados..."
DbSetIndex(_cIndex+ordbagext())

SysRefresh()
Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscaPed  บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Static Function BuscaPed(_cPed)

Private oLocal
Private _cVolume := Space(3)
Private _nPesol  := 0
Private _nPbruto := 0
Private _nCubagem:= 0
Private _cPedido := If(_cPed=nil,Space(6),_cPed)

DbSelectArea('SC5')
DbSetOrder(1)
If DbSeek(xFilial('SC5')+_cPedido)
   _cVolume := Str(SC5->C5_VOLUME1,3)
   _nPesol  := SC5->C5_PESOL
   _nPbruto := SC5->C5_PBRUTO
   _nCubagem:= SC5->C5_CUBAGEM
   DEFINE MSDIALOG oLocal FROM 63,181 TO 220,390 TITLE STR0028+_cPedido PIXEL //"Pedido:"
   @ 003,005 TO 060,105
   @ 013,007 SAY STR0029 SIZE  60, 7    //"Informe a Qtde:"
   @ 012,055 GET _cVolume SIZE  39, 9 
   @ 023,007 SAY STR0030 SIZE  60, 7    //"Peso Liquido:"
   @ 022,055 GET _nPesol PICTURE "@E 999,999.99" SIZE  39, 9 
   @ 033,007 SAY STR0031 SIZE  60, 7    //"Peso Bruto:"
   @ 032,055 GET _nPbruto PICTURE "@E 999,999.99" SIZE  39, 9 
   @ 043,007 SAY STR0032 SIZE  60, 7    //"Cubagem   :"
   @ 042,055 GET _nCubagem PICTURE "@E 999,999.99" SIZE  39, 9 
   DEFINE SBUTTON FROM 065,010 TYPE 1 ACTION {||Grava(),Close(oLocal)} ENABLE OF oLocal
   DEFINE SBUTTON FROM 065,040 TYPE 2 ACTION Close(oLocal) ENABLE OF oLocal
   ACTIVATE MSDIALOG oLocal CENTER
ElseIf Empty(_cPedido)
   DEFINE MSDIALOG oLocal FROM 63,181 TO 240,390 TITLE STR0033 PIXEL //"Altera Volume"
   @ 003,005 TO 070,105
   @ 013,007 SAY STR0034 SIZE  60, 7 //"Informe o Pedido:"
   @ 012,055 GET _cPedido SIZE  29, 9 Valid(BuscaPed2(_cPedido))
   @ 023,007 SAY STR0029 SIZE  60, 7    //"Informe a Qtde:"
   @ 022,055 GET _cVolume SIZE  39, 9 
   @ 033,007 SAY STR0030 SIZE  60, 7    //"Peso Liquido:"
   @ 032,055 GET _nPesol PICTURE "@E 999,999.99" SIZE  39, 9 
   @ 043,007 SAY STR0031 SIZE  60, 7    //"Peso Bruto:"
   @ 042,055 GET _nPbruto PICTURE "@E 999,999.99" SIZE  39, 9 
   @ 053,007 SAY STR0032 SIZE  60, 7    //"Cubagem   :"
   @ 052,055 GET _nCubagem PICTURE "@E 999,999.99" SIZE  39, 9 
   DEFINE SBUTTON FROM 075,010 TYPE 1 ACTION {||Grava(),Close(oLocal)} ENABLE OF oLocal
   DEFINE SBUTTON FROM 075,040 TYPE 2 ACTION Close(oLocal) ENABLE OF oLocal
   ACTIVATE MSDIALOG oLocal CENTER
Endif   

If ExistBlock("TESTA03ETQ")
	ExecBlock("TESTA03ETQ")
Else
	If (!Empty(SC5->C5_REQCLI) .Or. !Empty(SC5->C5_NOMEREQ) .Or. !Empty(SC5->C5_ENDENT)).and.(val(_cVolume)+_nPesol+_nPbruto) >0 .And. GetMv('MV_IMPETIC')='S'
	   T_TESTR02(_cPedido,Val(_cVolume))
	Endif   
EndIf
	
Return	.T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscaPed2 บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/     

Static Function BuscaPed2(_cPedido)
DbSelectArea("SC5")
DbSetOrder(1)
If !DbSeek(xFilial('SC5')+_cPedido)
   MsgStop(STR0035) //'Pedido nao encontrado'
   Return(.F.) 
Endif
_cVolume := Str(SC5->C5_VOLUME1,3)
_nPesol  := SC5->C5_PESOL
_nPbruto := SC5->C5_PBRUTO
_nCubagem:= SC5->C5_CUBAGEM
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrava     บAutor  ณMicrosiga           บ Data ณ  08/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Grava()
If (Val(_cVolume)+_nPesol+_nPbruto) >0
   DbSelectArea("SC5")
   Reclock("SC5",.F.)
   SC5->C5_VOLUME1 := Val(_cVolume)
   SC5->C5_PESOL   := _nPesol
   SC5->C5_PBRUTO  := _nPbruto
   SC5->C5_CUBAGEM := _nCubagem
   Msunlock()
EndIf
Return(.T.)