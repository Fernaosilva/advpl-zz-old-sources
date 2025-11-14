#include "Rwmake.ch"
#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT51  ³AUTOR: ³Marion                  DATA: ³ 20/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio Perdas na Operacao                               ³±±
±±³          ³ Deposito Fechado                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Deposito Fechado                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function ALUFAT51()

Local _cQuery := '', _cQuery2 := '' , _cQuery3 := '' 
Local _aTable := {}
Local _nPet   := 1
Local _nBusca  := 0

Private _dRefi, _dReff, _atarget, _aSource, _oSource, _oTarget, _nSource, _nTarget, _nGraf, _nTpRel, _aDados, _aDadosb, _aDadosc, _nTpSA
Private _nConsumo := 0
Private _nSucProcesso := 0

U_ALUFAT11(.F.)
SelPar()

_cQuery  := ''
_cQuery2 := ''
_cQuery3 := ''

//Monta arquivo de trabalho com os motivos de sucata existentes no periodo        
_cQuery := " SELECT PB6_MOTSUC MOTIVO,"
_cQuery += "        Count(PB6_MOTSUC) QTD,"
_cQuery += "       (SELECT X5_DESCRI FROM " + RetSqlName("SX5") + " WHERE X5_TABELA = 'ZD' AND X5_CHAVE = PB6_MOTSUC AND X5_FILIAL = '" + xFilial("SX5") + "' AND D_E_L_E_T_ = ' ') DESCRI"
_cQuery += " FROM " + RetSqlName("PB6")
_cQuery += " WHERE PB6_FILIAL = '" + xFilial("PB6") + "'"
_cQuery += " AND   PB6_TIPOMV = 'SUC'"
_cQuery += " AND   PB6_DATA >= '" + Dtos(_dRefi) + "'"
_cQuery += " AND   PB6_DATA <= '" + Dtos(_dReff) + "'"
_cQuery += " AND   PB6_MOTSUC IN('" + MV_PAR09 + "','" + MV_PAR10 + "','" + MV_PAR11 + "')"
_cQuery += " AND   D_E_L_E_T_ = ' '"
_cQuery += " GROUP BY PB6_MOTSUC"
_cQuery += " UNION ALL"
_cQuery += " SELECT PBC_A_MOTS MOTIVO,"
_cQuery += "      Count(PBC_A_MOTS) QTD,"
_cQuery += "      (SELECT X5_DESCRI FROM " + RetSqlName("SX5") + " WHERE X5_TABELA = 'ZD' AND X5_CHAVE = PBC_A_MOTS AND X5_FILIAL = '" + xFilial("SX5") + "' AND D_E_L_E_T_ = ' ') DESCRI"
_cQuery += " FROM " + RetSqlName("PBC")
_cQuery += " WHERE PBC_FILIAL = '" + xFilial("PBC") + "'"
_cQuery += " AND   PBC_A_DATA >= '" + Dtos(_dRefi) + "'"
_cQuery += " AND   PBC_A_DATA <= '" + Dtos(_dReff) + "'"
_cQuery += " AND D_E_L_E_T_ = ' '
_cQuery += " GROUP BY PBC_A_MOTS"
_cQuery += " ORDER BY MOTIVO"
_cQuery := ChangeQuery( _cQuery )
memowrite("ALUFAT51_01.SQL",_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRB1", .F., .F. )

//Monta arquivo de trabalho com as quantidades/motivos de sucata existentes no periodo        
_cQuery2 := " SELECT PB6_DATA DATA,"
_cQuery2 += "        PB6_MOTSUC MOTIVO,"
_cQuery2 += "        Sum(PB6_QUANT) QTD,"
_cQuery2 += "       (SELECT X5_DESCRI FROM " + RetSqlName("SX5") + " WHERE X5_TABELA = 'ZD' AND X5_CHAVE = PB6_MOTSUC AND X5_FILIAL = '" + xFilial("SX5") + "' AND D_E_L_E_T_ = ' ') DESCRI"
_cQuery2 += " FROM " + RetSqlName("PB6")
_cQuery2 += " WHERE PB6_FILIAL = '" + xFilial("PB6") + "'"
_cQuery2 += " AND   PB6_TIPOMV = 'SUC'"
_cQuery2 += " AND   PB6_DATA >= '" + Dtos(_dRefi) + "'"
_cQuery2 += " AND   PB6_DATA <= '" + Dtos(_dReff) + "'"
_cQuery2 += " AND   PB6_MOTSUC IN('" + MV_PAR09 + "','" + MV_PAR10 + "','" + MV_PAR11 + "')"
_cQuery2 += " AND   D_E_L_E_T_ = ' '"
_cQuery2 += " GROUP BY PB6_DATA,PB6_MOTSUC"
_cQuery2 += " UNION ALL"
_cQuery2 += " SELECT PBC_A_DATA DATA,"
_cQuery2 += "        PBC_A_MOTS MOTIVO,"
_cQuery2 += "        Sum(PBC_A_QTDS) QTD,"
_cQuery2 += "      (SELECT X5_DESCRI FROM " + RetSqlName("SX5") + " WHERE X5_TABELA = 'ZD' AND X5_CHAVE = PBC_A_MOTS AND X5_FILIAL = '" + xFilial("SX5") + "' AND D_E_L_E_T_ = ' ') DESCRI"
_cQuery2 += " FROM " + RetSqlName("PBC")
_cQuery2 += " WHERE PBC_FILIAL = '" + xFilial("PBC") + "'"
_cQuery2 += " AND   PBC_A_DATA >= '" + Dtos(_dRefi) + "'"
_cQuery2 += " AND   PBC_A_DATA <= '" + Dtos(_dReff) + "'"
_cQuery2 += " AND D_E_L_E_T_ = ' '
_cQuery2 += " GROUP BY PBC_A_DATA,PBC_A_MOTS"
_cQuery2 += " ORDER BY DATA,MOTIVO"
_cQuery2 := ChangeQuery( _cQuery2 )
memowrite("ALUFAT51_02.SQL",_cQuery2)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery2), "TRB2", .F., .F. )

