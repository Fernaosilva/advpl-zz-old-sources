#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "Font.ch"

#xtranslate TRACO_BOLD1  => oPrn:Line( _nLi - 1 , 10 , _nLi - 1 , 3100 ) ;
; oPrn:Line( _nLi     , 10 , _nLi     , 3100 ) ;
; oPrn:Line( _nLi + 1 , 10 , _nLi + 1 , 3100 )

#xtranslate TRACO_NORMAL => oPrn:Line( _nLi     , 10 , _nLi     , 3100 )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFAT09 ³ Autor ³ Adriano Marion        ³ Data ³ 12/12/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de evolucao de precos.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaFat - Depto. Comercial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

USER FUNCTION ALUFAT09()

Private _cPerg      := "FAT009    "
Private _cQuery     := ""
Private _cAnoMesDe  := ""
Private _cAnoMesAte := ""
Private _alinhacli  := {} 
Private _aAnoMes    := {} 
Private _nOpca      := 0 
Private _lMes       := .f.
Private _lImprime := .f.
PRIVATE _nLi        := 5000 
Private _nI         := 0 
Private _nI2        := 0 
Private _nI3        := 0  
Private _nI4        := 0 
PRIVATE _nPag       := 0  
Private _nContMes   := 0 
Private _nMes       := 0 
Private _nCol       := 0 
Private _nVez       := 1
Private _aCpoTRBMES := {{ "ANOMES"  , "C" ,6 , 0}}

oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Relatorio de evolucao de precos",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 20,18  SAY "Este relatorio tem como funcao imprimir a evolucao das tabelas de preco."
@ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte("FAT009"))

bOk     := {||_nOpcA := 1, oSend(oDlg, "End")}
bCancel := {||_nOpcA := 0, oSend(oDlg, "End")}
bInit   := {|| EnchoiceBar(oDlg, bOk, bCancel) }

oSend( oDlg, "Activate",,,,.T.,,, bInit )

If _nOpca == 0
	Return
EndIf

MsAguarde({|| FilFat09() },"Aguarde","Este processamento poderá levar alguns minutos...")

Return 
             

************************
Static Function FilFat09()
************************

_cAnoMesDe  := Str(Year(MV_PAR01),4)+Strzero(Month(MV_PAR01),2)
_cAnoMesAte := Str(Year(MV_PAR02),4)+Strzero(Month(MV_PAR02),2)

//TR1-Clientes
_cQuery  := "SELECT ZR_CLIENTE,ZR_LOJACLI FROM " + RetSqlName("SZR") 
_cQuery  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
_cQuery  += " AND   SUBSTR(ZR_DATADE,1,6) >= '" + _cAnoMesDe  + "'"
_cQuery  += " AND   SUBSTR(ZR_DATADE,1,6) <= '" + _cAnoMesAte + "'"
_cQuery  += " AND   ZR_CODTAB  >= '" + MV_PAR03 + "'"
_cQuery  += " AND   ZR_CODTAB  <= '" + MV_PAR04 + "'"
_cQuery  += " AND   ZR_CLIENTE >= '" + MV_PAR05 + "'"
_cQuery  += " AND   ZR_LOJACLI >= '" + MV_PAR06 + "'"
_cQuery  += " AND   ZR_CLIENTE <= '" + MV_PAR07 + "'"
_cQuery  += " AND   ZR_LOJACLI <= '" + MV_PAR08 + "'"
_cQuery  += " AND   D_E_L_E_T_ = ' '"
_cQuery  += " GROUP BY ZR_CLIENTE,ZR_LOJACLI"
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TR1", .F., .F. )

