#include "rwmake.ch"     
#INCLUDE "TOPCONN.CH"
#include "Font.ch"

#xtranslate TRACO_BOLD1  => _oPrn:Line( _Linha - 1 , 10 , _Linha - 1 , 3500 ) ; //2340
; _oPrn:Line( _Linha     , 10 , _Linha     , 3500 ) ;
; _oPrn:Line( _Linha + 1 , 10 , _Linha + 1 , 3500 )

#xtranslate TRACO_NORMAL  => _oPrn:Line( _Linha     , 10 , _Linha     , 2340 )

#xtranslate TRACO_QUADRAC => _oPrn:Line( _Linha     , 1010 , _Linha      ,1060)
#xtranslate TRACO_QUADRAD => _oPrn:Line( _Linha     , 1060 , _Linha + 50 ,1060)
#xtranslate TRACO_QUADRAE => _oPrn:Line( _Linha     , 1010 , _Linha + 50 ,1010)
#xtranslate TRACO_QUADRAB => _oPrn:Line( _Linha + 50, 1010 , _Linha + 50 ,1060)
                                                                           
#xtranslate TRACO_QUADRAC1 => _oPrn:Line( _Linha     ,1300 , _Linha      ,1350)
#xtranslate TRACO_QUADRAD1 => _oPrn:Line( _Linha     ,1350 , _Linha + 50 ,1350)
#xtranslate TRACO_QUADRAE1 => _oPrn:Line( _Linha     ,1300 , _Linha + 50 ,1300)
#xtranslate TRACO_QUADRAB1 => _oPrn:Line( _Linha + 50,1300 , _Linha + 50 ,1350)

#xtranslate TRACO_QUADRAC2 => _oPrn:Line( _Linha        ,600  , _Linha       ,2400)
#xtranslate TRACO_QUADRAD2 => _oPrn:Line( _Linha        ,2400 , _Linha + 870 ,2400)
#xtranslate TRACO_QUADRAE2 => _oPrn:Line( _Linha        ,600  , _Linha + 870 , 600)
#xtranslate TRACO_QUADRAB2 => _oPrn:Line( _Linha + 870  ,600  , _Linha + 870 ,2400)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFAT73 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio e controle de Notas de Credito de Rebate         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³J.FRANCISCO ³14/02/11³CORRECAO DO HISTORICO DO TITULO CHAMADO 212483   ³±±
±±³            ³        ³informacoes cabecalho da empresa                 ³±±
±±³J.FRANCISCO ³05/04/11³Correcao do Filtro de cliente do grupo           ³±±
±±³            ³        ³e correcao da deducao dos impostos               ³±±
±±³            ³        ³Chamado 216157                                   ³±±
±±³Cristiane   ³28/03/12³Tirei a alteracao da data base para data emissao ³±±
±±³Cristiane   ³17/01/13³Chamado-258934 Criei o parametro vencimento      ³±±
±±³Cristiane   ³22/01/13³Chamado-250257 Pegar a taxa do Titulo            ³±±
±±³Cristiane   ³04/02/13³Chamado-250257 Tirei a Variavel database         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³05/06/13³ CHAMADO 271159			 		    	      ³±±
±±³Geraldo     ³        ³ Ajustes no fonte para que o rebate de retencao  ³±±
±±³ (MRC)      ³        ³de impostos seja apresentado em uma linha separa-³±±
±±³            ³        ³da dos demais rebates 							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION ALUFAT73()

Private _cPerg   := ''
Private _cTitulo   := ''
Private _dDataBaix := dDataBase
Private _dDataCred := dDataBase
Private _cMudaPar  := Space(06)

If MsgYesNo("Deseja reimprimir Relatorio ?" ,"AVISO")
   _cPerg     := "ALUFAT73A "                        
   _cTitrel   := "Este relatorio tem como funcao, a reimpressao do Relatorio de Notas de Credito de Rebate's"
Else
   _cPerg     := "ALUFAT73  "
   _cTitrel   := "Este relatorio tem como funcao, a Geracao e impressao do Relatorio de Notas de Credito de Rebate's"
EndIf

VldPerg()
_aCampos    := {}
_Linha      := 0
_nOpcA      := 0

_cMudaPar := GetMv("CE_REBNCC")

If !Pergunte(_cPerg,.T.)
   	Return(.T.)
EndIf	  

_oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Relatorio de Notas de Credito de Rebate's",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 20,18  SAY  _ctitrel
@ 30,18  SAY "        de acordo com os parametros informados  "
@ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte(_cPerg))
If Alltrim(_cPerg) =="ALUFAT73"
   @ 57,002 Say "Ultimo Nr.NCC: "   
   @ 57,040 Get _cMudaPar Valid _cMudaPar >= '000001' .and. _cMudaPar <= '999999' Size 025,2 
Endif   

_bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
_bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
_bInit   := {|| EnchoiceBar(_oDlg, _bOk, _bCancel) }

oSend( _oDlg, "Activate",,,,.T.,,, _bInit )

If _nOpcA == 0
	Return
EndIf

MsAguarde({|| FilREB04() },"Aguarde","Este processamento poderá levar alguns minutos...")