ImpDados()   
   
TRB1->(DbCloseArea())
TRB2->(DbCloseArea())

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³SELPAR    ³AUTOR  ³Marion                 ³DATA: ³ 20/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Selecao Parametros                                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Deposito Fechado                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function SelPar()
_dRefi   := ctod('  /  /  ')
_dReff   := ctod('  /  /  ')  
DEFINE MSDIALOG _oCrwAging TITLE " Relatorio Perdas na Operacao " From 105,074 to 304,716 PIXEL
@ 015,010 SAY " Esta rotina gera informacoes, para o Relatorio de perdas na operacao " Of _oCrwAging PIXEL
@ 025,010 SAY " De acordo com os parametros informados " Of _oCrwAging PIXEL
@ 050,010 SAY " Data de Referencia " Of _oCrwAging PIXEL
@ 050,070 MSGET _dRefi Of _oCrwAging PIXEL                                                                         
@ 050,110 MSGET _dReff Of _oCrwAging PIXEL                                                                         
DEFINE SBUTTON FROM 050,193 TYPE 1 ENABLE OF _oCrwAging ACTION (_oCrwAging:End())
Activate MSDialog _oCrwAging Centered
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ImpDados()³AUTOR  ³Marion                 ³DATA: ³ 20/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Imprime Dados                                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Deposito Fechado                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function ImpDados()

If !ApOleClient( 'MsExcel' )
   MsgStop("MsExcel não instalado.") //"MsExcel não instalado."
   RETURN .F.
Else    
   _cArqTxt  := "c:\mp8obj\excel\" + Criatrab(,.f.) + ".CSV"
   _nHdl     := fCreate(_cArqTxt)
   _cLin	 := "Atualizado;" + dtoc(dDatabase) + ";" + time()
   _cLin	 += CHR(13)+CHR(10)          
   _cLin     += " Perdas na Operacao "
   _cLin	 += CHR(13)+CHR(10) 
   _cLin     += " Data;Consumo;" 
   _nColunas := 2
   _aMot     := {}
   DbSelectArea("TRB1")
   Do While !Eof()
      _cLin += ALLTRIM(TRB1->MOTIVO) + "-" + ALLTRIM(TRB1->DESCRI) + ";" 
      aadd(_aMot,{ALLTRIM(TRB1->MOTIVO)})
      _nColunas += 1
      DbSelectArea("TRB1")
      DbSkip()
   Enddo   
   _cLin += "Perdas Gerais;%;Perdas Processo;%" 
   _cLin	+= CHR(13)+CHR(10)
   fWrite(_nHdl,_cLin)
   _nVez := 1
   DbSelectArea("TRB2")
   Do While !Eof()
      If _nVez = 1
         _cData := TRB2->DATA
         _nVez := 2           
         _lPassou := .f.
         _nTotSuc := 0
         _cLin := SubStr(TRB2->DATA,7,2) + "/" + SubStr(TRB2->DATA,5,2) + "/" + SubStr(TRB2->DATA,1,4) + ";" 
         Consumo(TRB2->DATA)
         _xLin := ""
         _xLin := Replace(AllTrim(str(_nConsumo,17,3)),".",",")
         _cLin += _xLin + ";"
      Endif   
      If _cData = TRB2->DATA
         _nTotSuc += TRB2->QTD
         For _ni := 1 to Len(_aMot)
            If ALLTRIM(TRB2->MOTIVO) = _aMot[_ni][1]
               _xLin := ""
               _xLin	:= Replace(AllTrim(str(TRB2->QTD,17,3)),".",",")
               _cLin	+= _xLin + ";"
               _lPassou := .t.
               DbSelectArea("TRB2")
               DbSkip()
               Exit
            Else
               If _lPassou 
                  If ALLTRIM(TRB2->MOTIVO) < _aMot[_ni][1] 
                     _cLin	+= "0,000;"               
                   Endif
               Else    
                   _cLin	+= "0,000;"                                  
               Endif    
            Endif
         Next
      Else 
         For _ni2 := _ni to (_nColunas-3)
             _cLin	+= "0,000;"                              
         Next   
         _xLin := ""
         _xLin	:= Replace(AllTrim(str(_nTotSuc,17,3)),".",",") //Total Sucata
         _cLin	+= _xLin + ";"
         _xLin := ""
         _xLin	:= Replace(AllTrim(str((_nTotSuc/_nConsumo)*100,17,3)),".",",") //% Sucata X Consumo
         _cLin	+= _xLin + ";"
         Suc_processo(_cData)
         _xLin := ""
         _xLin	:= Replace(AllTrim(str(_nTotSuc-_nSucProcesso,17,3)),".",",") //Total Sucata Processo
         _cLin	+= _xLin + ";"
         _xLin := ""
         _xLin	:= Replace(AllTrim(str(((_nTotSuc-_nSucProcesso)/_nConsumo)*100,17,3)),".",",") //% Sucata Processo X Consumo
         _cLin	+= _xLin + ";"
         _cLin	+= CHR(13)+CHR(10)
         fWrite(_nHdl,_cLin)
         _nVez := 1
         DbSelectArea("TRB2")
         Loop
      Endif 
   Enddo   
   For _ni2 := _ni to (_nColunas-3)
       _cLin	+= "0,000;"                              
   Next   
   _xLin := ""
   _xLin	:= Replace(AllTrim(str(_nTotSuc,17,3)),".",",") //Total Sucata
   _cLin	+= _xLin + ";"
   _xLin := ""
   _xLin	:= Replace(AllTrim(str((_nTotSuc/_nConsumo)*100,17,3)),".",",") //% Sucata X Consumo
   _cLin	+= _xLin + ";"
   Suc_processo(_cData)
   _xLin := ""
   _xLin	:= Replace(AllTrim(str(_nTotSuc-_nSucProcesso,17,3)),".",",") //Total Sucata Processo
   _cLin	+= _xLin + ";"
   _xLin := ""
   _xLin	:= Replace(AllTrim(str(((_nTotSuc-_nSucProcesso)/_nConsumo)*100,17,3)),".",",") //% Sucata Processo X Consumo
   _cLin	+= _xLin + ";"
   _cLin	+= CHR(13)+CHR(10)
   fWrite(_nHdl,_cLin)

   fClose(_nHdl)
   oExcelApp:= MsExcel():New()
   oExcelApp:WorkBooks:Open( _cArqTxt )
   oExcelApp:SetVisible(.T.)
   oExcelApp:Destroy()