//TR2-Meses
_cQuery  := "SELECT SUBSTR(ZR_DATADE,1,6) ANOMES FROM " + RetSqlName("SZR") 
_cQuery  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
_cQuery  += " AND   SUBSTR(ZR_DATADE,1,6) >= '" + _cAnoMesDe  + "'"
_cQuery  += " AND   SUBSTR(ZR_DATADE,1,6) <= '" + _cAnoMesAte + "'"
_cQuery  += " AND   ZR_CODTAB  >= '" + MV_PAR03 + "'"
_cQuery  += " AND   ZR_CODTAB  <= '" + MV_PAR04 + "'"
_cQuery  += " AND   ZR_CLIENTE >= '" + MV_PAR05 + "'"
_cQuery  += " AND   ZR_LOJACLI >= '" + MV_PAR06 + "'"
_cQuery  += " AND   ZR_CLIENTE <= '" + MV_PAR07 + "'"
_cQuery  += " AND   ZR_LOJACLI <= '" + MV_PAR08 + "'"
_cQuery  += " AND   D_E_L_E_T_ = ' '"
_cQuery  += " GROUP BY SUBSTR(ZR_DATADE,1,6)"
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TR2", .F., .F. )
_cTabAux := CriaTrab(_aCpoTRBMES, .T.)
dbUseArea(.T.,,_cTabAux,"TRBMES",.F.)
DbSelectArea("TR2")
DbGoTop()
Do While !Eof()
   Reclock("TRBMES",.T.)
   ANOMES := TR2->ANOMES
   MsUnlock()
   DbSelectArea("TR2")
   DbSkip()
Enddo   
   
//TR3-Tudo
_cQuery  := "SELECT * FROM " + RetSqlName("SZR") 
_cQuery  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
_cQuery  += " AND   SUBSTR(ZR_DATADE,1,6) >= '" + _cAnoMesDe  + "'"
_cQuery  += " AND   SUBSTR(ZR_DATADE,1,6) <= '" + _cAnoMesAte + "'"
_cQuery  += " AND   ZR_CODTAB  >= '" + MV_PAR03 + "'"
_cQuery  += " AND   ZR_CODTAB  <= '" + MV_PAR04 + "'"
_cQuery  += " AND   ZR_CLIENTE >= '" + MV_PAR05 + "'"
_cQuery  += " AND   ZR_LOJACLI >= '" + MV_PAR06 + "'"
_cQuery  += " AND   ZR_CLIENTE <= '" + MV_PAR07 + "'"
_cQuery  += " AND   ZR_LOJACLI <= '" + MV_PAR08 + "'"
_cQuery  += " AND   D_E_L_E_T_ = ' '"
_cQuery  += " ORDER BY ZR_DATADE"
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TR3", .F., .F. )

DbSelectArea("TRBMES")
DbGoTop()
Do While !Eof()
   _nContMes += 1
   DbSelectArea("TRBMES")   
   DbSkip()
Enddo                             

If Mod(_nContMes,3) <> 0
   For i:= Mod(_nContMes,3) to 2
      DbSelectArea("TRBMES")
      RecLock("TRBMES",.t.)
      TRBMES->ANOMES := "000000"
      MsUnlock()
   Next   
Endif   

_nContMes := 0
DbSelectArea("TRBMES")
DbGoTop()
Do While !Eof()
   _nContMes += 1
   aadd(_aAnoMes,{TRBMES->ANOMES})
   DbSelectArea("TRBMES")   
   DbSkip()
Enddo                             