Return Nil                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FILREB04 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gerando Tabelas Auxiliares de Notas de Credito de Rebate   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FILREB04 

Local _nTamLin, _cLin, _cCpo, _oDlg, _oMark
Local _cQuery, _acpobrw,_aCampos,_aStru
Local _nOpc		:= 0
Local _lInverte	:= .f.
                                   
Private _cEol := CHR(13)+CHR(10)
Private _cMarca	:= GetMark()
Private _cdatai,_cdataf,_cCliini,_clojini,_cClifin,_clojfin,_cAss1,_cAss2,_cAss3,_cAss4,_cCreditoi,_cCreditof

If Alltrim(_cPerg) =="ALUFAT73"    // GERA E IMPRIME NOTA DE CREDITO
 
   _cdatai := dtos(MV_PAR03) 
   _cdataf := dtos(MV_PAR04)                             
   _cCliini := MV_PAR01
   _clojini := MV_PAR02
   _cCliente := ""
   
   SA1->(dbsetorder(1))
   If SA1->(dbseek(xFilial("SA1")+_cCliini+_clojini))

      If ( Select ( "TRB1" ) <> 0 )
	     dbSelectArea ("TRB1")
     	 dbCloseArea ()
      Endif
      
	  //J.FRANCISCO - 05/04/11 - Correcao do Filtro de cliente do grupo           
      If !Empty(SA1->A1_GRPCLI) // COCA COLA        
         _cQuery := "SELECT A1_COD,A1_LOJA FROM "+RetSqlName("SA1")  + _cEol
         _cQuery += " WHERE A1_FILIAL='"+xFilial("SA1")+"'" + _cEol
         _cQuery += " AND A1_GRPCLI='"+SA1->A1_GRPCLI+"' AND D_E_L_E_T_<>'*'" + _cEol
      Else
         _cnpj := substr(SA1->A1_CGC,1,8)
         _cQuery := "SELECT A1_COD,A1_LOJA FROM "+RetSqlName("SA1")  + _cEol
         _cQuery += " WHERE A1_FILIAL='"+xFilial("SA1")+"'" + _cEol
         _cQuery += " AND substr(A1_CGC,1,8)='"+_cnpj+"'" + _cEol
         _cQuery += " AND D_E_L_E_T_<>'*'" + _cEol                
      Endif  
      _cQuery  := ChangeQuery(_cQuery)
      dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRB1", .F.)                  

      dbSelectArea("TRB1")
      TRB1->(dbGoTop())
      If TRB1->(!Eof())
         _cCliente := TRB1->A1_COD
      EndIf
      
      While !TRB1->(Eof())
         _cCliente += "','"+TRB1->A1_COD
         TRB1->(dbskip())
      End        
   
   EndIf 

   _cAss1 := MV_PAR05
   _cAss2 := MV_PAR06
   _cAss3 := MV_PAR07
   _cAss4 := MV_PAR08
   _dVenc := MV_PAR11 // Cristiane  17/01/13

ElseIf Alltrim(_cPerg) =="ALUFAT73A"  // REIMPRIME NOTA DE CREDITO

   cCreditoi := MV_PAR01
   cCreditof := MV_PAR02 
   
   _cAss1 := MV_PAR03
   _cAss2 := MV_PAR04
   _cAss3 := MV_PAR05
   _cAss4 := MV_PAR06

EndIf   

_acpobrw := {}
_aCampos := {}
_aStru   := {}

// Executa a seleção dos registros
_cQuery := "SELECT E1_OK,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_NATUREZ,E1_CLIENTE," + _cEol
_cQuery += "E1_LOJA,E1_EMISSAO,E1_VENCTO,E1_VALOR,E1_MOEDA,E1_TXMOEDA,E1_HIST,PBR_A_AAMM AS REBATE1, PBR.*,E1_A_REB " + _cEol
_cQuery += "  FROM "+RetSqlName("SE1") + " SE1 " + _cEol
_cQuery += " INNER JOIN "+RetSqlName("PBR") + " PBR ON"+ _cEol
_cQuery += "   PBR_FILIAL = '"+xFilial("PB1")+"'" + _cEol
_cQuery += "   AND SubStr(PBR_A_NCC,1,3) = E1_PREFIXO" + _cEol
_cQuery += "   AND SubStr(PBR_A_NCC,4,9) = SubStr(E1_NUM,1,9)" + _cEol
_cQuery += "   AND PBR_A_CDCL = E1_CLIENTE" + _cEol
_cQuery += "   AND PBR_A_LJCL = E1_LOJA" + _cEol
_cQuery += "   AND PBR.D_E_L_E_T_<>'*'  " + _cEol
_cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"'" + _cEol
_cQuery += "   AND E1_TIPO IN ('NCC','PR')" + _cEol
_cQuery += "   AND E1_PREFIXO IN ('REB','ACC','REC')" + _cEol
If Alltrim(_cPerg) =="ALUFAT73"    // GERA E IMPRIME NOTA DE CREDITO
   _cQuery += "   AND E1_BAIXA = ' '" + _cEol
   _cQuery += "   AND E1_CLIENTE IN ('" + _cCliente+"')"+ _cEol
   _cQuery += "   AND E1_EMISSAO BETWEEN '"+_cdatai+"' AND '"+_cdataf+"'" + _cEol
   _cQuery += "   AND E1_A_REB = ' '" + _cEol