EndIf
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Consumo() ³AUTOR  ³Marion                 ³DATA: ³ 20/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Calcula consumo diario de latas.                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Deposito Fechado                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function Consumo(_cData2)
Local _cQuery3:= ""
_nConsumo := 0
_cQuery3 := " SELECT PB8_DTAPUR DATA,"
_cQuery3 += "        Sum(PB8_QTDCON) QTDCON"
_cQuery3 += " FROM " + RetSqlName("PB8")
_cQuery3 += " WHERE PB8_FILIAL = '" + xFilial("PB8") + "'"
_cQuery3 += " AND   PB8_DTAPUR = '" + _cData2 + "'"
_cQuery3 += " AND   D_E_L_E_T_ = ' '"
_cQuery3 += " GROUP BY PB8_DTAPUR"
_cQuery3 := ChangeQuery( _cQuery3 )
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery3), "TRB3", .F., .F. )
DbSelectArea("TRB3")
Do While !Eof()
   _nConsumo := TRB3->QTDCON
   DbSelectArea("TRB3")
   DbSkip()
Enddo
TRB3->(DbCloseArea())   
Return(_nConsumo) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Suc_Processo() ³AUTOR  ³Marion                 ³DATA: ³ 20/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Calcula Sucata Processo.                                        ³±±
±±³          ³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 	                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Deposito Fechado                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function Suc_Processo(_cData2)
Local _cQuery4:= ""
_nSucProcesso := 0
_cQuery4 := " SELECT PB6_DATA DATA,"
_cQuery4 += "        Sum(PB6_QUANT) QTD"
_cQuery4 += " FROM " + RetSqlName("PB6")
_cQuery4 += " WHERE PB6_FILIAL = '" + xFilial("PB6") + "'"
_cQuery4 += " AND   PB6_TIPOMV = 'SUC'"
_cQuery4 += " AND   PB6_DATA = '" + _cData2 + "'"
_cQuery4 += " AND   PB6_MOTSUC IN('" + MV_PAR09 + "','" + MV_PAR10 + "','" + MV_PAR11 + "')"
_cQuery4 += " AND   D_E_L_E_T_ = ' '"
_cQuery4 += " GROUP BY PB6_DATA
_cQuery4 := ChangeQuery( _cQuery4 )
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery4), "TRB4", .F., .F. )
DbSelectArea("TRB4")
Do While !Eof()
   _nSucProcesso += TRB4->QTD
   DbSelectArea("TRB4")
   DbSkip()
Enddo
TRB4->(DbCloseArea())   
Return(_nSucProcesso)