//Carrega array com os dados dos clientes/tabelas de preco
DbSelectArea("TR1")
DbGoTop()
Do While !Eof()                                                    
   aadd(_alinhacli,{TR1->ZR_CLIENTE,TR1->ZR_LOJACLI})    //Pos. 1 - Cod. Cliente  Pos. 2 - Loja
   _nI += 1

   DbSelectArea("TRBMES")
   DbGoTop()
   Do While !Eof()                                                    
      _lMes := .f.

      DbSelectArea("TR3")
      DbGoTop()
      Do While !Eof()

         If TR1->ZR_CLIENTE == TR3->ZR_CLIENTE .and.;
            TR1->ZR_LOJACLI == TR3->ZR_LOJACLI .and.;
            TRBMES->ANOMES == SubStr(TR3->ZR_DATADE,1,6)

            aadd(_alinhacli[_nI],TRBMES->ANOMES)      //Pos. 3/10/17/+7... - ANOMES
            aadd(_alinhacli[_nI],TR3->ZR_PR_CERV)  //Pos. 4/11/18/+7... - Cerveja
            aadd(_alinhacli[_nI],TR3->ZR_PR_REFR)  //Pos. 5/12/19/+7... - Refri
            aadd(_alinhacli[_nI],TR3->ZR_PR_OUTR)  //Pos. 6/13/20/+7... - Suco/Cha
            aadd(_alinhacli[_nI],TR3->ZR_PR_TAMP)  //Pos. 7/14/21/+7... - Tampa tradicional
            aadd(_alinhacli[_nI],TR3->ZR_PR_TAM1)  //Pos. 8/15/22/+7... - Tampa colorida
            aadd(_alinhacli[_nI],TR3->ZR_PR_TAM2)  //Pos. 9/16/23/+7... - Tampa promocional
            _lMes := .t.
               
         Endif
         DbSelectArea("TR3")
         DbSkip()

      Enddo

      If !_lMes
         aadd(_alinhacli[_nI],TRBMES->ANOMES)
         aadd(_alinhacli[_nI],0)
         aadd(_alinhacli[_nI],0)
         aadd(_alinhacli[_nI],0)
         aadd(_alinhacli[_nI],0)
         aadd(_alinhacli[_nI],0)
         aadd(_alinhacli[_nI],0)
      Endif

      DbSelectArea("TRBMES")
      DbSkip()

   Enddo

   DbSelectArea("TR1")
   DbSkip()

Enddo

//Impressao

oPrn:= TMSPrinter():New("Relatorio de Evolucao de Precos - " + SM0->M0_NOME)
oPrn:SetLandscape()         //SetPorTrait - SetLandscape()
oPrn:Setup()
oFont1    := TFont():New("Arial"      ,9,05,.F.,.T.,5,.T.,5,.T.,.F.)
oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
oFont3    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
oFont4    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
   
_nI3 := 0