ElseIf Alltrim(_cPerg) =="ALUFAT73A"  // REIMPRIME NOTA DE CREDITO
   _cQuery += "   AND E1_A_REB BETWEEN '"+cCreditoi+"' AND '"+cCreditof+"'" + _cEol
EndIf
_cQuery += "   AND SE1.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "ORDER BY E1_FILIAL,E1_OK,E1_CLIENTE,E1_LOJA,E1_PREFIXO,E1_NUM,E1_PARCELA" + _cEol

_aCampos := {"E1_OK",;
            "E1_CLIENTE",;
            "E1_LOJA",;
            "E1_PREFIXO",;
            "E1_NUM",;
            "E1_PARCELA",;
            "E1_TIPO",;
            "E1_VALOR",;
            "E1_EMISSAO",;
            "E1_VENCTO",;
            "E1_MOEDA",;
            "E1_TXMOEDA",;
            "E1_HIST",;
            "E1_A_REB"}

For i:=1 to Len(_aCampos)
    SX3->(dbsetorder(2))
    IF SX3->(dbseek(_aCampos[i]))
       // array contendo a formatação dos campos que serão vistos na markbrowse
       aadd(_acpobrw,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE})
       // array contendo os campos que serão vistos na markbrowse
       aadd(_aStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
    endif   
Next i
Aadd(_aStru,   {"REBATE1","N",06,0})
Aadd(_acpobrw, {"REBATE1",   ,"ANO /MES ","@!"})

_aCampos := {"PBR_A_DEST",;
            "PBR_A_DESG",;
            "PBR_A_PTAP",;
            "PBR_A_PTAF",;//J.FRANCISCO  ³05/04/11³ Correcao do Filtro de cliente do grupo 
            "PBR_A_PTAR",;
            "PBR_A_AAMM",;
            "PBR_A_NUM",;
            "PBR_A_SEQ",;
            "PBR_A_VLCO",;//J.FRANCISCO  ³05/04/11³ Correcao do Filtro de cliente do grupo   
            "PBR_A_VLIP",;//J.FRANCISCO  ³05/04/11³ Correcao do Filtro de cliente do grupo   
            "PBR_A_TOTR"}

For i:=1 to Len(_aCampos)
    SX3->(dbsetorder(2))
    IF SX3->(dbseek(_aCampos[i]))
       // array contendo a formatação dos campos que serão vistos na markbrowse
       aadd(_acpobrw,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE})
       // array contendo os campos que serão vistos na markbrowse
       aadd(_aStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
    endif   
Next i

//Nome do arquivo temporario
_cArqTrab := CriaTrab(_aStru,.T.) 
dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBREB",.T.,.F.)

//Cria arquivo temporario
Processa({||SqlToTrb(_cQuery, _aStru, "TRBREB")})

//GERA E IMPRIME RELATORIO DE NOTA DE CREDITO DE REBATE
If Alltrim(_cPerg)=="ALUFAT73"

   dbSelectArea("TRBREB")
   dbgotop()

   _oDlg := MSDIALOG():Create()
   _oDlg:cName := "_oDlg"
   _oDlg:cCaption := "Selecione as Notas de Creditos"
   _oDlg:nLeft := 0
   _oDlg:nTop := 0
   _oDlg:nWidth := 728
   _oDlg:nHeight := 312
   _oDlg:lShowHint := .F.
   _oDlg:lCentered := .F.

   _oMark := MsSelect():New("TRBREB","E1_OK",,_acpobrw,@_lInverte,_cMarca,{0,0,0,0},,,_oDlg)
   _oMark:oBrowse:Refresh()
   _oMark:oBrowse:nLeft := 5
   _oMark:oBrowse:nTop := 7
   _oMark:oBrowse:nWidth := 710
   _oMark:oBrowse:nHeight := 225
   _oMark:bAval               := { || Cr02Marca(_cMarca) }
   _oMark:oBrowse:lhasMark    := .T.
   _oMark:oBrowse:lCanAllmark := .F.

   _oSbtnOk := SBUTTON():Create(_oDlg)
   _oSbtnOk:cName := "_oSbtnOk"
   _oSbtnOk:nLeft := 662
   _oSbtnOk:nTop := 245
   _oSbtnOk:nWidth := 52
   _oSbtnOk:nHeight := 22
   _oSbtnOk:lShowHint := .F.
   _oSbtnOk:lReadOnly := .F.
   _oSbtnOk:Align := 0
   _oSbtnOk:lVisibleControl := .T.
   _oSbtnOk:nType := 1
   _oSbtnOk:bAction := {|| _nOpc := 1, _oDlg:End() }

   _oSBtnSair := SBUTTON():Create(_oDlg)
   _oSBtnSair:cName := "_oSBtnSair"
   _oSBtnSair:nLeft := 604
   _oSBtnSair:nTop := 245
   _oSBtnSair:nWidth := 52
   _oSBtnSair:nHeight := 22
   _oSBtnSair:lShowHint := .F.
   _oSBtnSair:lReadOnly := .F.
   _oSBtnSair:Align := 0
   _oSBtnSair:lVisibleControl := .T.
   _oSBtnSair:nType := 2
   _oSBtnSair:bAction := {|| _oDlg:end() }

   _oDlg:lCentered := .t.
   _oDlg:bInit	:= {|| _oMark:oBrowse:Refresh() }
   _oDlg:Activate()

   If _nOpc=0
      dbSelectArea("TRBREB")
      dbCloseArea()
      Return (.t.)
   EndIf

Endif

_cE1PREB := GetMv("CE_PRFREB")
_nccreb  := GetMv("CE_REBNCC")
If _cMudaPar <> _nccreb .And. !Empty(_cMudaPar)
   _nccreb := _cMudaPar
EndIf  

MsAguarde({|| IMPALUFAT73() },"Aguarde","Gerando Relatorio e Carta de Credito...")

Return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IMPALUFAT73³AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geração da Notas de Credito de Rebate                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function IMPALUFAT73

Local _nVez     := 1
Local _nTotal   := 0
 
Private lMsErroAuto := .F.

//INICIO DA IMPRESSAO DO RELATORIO
_oPrn:= TMSPrinter():New("Relatorio de Notas de Credito de Rebate's")
_oPrn:SetPorTrait()      //SetPorTrait - SetLandscape()
_oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3    := TFont():New("Courier New",9,10,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
_oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)
_oPrn:StartPage()

IndRegua ("TRBREB",_cArqTrab,"E1_OK+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA",,,"Selecionando Registros...")

If allTRIM(_cPerg)=="ALUFAT73"
   _nVias := mv_par09
Else
   _nVias := mv_par07
Endif

For i:=1 to _nVias // Impressao DE 3 VIAS

	dbSelectArea("TRBREB")      
	dbsetorder(1)

    _nAvanca := 2600
    _aPeriodo := {}

	If Alltrim(_cPerg)=="ALUFAT73"
   		dbseek(_cmarca)
	ElseIf Alltrim(_cPerg)=="ALUFAT73A"  
   		dbgotop()
	Endif

	//Numero de registros a processar
	ProcRegua(RecCount()) 

	While TRBREB->(!Eof())

   		_E1CREB  := TRBREB->E1_A_REB
        _nVez    := 1                       
        _nTotal  := 0            
   		_E1CREB1 := ""         

   	    /* Cristiane - 22/01/2013 
        If Alltrim(_cPerg)=="ALUFAT73A"
		  	//MV_PAR10 := E1_TXMOEDA
        Endif
        */
        
   		While TRBREB->(!Eof()) .AND. TRBREB->E1_A_REB=_E1CREB  

			If TRBREB->E1_OK <> _cMarca .And. Empty(_E1CREB) 
				TRBREB->(Dbskip())
                Loop
    		Endif   
    		
	        //IMPRESSAO DO CABECALHO
       		If _nVez=1 

				//IMPRESSAO DO CABECALHO PRINCIPAL
          		REB05CAB1() 
          		_nVez := 0

       			//IMPRESSAO DA DATA
		        _oPrn:Say( _Linha , 0050 ,Alltrim(SM0->M0_CIDCOB)+", "+str(day(ddatabase),2,0)+" de "+mesextenso(ddatabase)+" de "+str(year(ddatabase),4,0),_oFont3 )
          		_Linha+=150 
                _cE1PREB1 := GETMV("CE_PRFREB")

		       // IMPRESSAO DA NUMERACAO DA NOTA DE CREDITO
        		IF Alltrim(_cPerg)=="ALUFAT73"
					_E1CREB1 := StrZero(Val(_cMudaPar)+1,6)
        		ELSE
					_E1CREB1 := TRBREB->E1_A_REB
        		ENDIF
          
          		_oPrn:Say( _Linha , 0050 ,"Nota de Credito NR. :" + _cE1PREB1 + " - " + _E1CREB1 , _oFont3 )    
         		_Linha+=100

		       //IMPRESSAO DOS DADOS DO CLIENTE
          		If Alltrim(_cPerg)=="ALUFAT73"   // GERA E IMPRIME NOTA DE CREDITO  
             		SA1->(dbsetorder(1))
             		SA1->(dbseek(xFilial("SA1")+_cCliini+_clojini))
          		Else
             		SA1->(dbsetorder(1))
             		SA1->(dbseek(xFilial("SA1")+TRBREB->E1_CLIENTE+TRBREB->E1_LOJA))
          		Endif

          		_oPrn:Say( _Linha , 0050 ,"A"       , _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,SA1->A1_NOME , _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,SA1->A1_END + if(SA1->A1_CEP<>" "," - CEP - " + SA1->A1_CEP," "), _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,SA1->A1_BAIRRO+ " - " + SA1->A1_MUN+ " - " +SA1->A1_EST , _oFont3 )                     
          		_Linha+=200
       
       			// IMPRESSAO DO INICIO DA CARTA
          		_oPrn:Say( _Linha , 0050 ,"Prezados Senhores"       , _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,"Levamos ao seu conhecimento que efetuamos o(s) seguinte(s) lançamentos(s) em sua conta"    , _oFont3 )    
          		_Linha+=150
                
                //IMPRESSAO DO CABECALHO DE DADOS
          		REB05CAB2() 

       		ElseIf _Linha > _navanca    

              	TRACO_NORMAL

             	_Linha := 3120
              	TRACO_NORMAL

				//IMPRESSAO DO CABECALHO PRINCIPAL
                REB05CAB1()
           
	           //IMPRESSAO DO CABECALHO DE DADOS
                REB05CAB2() 
		    
		    EndIf
    
			//Incrementa a regua                                                  ³
	   		IncProc() 

			//Cristiane - 22/01/2013
	   		If Alltrim(_cPerg)=="ALUFAT73A"
           		MV_PAR10 := E1_TXMOEDA
        	Endif

		    //IMPRESSAO DO QUADRO DOS REBATES
       		_oPrn:Say( _Linha , 0050 ,TRBREB->E1_PREFIXO+" "+TRBREB->E1_NUM , _oFont1 )    
       		_cRebate1 := str(TRBREB->REBATE1,6,0)
            _periodo  := ""    
    
       		SA1->(dbsetorder(1))
       		SA1->(dbseek(xFilial("SA1")+TRBREB->E1_CLIENTE+TRBREB->E1_LOJA))

          	_oPrn:Say( _Linha , 0280 ,TRBREB->PBR_A_DEST +  " - "  + TRBREB->PBR_A_DESG +  " - " + SA1->A1_NREDUZ + mesextenso(val(substr(_CREBATE1,5,2)))+"/"+substr(_CREBATE1,1,4) , _oFont1 )    
          	aadd(_aPeriodo,_cRebate1)                       
          	_periodo := _cRebate1

			//J.FRANCISCO - 05/04/11 -  Correcao do Filtro de cliente do grupo           
     		//_nVlrReal := TRBREB->PBR_A_TOTR //IIF (TRBREB->E1_TIPO == 'PR ',(TRBREB->E1_VALOR*-1),TRBREB->E1_VALOR)
      		_nVlrReal := TRBREB->PBR_A_TOTR +  ( ( ( TRBREB->PBR_A_VLIP + TRBREB->PBR_A_VLCO ) * TRBREB->PBR_A_PTAF ) /TRBREB->PBR_A_PTAR ) 

			If TRBREB->E1_MOEDA=2   

                If mv_par10<>0
       		       _ntxMoeda := mv_par10
       		    Else   
       		       _ntxMoeda := TRBREB->E1_TXMOEDA
                   If _cRebate1 = _Periodo .AND. TRBREB->PBR_A_PTAP<>0
                      _nTxMoeda := TRBREB->PBR_A_PTAP
                   EndIf               
                Endif
          		_oPrn:Say( _Linha , 1380 , Transform(_nVlrReal , "@E 999,999,999.99") , _oFont1 ) 
          		_oPrn:Say( _Linha , 1730 , Transform(_nTxMoeda , "@E 999,999.99999") , _oFont1 )
          		_nVlrReal := round(_nVlrReal*_nTxMoeda,2)

       		ElseIf TRBREB->E1_MOEDA=1

           		_nVlrDolar:= 0

				//J.FRANCISCO - 14/02/11 - CORRECAO DO HISTORICO DO TITULO CHAMADO 212483
                _nTxMoeda := 0

           		If !eof() .and. (TRBREB->PBR_A_PTAR<>0 .and. _nVlrReal<>0)
              		_nVlrdolar := round(_nVlrReal/TRBREB->PBR_A_PTAR,2)      
              		_oPrn:Say( _Linha , 1380 , Transform(_nVlrdolar    , "@E 999,999,999.99") , _oFont1 ) 
              		_oPrn:Say( _Linha , 1730 , Transform(TRBREB->PBR_A_PTAR , "@E 999,999.99999") , _oFont1 )
           		EndIf

       		EndIf                     
       
       		_oPrn:Say( _Linha , 2180 , Transform(_nVlrReal , "@E 999,999,999.99") , _oFont1 )
       		_Linha  += 50
       		_nTotal += _nVlrReal

	   		dbSelectArea("TRBREB")
	   		TRBREB->(dbSkip())
	   		
   		End

		//IMPRESSAO DOS DADOS FINAIS DA CARTA
   		If _nTotal <> 0
  
      		If _Linha > 2250
         		TRACO_NORMAL
         		_Linha := 3120
         		TRACO_NORMAL
				//IMPRESSAO DO CABECALHO PRINCIPAL
         		REB05CAB1() 
      		Else
        		TRACO_NORMAL
      		EndIf
      
      		aSort(_aPeriodo)
      		_ntam := Len(_aPeriodo)
      		_cCompl := ""
      		If _nTam > 1 .and. _aPeriodo[1]<>_aPeriodo[_nTam]
        		_cCompl:= " a " + mesextenso(val(substr(_aPeriodo[_nTam],5,2)))+"/"+substr(_aPeriodo[_nTam],1,4)
      		EndIf    
                                                               
            If _nTam > 1
      		   _oPrn:Say( _Linha , 0050 , "Credito relativo aos acertos comerciais (Rebates e Acertos Cambiais) "      , _oFont3 )
      		   _Linha += 50                               
      		   _oPrn:Say( _Linha , 0050 , "do Periodo de " + mesextenso(val(substr(_aPeriodo[1],5,2)))+"/"+substr(_aPeriodo[1],1,4)+_cCompl , _oFont3 )
            EndIf                                               

			//Cristiane - 17/01/2013
			If Alltrim(_cPerg) =="ALUFAT73"
				_Linha += 100                               
      			_oPrn:Say( _Linha , 0050 , "Vencimento em " + Dtoc(_dvenc), _oFont3 )
			Endif
            
      		_Linha := 2250
      		TRACO_NORMAL
      		_Linha += 20
      		_oPrn:Say( _Linha , 0050 , "TOTAL GERAL"      , _oFont2 )
      		_oPrn:Say( _Linha , 1880 , Transform(_nTotal , "@E 999,999,999.99") , _oFont2 )
      		_Linha += 50
      		TRACO_NORMAL 
      		_Linha += 150
      		_oPrn:Say( _Linha , 0050 ,"Atenciosamente"       , _oFont3 )    
      		_Linha+=300
      		_oPrn:Say( _Linha , 0050 ,_cAss1  , _oFont3 )    
      		_oPrn:Say( _Linha , 1680 ,_cAss2  , _oFont3 )    
      		_Linha+=300
      		_oPrn:Say( _Linha , 0050 ,_cAss3  , _oFont3 )    
      		_oPrn:Say( _Linha , 1680 ,_cAss4  , _oFont3 )    
      		_Linha += 50
      		TRACO_NORMAL
      		_Linha += 50
      		_oPrn:Say( _Linha , 0050 ,"1a.Via Destinatario    2a.Via Contabilidade    3a.Via Tesouraria"       , _oFont1 )    

   		EndIf
   		
	End
	
NEXT // IMPRESSAO 3 VIAS

_oPrn:EndPage()
_oPrn:Preview()

_oFont1:End()
_oFont2:End()
_oFont3:End()
_oFont4:End()
_oFont5:End()

MS_FLUSH()

If _nTotal > 0
	If Alltrim(_cPerg)=="ALUFAT73" .AND.  MsgYesNo("Deseja Gravar o Credito de Rebate ?"+ Transform(_nTotal , "@E 999,999,999.99")  ,"AVISO")
		Begin Transaction
		dbSelectArea("TRBREB")
		dbgotop()
		dbSelectArea("SE1")
		SE1->(dbsetorder(1))
		IF !SE1->(dbseek(xFilial("SE1")+_cE1PREB+StrZero(Val(_nccreb)+1,6)+'1'+_cE1PREB))
			dbSelectArea("SX6")
			SX6->(dbseek(xFilial("SE1")+'CE_REBNCC'))
			if RecLock("SX6",.f.)
				X6_CONTEUDO := StrZero(Val(_nccreb)+1,6)
				MsUnlock()
			endif
			dbSelectArea("TRBREB")
			Do While !TRBREB->(eof())
				SE1->(dbsetorder(2))
				If TRBREB->E1_OK=_cMarca .and. ;
					SE1->(dbseek(xFilial("SE1")+TRBREB->E1_CLIENTE+TRBREB->E1_LOJA+TRBREB->E1_PREFIXO+TRBREB->E1_NUM+TRBREB->E1_PARCELA+TRBREB->E1_TIPO))
					If Reclock("SE1",.F.)
						SE1->E1_A_REB  := StrZero(Val(_nccreb)+1,6)
						SE1->E1_A_PREB := _cE1PREB
						IF SE1->E1_TIPO == 'PR '
							SE1->E1_TIPO := 'NCC'
						ENDIF
						SE1->E1_VENCTO  := dDataBase
						SE1->E1_VENCREA := dDataBase
						SE1->(msunlock())
						_aAreaw  := GetArea()
						_cTitulo := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO
						If  U_M073BxTi(_cTitulo,dDatabase,dDatabase)
							Break
						Endif
						RestArea(_aAreaw)
					EndIf
					dbSelectArea("PBR")
		            DbSeek(xFilial("PBR")+TRBREB->PBR_A_NUM+STR(TRBREB->PBR_A_AAMM,6,0)+TRBREB->PBR_A_SEQ)
					If Reclock("PBR",.F.)
						PBR->PBR_A_STAT  := 'T'
						PBR->(MsUnlock())
					Endif
					dbSelectArea("TRBREB")
					If Reclock("TRBREB",.F.)
						TRBREB->E1_A_REB := StrZero(Val(_nccreb)+1,6)
						TRBREB->(msunlock())
					Endif
				Endif
				TRBREB->(dbskip())
			Enddo
		Else
			ApMsgAlert( "NCC ja cadastrada verifique :" + _cE1PREB + StrZero(Val(_nccreb)+1,6) + '1' +_cE1PREB )
			Break
		Endif
        Pergunte(_cPerg,.F.)
		DbSelectArea("SE1")    
		
		//³J.FRANCISCO ³14/02/11³CORRECAO DO HISTORICO DO TITULO CHAMADO 212483
		_cHistTit := "CARTA DE CREDITO REF."
		_aTitulo := 	{{"E1_PREFIXO"	,_cE1PREB     ,Nil},;
		{"E1_FILIAL"	,xFilial("SE1")      ,Nil},;
		{"E1_NUM"		,StrZero(Val(_nccreb)+1,6)+'   '	 ,Nil},;
		{"E1_PARCELA"	,"1"                 ,Nil},;
		{"E1_TIPO"		,_cE1PREB			 ,Nil},;
		{"E1_NATUREZ"	,"101"          	 ,Nil},;
		{"E1_CLIENTE"	,mv_par01  	     ,Nil},;
		{"E1_LOJA"		,mv_par02  	     ,Nil},;
		{"E1_EMISSAO"	,dDataBase  	 ,Nil},;
		{"E1_VENCTO"	,dDataBase		 ,Nil},;
		{"E1_VALOR"	    ,_nTotal         ,Nil},;
		{"E1_MOEDA"	    ,1               ,Nil},;
		{"E1_TXMOEDA"	,_ntxMoeda       ,Nil},;
		{"E1_A_REB"	    ,StrZero(Val(_nccreb)+1,6) ,Nil},;
		{"E1_A_PREB"	,_cE1PREB        ,Nil},;
		{"E1_HIST"	    ,_cHistTit       ,Nil}}
		MSExecAuto({|x,y| FINA040(x,y)},_aTitulo,3)
		If lMsErroAuto
			MostraErro()
			DisarmTransaction()
			Break
		Endif
		
		End Transaction
	Endif
Endif

dbSelectArea("TRBREB")      
dbclosearea()

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±³Programa  ³U_M073BxTiº AUTOR ³ J.Francisco        º DATA ³    17/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Baixa do titulo por Dacao                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function M073BxTi(_cTitulo,_dDataBaix,_dDataCred) 

Local _nSalvRec := 0
Local _nTotAbat := 0
Local _aCabItem := {}
Local _aArea    := GetArea()
Local _dDataAnt := dDataBase
Local _lRet     := .F.

Private lMsErroAuto := .F.

dbSelectArea("SE1")
dbsetOrder(1)
If dbSeek(xFilial("SE1")+_cTitulo)
*------------------------*
*Cristiane - 28/03/2012  *
*------------------------*			
	//---Somente aqueles que ainda nao foram baixados !!!
	If Empty(E1_BAIXA)
		_nSalvRec 	:= SE1->(RecNO())
		SE1->( dbGoTo( _nSalvRec ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o array de importacao de dados para a funcao Fina070  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_aCabItem := {}		
		aAdd( _aCabItem , {"AUTMOTBX",     "DAC"            ,       NIL})
		aAdd( _aCabItem , {"AUTBANCO",     E1_PORTADO       ,       NIL})
		aAdd( _aCabItem , {"AUTAGENCIA",   E1_AGEDEP        ,       NIL})
		aAdd( _aCabItem , {"AUTCONTA",     E1_CONTA         ,       NIL})
		aAdd( _aCabItem , {"AUTDTBAIXA",   dDataBase        ,       NIL})
		aAdd( _aCabItem , {"AUTCHEQUE",    Space(1)         ,       NIL})
		aAdd( _aCabItem , {"AUTDTCREDITO", dDataBase        ,       NIL})
		aAdd( _aCabItem , {"AUTVALREC",    E1_VLCRUZ ,       NIL})
		aAdd( _aCabItem , {"AUTTXMOEDA",   E1_TXMOEDA,       NIL})
		aAdd( _aCabItem , {"E1_PREFIXO",   E1_PREFIXO,       NIL})
		aAdd( _aCabItem , {"E1_NUM",       E1_NUM    ,       NIL})
		aAdd( _aCabItem , {"E1_TIPO",      E1_TIPO   ,       NIL})
		aAdd( _aCabItem , {"E1_PARCELA",   E1_PARCELA,       NIL})
		aAdd( _aCabItem , {"E1_CLIENTE",   E1_CLIENTE,       NIL})
		aAdd( _aCabItem , {"E1_BAIXA",     dDataBase ,       NIL})
		aAdd( _aCabItem , {"E1_LOJA",      E1_LOJA   ,       NIL})
		If Len(_aCabItem) > 0
			_cNum := AllTrim( SE1->E1_NUM )
			lMSErroAuto := .F. 
*------------------------*
*Cristiane - 04/02/2013  *
*------------------------*			
//			dDataBase := E1_EMISSAO
*------------------------*			
			Fina070( _aCabItem , 3 )
//			MSExecAuto({|x,y| FINA070(x,y)},_aCabItem , 3)
//			dDataBase := _dDataAnt			
	*------------------------*
			If lMSErroAuto
				_lRet := .F.
				ApMsgAlert( "Erro ao efetuar baixa por Dacao do titulo" + _cTitulo )  // Erro ao efetuar baixa por Dacao do titulo ...
				RollBackSx8()
				DisarmTransaction()
				MostraErro()
				Break
			EndIf
			
		EndIf
	Else
		lMSErroAuto := .T.   // O titulo ja foi baixado, nao pode associar
	EndIf
Else
	lMSErroAuto := .T.   // Nao achou o titulo, nao pode baixar
Endif

RestArea(_aArea)

Return(lMSErroAuto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³REB05CAB1 º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabecalho Principal                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION REB05CAB1() // IMPRESSAO DO CABECALHO

if _Linha <> 0
   _oPrn:EndPage()
endif

_Linha := 0

//³J.FRANCISCO ³14/02/11³CORRECAO DO HISTORICO DO TITULO CHAMADO 212483
_oPrn:Say( _Linha , 0050 , ALLTRIM(SM0->M0_NOMECOM)                       , _oFont2 )   
_oPrn:SayBitmap(_Linha,2000, "LGRL99.BMP" , 350, 100)
_Linha += 50
_oPrn:Say( _Linha , 0050 , ALLTRIM(SM0->M0_ENDENT) + " " + ALLTRIM(SM0->M0_COMPENT) + " " + ALLTRIM(SM0->M0_BAIRENT) + " " + ALLTRIM(SM0->M0_CIDENT) + " " + SM0->M0_ESTENT , _oFont3 )   
//
_Linha += 50
_oPrn:Say( _Linha , 0050 , "TELEFONE:(0xx"+SUBSTR(SM0->M0_TEL,1,2)+") "+SUBSTR(SM0->M0_TEL,3,8) + " - FAX(0xx"+SUBSTR(SM0->M0_FAX,1,2)+") "+SUBSTR(SM0->M0_FAX,3,8) , _oFont3 )   
_Linha += 50
_oPrn:Say( _Linha , 0050 , "CNPJ : " + TRANSFORM(SM0->M0_CGC, "@R 99.999.999/9999-99")   , _oFont3 )   
_Linha += 90

TRACO_NORMAL
_Linha += 20
                                 
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³REB05CAB2 º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabecalho dos Dados                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION REB05CAB2()

TRACO_NORMAL
_Linha += 20
_oPrn:Say( _Linha , 0050 , "HISTORICO"      , _oFont2 )
_oPrn:Say( _Linha , 1350 , "US$"            , _oFont2 )
_oPrn:Say( _Linha , 1700 , "PTAX"           , _oFont2 )
_oPrn:Say( _Linha , 2000 , "CREDITO R$"     , _oFont2 )
_Linha += 50
TRACO_NORMAL
_Linha += 20

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CR02marca º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca, desmarca os valores de rebates                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cr02Marca(_cMarca)

Local _lMarca	:= IF( TRBREB->E1_OK == _cMarca, .f., .t.)

RecLock("TRBREB",.F.)
TRBREB->E1_OK := if(_lMarca, _cMarca, "  ")
MsUnlock()

Return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldPerg  ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SIGAFAT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldPerg()
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
_aRegs := {}

if allTRIM(_cPerg)=="ALUFAT73"
   //Grupo/Ordem/Pergunta/PersPa/Pereng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
   AADD(_aRegs,{_cPerg,"01","Cliente "      ,"","","mv_ch1","C",06,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"02","Loja "         ,"","","mv_ch2","C",02,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"03","Emissao NCC de"  ,"","","mv_ch3","D",08,0,0,"G","","mv_par03",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"04","Emissao NCC ate" ,"","","mv_ch4","D",08,0,0,"G","","mv_par04",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"05","Assinatura 1"  ,"","","mv_ch5","C",30,0,0,"G","","mv_par05",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"06","Assinatura 2"  ,"","","mv_ch6","C",30,0,0,"G","","mv_par06",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"07","Assinatura 3"  ,"","","mv_ch7","C",30,0,0,"G","","mv_par07",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"08","Assinatura 4"  ,"","","mv_ch8","C",30,0,0,"G","","mv_par08",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"09","Numero de vias","","","mv_ch9","N",1,0,0,"G","","mv_par09",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"10","Ptax Dia"      ,"","","mv_cha","N",15,5,0,"G","","mv_par10",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"11","Vencimento"    ,"","","mv_chb","D",08,0,0,"G","","mv_par11",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""}) // Cristiane 17/01/13
Elseif alltrim(_cPerg)=="ALUFAT73A"
   AADD(_aRegs,{_cPerg,"01","Credito Rebate de " ,"","","mv_ch1","C",06,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"02","Credito Rebate ate" ,"","","mv_ch2","C",06,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"03","Assinatura 1"  ,"","","mv_ch3","C",30,0,0,"G","","mv_par03",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"04","Assinatura 2"  ,"","","mv_ch4","C",30,0,0,"G","","mv_par04",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"05","Assinatura 3"  ,"","","mv_ch5","C",30,0,0,"G","","mv_par05",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"06","Assinatura 4"  ,"","","mv_ch6","C",30,0,0,"G","","mv_par06",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"07","Numero de vias","","","mv_ch7","N",1,0,0,"G","","mv_par07",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
endif   

For i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg+_aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
                                                    
dbSelectArea(_sAlias)

Return