For _nMes := 1 to _nContMes/3

   If _nVez == 1
      _nI3 := 0
      _nVez := 2
   Else
      _nI3 += 21
   Endif   
    
   oPrn:EndPage()
   impcabec()
   _nLi += 50
     
   For _nI := 1 to Len(_alinhacli) 

      DbSelectArea("SA1")
      DbSetOrder(1)
      DbSeek(xFilial("SA1") + _alinhacli[_nI][1] + _alinhacli[_nI][2]) 

      If _nLi > 2000
         oPrn:EndPage()
         impcabec()
         _nLi += 50
      Endif   

      oPrn:Box(_nLi , 0007, _nLi+150, 0368)
      oPrn:Box(_nLi , 0368, _nLi+150, 1292)
      oPrn:Box(_nLi , 1292, _nLi+150, 2230)
      oPrn:Box(_nLi , 2230, _nLi+150, 3150)

      oPrn:Say( _nLi , 0010 , Substr(SA1->A1_NREDUZ,1,14)                             , oFont4 ) 
    
      //Imprime Tampas
      If _alinhacli[_nI][_nI3+4] == 0 .and. _alinhacli[_nI][_nI3+5] == 0 .and. _alinhacli[_nI][_nI3+6] == 0 .and. ;
        (_alinhacli[_nI][_nI3+7] <> 0 .or.  _alinhacli[_nI][_nI3+8] <> 0 .or.  _alinhacli[_nI][_nI3+9] <> 0)    //Tampas
         _nCol := 370         
         _nI2 := 6 + _nI3
         For i:= 1 to _nContMes
            If i > 3
               Exit
            Endif   
            If i == 1 
               oPrn:Say( _nLi , 0250 , 'ends      '                                           , oFont4 ) 
            Endif   
            oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")      , oFont4 ) 
            _nCol += 130
            oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+1] , "@E 999.9999")    , oFont4 )       
            _nCol += 200
            oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+2] , "@E 999.9999")    , oFont4 ) 
            _nCol += 200
            oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+3] , "@E 999.9999")    , oFont4 ) 
            _nCol += 200
            oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2]+_alinhacli[_nI][_nI2+1] , "@E 999.9999")    , oFont4 ) 
            _nCol += 200
            _nI2 += 7             
         Next 
         _nLi += 150      
      
      Else    

         //Imprime Cerveja
         _nCol := 370
         _nI2  := 4 + _nI3
         For i:= 1 to _nContMes
            If i > 3
               Exit
            Endif   
            If i == 1 
               oPrn:Say( _nLi , 0250 , 'beer'                                               , oFont4 ) 
            Endif   
            If _alinhacli[_nI][_nI2] <> 0
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")      , oFont4 ) 
               _nCol += 130         
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+3] , "@E 999.9999")    , oFont4 )       
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+4] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+5] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2]+_alinhacli[_nI][_nI2+3] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
            Else
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")      , oFont4 ) 
               _nCol += 130         
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 )       
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200            
            Endif
            _nI2  += 7       
         Next   
         _nLi += 50    
      
         //Imprime Refri
         _nI2 := 5 + _nI3
         _nCol := 370         
         For i:= 1 to _nContMes
            If i > 3
               Exit
            Endif   
            If i == 1 
               oPrn:Say( _nLi , 0250 , 'soft drink'                                         , oFont4 ) 
            Endif   
            If _alinhacli[_nI][_nI2] <> 0
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")      , oFont4 ) 
               _nCol += 130
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+2] , "@E 999.9999")    , oFont4 )       
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+3] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+4] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2]+_alinhacli[_nI][_nI2+2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
            Else
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")      , oFont4 ) 
               _nCol += 130
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 )       
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200            
            Endif
            _nI2 += 7
         Next 
         _nLi += 50      
      
         //Imprime Suco/Cha
         _nI2 := 6 + _nI3
         _nCol := 370         
         For i:= 1 to _nContMes
            If i > 3
               Exit
            Endif   
            If i == 1 
               oPrn:Say( _nLi , 0250 , 'juice/tea'                                            , oFont4 ) 
            Endif   
            If _alinhacli[_nI][_nI2] <> 0
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")      , oFont4 ) 
               _nCol += 130
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+1] , "@E 999.9999")    , oFont4 )       
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2+3] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2]+_alinhacli[_nI][_nI2+1] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
            Else   
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 130
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 )       
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
               oPrn:Say( _nLi , _nCol , Transform(_alinhacli[_nI][_nI2] , "@E 999.9999")    , oFont4 ) 
               _nCol += 200
            Endif   
            _nI2 += 7
         Next 
         _nLi += 50    
      
      Endif
      
   Next
   
Next   
   
oPrn:EndPage()
oPrn:Preview()
oFont1:End()
oFont2:End()
oFont3:End() 
oFont4:End()

DbSelectArea("TR1")
DbCloseArea()
DbSelectArea("TR2")
DbCloseArea()     
DbSelectArea("TR3")
DbCloseArea()
DbSelectArea("TRBMES")
DbCloseArea()     

Return
                         


***********************
Static Function ImpCabec()
***********************
oPrn:StartPage()
_nPag   += 1
_nli  := 10

oPrn:SayBitmap(_nli ,010, "LGRL99.BMP" , 250, 50)
oPrn:Say( _nli , 650  , "RELATORIO DE EVOLUCAO DE PRECOS - " + SM0->M0_NOME  , oFont2 )
oPrn:Say( _nli , 2900 , "PAG........:"                                       , oFont4 )
oPrn:Say( _nli , 3050 , STRZERO(_nPag,3)                                    , oFont4 )
_nli += 70
oPrn:Say( _nli , 010  , "CROWN/ALUFAT09"                                     , oFont4 )
oPrn:Say( _nli , 0950 , "De: "+ SubStr(_cAnoMesDe,5,2) + "/" + SubStr(_cAnoMesDe,1,4) + " Ate: " + SubStr(_cAnoMesAte,5,2) + "/" + SubStr(_cAnoMesAte,1,4)  , oFont3 )
oPrn:Say( _nli , 2900 , "Emissao: "+DTOC(dDataBase)                    , oFont4 )
_nLi += 70

oPrn:Box(0150 , 0007, 0340, 0368) 
oPrn:Box(0150 , 0368, 0340, 1292)
oPrn:Box(0150 , 1292, 0340, 2230)
oPrn:Box(0150 , 2230, 0340, 3150)

_nI4 := _nMes * 3
oPrn:Say( _nli , 0370 , SubStr(_aAnoMes[_nI4-2][1],5,2) + "/" + SubStr(_aAnoMes[_nI4-2][1],1,4)  , oFont4 )
oPrn:Say( _nli , 1300 , SubStr(_aAnoMes[_nI4-1][1],5,2) + "/" + SubStr(_aAnoMes[_nI4-1][1],1,4)  , oFont4 )
oPrn:Say( _nli , 2250 , SubStr(_aAnoMes[_nI4][1],5,2) + "/" + SubStr(_aAnoMes[_nI4][1],1,4)  , oFont4 )
_nli += 35

oPrn:Say( _nli , 0370 , "Net Price US$"                     , oFont4 )
oPrn:Say( _nli , 1300 , "Net Price US$"                     , oFont4 )
oPrn:Say( _nli , 2250 , "Net Price US$"                     , oFont4 )
_nli += 35
oPrn:Say( _nLi , 0010 , "Customer"                          , oFont4 )
oPrn:Say( _nLi , 0370 , "Lata 350mL"                        , oFont4 )
oPrn:Say( _nLi , 0510 , "Tampa LOE202"                 , oFont4 )
oPrn:Say( _nLi , 0700 , "Tampa LOE202"                , oFont4 )
oPrn:Say( _nLi , 0900 , "Tampa LOE202"                , oFont4 )
oPrn:Say( _nLi , 1100 , "Connjunto"                    , oFont4 )

oPrn:Say( _nLi , 1300 , "Lata 350mL"                        , oFont4 )
oPrn:Say( _nLi , 1450 , "Tampa LOE202"                 , oFont4 )
oPrn:Say( _nLi , 1650 , "Tampa LOE202"                , oFont4 )
oPrn:Say( _nLi , 1850 , "Tampa LOE202"                , oFont4 )
oPrn:Say( _nLi , 2050 , "Connjunto"                    , oFont4 )

oPrn:Say( _nLi , 2250 , "Lata 350mL"                        , oFont4 )
oPrn:Say( _nLi , 2400 , "Tampa LOE202"                 , oFont4 )
oPrn:Say( _nLi , 2600 , "Tampa LOE202"                , oFont4 )
oPrn:Say( _nLi , 2800 , "Tampa LOE202"                , oFont4 )
oPrn:Say( _nLi , 3000 , "Connjunto"                    , oFont4 )
_nli += 35

oPrn:Say( _nLi , 0510 , "tradicional"                 , oFont4 )
oPrn:Say( _nLi , 0700 , "colorida"                    , oFont4 )
oPrn:Say( _nLi , 0900 , "promocional"                , oFont4 )
oPrn:Say( _nLi , 1100 , "tradicional"                    , oFont4 )

oPrn:Say( _nLi , 1450 , "tradicional"                 , oFont4 )
oPrn:Say( _nLi , 1650 , "colorida"                , oFont4 )
oPrn:Say( _nLi , 1850 , "promocional"                , oFont4 )
oPrn:Say( _nLi , 2050 , "tradicional"                    , oFont4 )

oPrn:Say( _nLi , 2400 , "tradicional"                 , oFont4 )
oPrn:Say( _nLi , 2600 , "colorida"                , oFont4 )
oPrn:Say( _nLi , 2800 , "promocional"                , oFont4 )
oPrn:Say( _nLi , 3000 , "tradicional"                    , oFont4 )
_nli += 35

Return