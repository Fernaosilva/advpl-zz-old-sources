#INCLUDE "rwmake.ch"       
#INCLUDE "TOPCONN.CH"
#include "Font.ch"   
#INCLUDE "avprint.ch"    
     
                                                                                                           
#xtranslate TRACO_BOLD1  => oPrn:Line( Linha - 1 , 10 , Linha - 1 , 2340 ) ;
                          ; oPrn:Line( Linha     , 10 , Linha     , 2340 ) ;
                          ; oPrn:Line( Linha + 1 , 10 , Linha + 1 , 2340 )
                          
#xtranslate TRACO_NORMAL => oPrn:Line( Linha     , 10 , Linha     , 2340 )
                                            
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CRWFAT01 ³ Autor ³ Marcos/Felipe         ³ Data ³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descriçào ³ Relatório de faturamento por grupo de cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigafat                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³30/03/07³ Utilizar o grupo do item da nf saida(SD2) ao ³±±
±±³               ³        ³ inves do grupo do cad.produto(SB1), pois o   ³±±
±±³               ³        ³ grupo no produto estava sendo alterado para  ³±±
±±³               ³        ³ obsoleto e nao estava aparecendo no relatorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³13/08/07³ Inibicao do comando AVPRINT                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALBERTO      ³12/02/08³ Verificar se a tabela esta em uso antes de   ³±±
±±³               ³        ³ fechar.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ J.Francisco   ³17/01/11³ Tratamento para tipos de produtos pelo Grupo ³±±
±±³               ³        ³ e adicao de parametros p prod                ³±±
±±³               ³        ³Chamado : 208014 Projeto A024/10              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³10/07/17³Chamado 362811. Ajuste de Layout Protheus 12  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

USER FUNCTION CRWFAT01()
*
SetPrvt("cPerg,cQuery,nPag,cNomeArq,aCampos,cIndex,aInd,nQtdTot")
*
//=//=//=//=//=//=//=//=//=//=//=//=//   
//           PARAMETROS             //
//=//=//=//=//=//=//=//=//=//=//=//=//
//                                  //
// MV_PAR01 - Data de?              //
// MV_PAR02 - Data Até?             // 
//                                  //
//=//=//=//=//=//=//=//=//=//=//=//=//
*
cPerg      := "FAT01     "
VldPerg()       
cIndex     := ""
aInd       := {}                        
cNomeArq   := ""
aCampos    := {}
Linha      := 0                
nOpcA      := 0                
nPag       := 0 
MV_PAR01   := DATE()
MV_PAR02   := DATE()
Pergunte("FAT01")
*
oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Faturamento Grupo de Cliente",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 35,18  SAY "Este relatório tem como função, Imprimir uma Relação      "
@ 45,18  SAY "de Faturamento por Grupo de Clientes.                     "
@ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte("FAT01"))
*
bOk     := {||nOpcA := 1, oSend(oDlg, "End")}
bCancel := {||nOpcA := 0, oSend(oDlg, "End")}
bInit   := {|| EnchoiceBar(oDlg, bOk, bCancel) }
*
oSend( oDlg, "Activate",,,,.T.,,, bInit )
*    
If nOpca == 0
  Return
EndIf
*
MsAguarde({|| FilFat01() },"Aguarde","Este processamento poderá levar alguns minutos...")
*
*-----------------------------------------------------------------------------------*
*  Alterado por Luis Alberto - 12/02/2008 -Verificar se a tabela esta em uso
*-----------------------------------------------------------------------------------*
If ( Select ( "TCQ" ) <> 0 )
	dbSelectArea ("TCQ")
	dbCloseArea ()
Endif
If ( Select ( "TCQ2" ) <> 0 )
	dbSelectArea ("TCQ2")
	dbCloseArea ()
Endif
If ( Select ( "CLIFAT" ) <> 0 )
	dbSelectArea ("CLIFAT")
	dbCloseArea ()
	Ferase(cNomeArq+".DBF")         // Elimina arquivos de Trabalho
	Ferase(cNomeArq+OrdBagExt())    // Elimina arquivos de Trabalho
Endif
//DBSelectArea("CLIFAT") 
//Use

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FilFat01 ³ Autor ³ Felipe                ³ Data ³02/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Flyta as NF para geracao do relatorio                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³02062006³Filtra as devolucoes pela data de digitacao e nao³±±
±±³			   ³		³mais pela data de emissao                        ³±±
±±³J.Francisco ³17/01/11³ Tratamento para Tipos pelo Grupo - Proj. A024/10³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
*-------------------------*
Static Function FilFat01()
*-------------------------*
cQuery  := "SELECT * "
cQuery  += "FROM SD2"+SUBSTR(cnumemp,1,2)+"0 "
cQuery  += "WHERE D2_FILIAL = '"+xFilial("SD2")+"' AND "
cQuery  += "D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' AND "

*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*
cQuery  += "D2_COD   BETWEEN '"+(MV_PAR03)+"' AND '"+(MV_PAR04)+"' AND "
cQuery  += "D2_GRUPO BETWEEN '"+(MV_PAR05)+"' AND '"+(MV_PAR06)+"' AND "
*-----------------------------------------*

CQuery  += "D2_QUANT <> '0' AND D_E_L_E_T_ <> '*' "
cQuery  += "ORDER BY D2_CLIENTE,D2_LOJA"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F.)                  
*
DBSelectArea("TCQ")            
DBGotop()
If EOF()
  MSGSTOP("Não há dados a serem gerados com estes parâmetros.")
  Return 
Endif   

/*----------------------------------------------------------------*
* Alterado por Felipe em 02/06/06 - Filtra pela data de digitacao *
*-----------------------------------------------------------------*/
cQuery  := "SELECT * "
cQuery  += "FROM SD1"+SUBSTR(cnumemp,1,2)+"0 "
cQuery  += "WHERE D1_FILIAL = '"+xFilial("SD1")+"' AND "
cQuery  += "D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' AND "

*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*
cQuery  += "D1_COD   BETWEEN '"+(MV_PAR03)+"' AND '"+(MV_PAR04)+"' AND "
cQuery  += "D1_GRUPO BETWEEN '"+(MV_PAR05)+"' AND '"+(MV_PAR06)+"' AND "
*-----------------------------------------*

CQuery  += "D1_TIPO = 'D' AND D1_QUANT <> '0' AND D_E_L_E_T_ <> '*' "
cQuery  += "ORDER BY D1_FORNECE,D1_LOJA"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ2", .F.)                  
/*----------------------------------------------------------------*/
cNomeArq := ""
aCampos  := {}                                    
AADD(aCampos, { "CODCLI"  , "C",06,0})
AADD(aCampos, { "LOJACLI" , "C",02,0})
AADD(aCampos, { "NOMECLI" , "C",50,0})
AADD(aCampos, { "GRPCLI"  , "C",02,0}) 
AADD(aCampos, { "TPPROD"  , "C",05,0}) 
AADD(aCampos, { "QTDCLI"  , "N",15,4}) 
AADD(aCampos, { "QTDDEV"  , "N",15,4}) 
cNomeArq := CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "CLIFAT", .F. , .F. )
IndRegua("CLIFAT",cNomeArq,"CODCLI+LOJACLI+GRPCLI+TPPROD",,,"Selecionando Registros...")
*
DBSelectArea("TCQ")            
DBGotop()
DO WHILE !EOF()   
  dbSelectArea("SA1")
  dbSetorder(1)                        
  DbSeek(xFilial("SA1")+TCQ->D2_CLIENTE+TCQ->D2_LOJA)
  *
  DBSelectArea("SF4")
  DbSetOrder(1)      
  DbSeek(xFilial("SF4")+TCQ->D2_TES)                                     
  *
  IF EMPTY(SA1->A1_GRPCLI) .OR. SF4->F4_DUPLIC <> "S"
    DBSelectArea("TCQ")
    DBSkip()
    LOOP
  ENDIF
  *

*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*
  IF posicione("SBM",1,xFilial("SBM") + TCQ->D2_GRUPO, "BM_A_TIPO") == "L"
	_cTpProd := "LATA "
  ElseIF posicione("SBM",1,xFilial("SBM") + TCQ->D2_GRUPO, "BM_A_TIPO") == "T"
    _cTpProd := "TAMPA"
  ELSE  
    DBSelectArea("TCQ")
    DBSkip()
    LOOP
  ENDIF
  
*---------------------------------------*

  *  
  dbSelectArea("CLIFAT")
  dbSetorder(1) 
  If dbSeek(TCQ->D2_CLIENTE+TCQ->D2_LOJA+SA1->A1_GRPCLI+_cTpProd,.F.)
    Reclock("CLIFAT",.F.)
  Else 
    Reclock("CLIFAT",.T.)
    CODCLI  := TCQ->D2_CLIENTE
    LOJACLI := TCQ->D2_LOJA  
    NOMECLI := SA1->A1_NREDUZ   
    GRPCLI  := SA1->A1_GRPCLI  
    TpProd  := _cTpProd  
  Endif 
  QTDCLI += TCQ->D2_QUANT
  MsUnlock()  
  *
  DBSelectArea("TCQ")
  DBSkip()
ENDDO
*
DBSelectArea("TCQ2")            
DBGotop()
DO WHILE !EOF()   
  dbSelectArea("SA1")
  dbSetorder(1)                        
  DbSeek(xFilial("SA1")+TCQ2->D1_FORNECE+TCQ2->D1_LOJA)
  *
  DBSelectArea("SF4")
  DbSetOrder(1)      
  DbSeek(xFilial("SF4")+TCQ2->D1_TES)
  *
  IF EMPTY(SA1->A1_GRPCLI) .OR. SF4->F4_DUPLIC <> "S"
    DBSelectArea("TCQ2")
    DBSkip()
    LOOP
  ENDIF
  *


*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*
  IF posicione("SBM",1,xFilial("SBM") + TCQ2->D1_GRUPO, "BM_A_TIPO") == "L"
	_cTpProd := "LATA "
  ElseIF posicione("SBM",1,xFilial("SBM") + TCQ2->D1_GRUPO, "BM_A_TIPO") == "T"
    _cTpProd := "TAMPA"
  ELSE  
    DBSelectArea("TCQ2")
    DBSkip()
    LOOP
  ENDIF
  
*---------------------------------------*

  *  
  dbSelectArea("CLIFAT")
  dbSetorder(1) 
  If dbSeek(TCQ2->D1_FORNECE+TCQ2->D1_LOJA+SA1->A1_GRPCLI+_cTpProd,.F.)
    Reclock("CLIFAT",.F.)
  Else 
    Reclock("CLIFAT",.T.)
    CODCLI  := TCQ2->D1_FORNECE
    LOJACLI := TCQ2->D1_LOJA  
    NOMECLI := SA1->A1_NREDUZ   
    GRPCLI  := SA1->A1_GRPCLI  
    TpProd  := _cTpProd  
  Endif 
  QTDDEV += TCQ2->D1_QUANT
  MsUnlock()  
  *
  DBSelectArea("TCQ2")
  DBSkip()
ENDDO      
*
DBSelectArea("CLIFAT")            
DBGotop()
If EOF()
  MSGSTOP("Não há dados a serem gerados com estes parâmetros. ")
  Return 
Endif  
*
IndRegua("CLIFAT",cNomeArq,"TPPROD+GRPCLI",,,"Selecionando Registros...")
*
oPrn:= TMSPrinter():New("Relatório de Faturamento por Grupo de Cliente")
oPrn:SetPorTrait()      //SetPorTrait - SetLandscape()   
*--------------------------------------*
*  Alterado por Luis Alberto - 13/08/2007 -
*--------------------------------------*
//AVPRINT oPrn NAME "Relatório de Faturamento por Grupo de Cliente"
*--------------------------------------*
*
oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
oFont3    := TFont():New("Courier New",9,12,.F.,.T.,5,.F.,5,.T.,.F.)
oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.) 
*
//AVPAGE    
* 
DBSelectArea("CLIFAT")            
DBGotop()
DO WHILE !EOF()                     
  FAT01CAB()  
  _nTotGerV := 0
  _nTotGerD := 0
  _cTpProd  := CLIFAT->TPPROD  
  DO WHILE CLIFAT->TPPROD = _cTpProd
    DBSelectArea("SX5")           
    DbSetOrder(1)      
    DbSeek(xFilial("SX5")+"Z7"+CLIFAT->GRPCLI)   
    oPrn:Say( Linha , 0010 , SX5->X5_DESCRI , oFont5 )
    Linha += 100   
    _nTotGrpD := 0 
    _nTotGrpV := 0  
    *
    DBSelectArea("CLIFAT")           
    _cGrpCli := CLIFAT->GRPCLI        
    DO WHILE CLIFAT->GRPCLI = _cGrpCli .AND. CLIFAT->TPPROD = _cTpProd
      IF nPag = 0 .or. Linha > 2730
        FAT01CAB()
      Endif  
      *                                                                                    
      _nTotCol := CLIFAT->QTDCLI - CLIFAT->QTDDEV
      oPrn:Say( Linha , 0010 , CLIFAT->NOMECLI                                     , oFont3 ) 
      oPrn:Say( Linha , 0900 , Transform(CLIFAT->QTDCLI , "@E 9,999,999,999.9999") , oFont3 ) 
      oPrn:Say( Linha , 1400 , Transform(CLIFAT->QTDDEV , "@E 9,999,999,999.9999") , oFont3 ) 
      oPrn:Say( Linha , 1900 , Transform(_nTotCol       , "@E 9,999,999,999.9999") , oFont3 )
      *
      Linha += 50   
      _nTotGrpV  += CLIFAT->QTDCLI 
      _nTotGrpD  += CLIFAT->QTDDEV 
      _nTotGerV  += CLIFAT->QTDCLI
      _nTotGerD  += CLIFAT->QTDDEV
      DBSelectArea("CLIFAT")
      DBSkip()
    ENDDO
    *
    IF !EMPTY(_nTotGrpV) .OR. !EMPTY(_nTotGrpD)
      Linha += 40
      TRACO_NORMAL 
      Linha += 20                                                  
      oPrn:Say( Linha , 0010 , "TOTAL "+SX5->X5_DESCRI                                    , oFont2 )   
      oPrn:Say( Linha , 0900 , Transform(_nTotGrpV             , "@E 9,999,999,999.9999") , oFont3 )
      oPrn:Say( Linha , 1400 , Transform(_nTotGrpD             , "@E 9,999,999,999.9999") , oFont3 )
      oPrn:Say( Linha , 1900 , Transform(_nTotGrpV - _nTotGrpD , "@E 9,999,999,999.9999") , oFont3 ) 
      Linha += 70                                                                                          
      TRACO_BOLD1
      Linha += 20 
    ENDIF
  ENDDO  
  *
  IF !EMPTY(_nTotGerV) .OR. !EMPTY(_nTotGerD) 
    Linha += 80
    TRACO_BOLD1
    Linha += 20                                                  
    oPrn:Say( Linha , 0010 , "TOTAL "+ _cTpProd                                         , oFont2 )
    oPrn:Say( Linha , 0900 , Transform(_nTotGerV             , "@E 9,999,999,999.9999") , oFont3 )
    oPrn:Say( Linha , 1400 , Transform(_nTotGerD             , "@E 9,999,999,999.9999") , oFont3 )
    oPrn:Say( Linha , 1900 , Transform(_nTotGerV - _nTotGerD , "@E 9,999,999,999.9999") , oFont3 )
    Linha += 70                                                                                          
    TRACO_BOLD1
    Linha += 20 
  ENDIF  
  *
ENDDO  
*

*
*--------------------------------------*
*  Alterado por Luis Alberto - 13/08/2007 -
*--------------------------------------*
oPrn:EndPage()
oPrn:Preview()
//AVENDPAGE
//AVENDPRINT
*--------------------------------------*
*            
oFont1:End()
oFont2:End()
oFont3:End()
oFont4:End()
oFont5:End()
MS_FLUSH()

Return nil 
                                              

*-------------------------*
Static FUNCTION Fat01Cab()
*-------------------------*      
If Linha <> 0
  //AVNEWPAGE

Endif 
  oPrn:EndPage()   
  oPrn:StartPage()
nPag   += 1
Linha  := 10                           
*
//oPrn:SayBitmap(Linha,010, "LGRL02.BMP" , 100, 100 )
oPrn:Say( Linha , 010  , "CROWN/CRWFAT01"                               , oFont1 )
oPrn:Say( Linha , 650  , "FATURAMENTO POR GRUPO DE CLIENTE"             , oFont2 )
oPrn:Say( Linha , 2110 , "PAG........:"                                 , oFont1 )
oPrn:Say( Linha , 2270 , STRZERO(nPag,3)                                , oFont1 ) 
Linha += 70
oPrn:Say( Linha , 10   , "De: "+DTOC(MV_PAR01)+" Até: "+DTOC(MV_PAR02)  , oFont1 )
oPrn:Say( Linha , 1000 , CLIFAT->TPPROD+"("+ALLTRIM(SM0->M0_FILIAL)+")" , oFont2 )
oPrn:Say( Linha , 2110 , "Emissão: "+DTOC(dDataBase)                    , oFont1 )        
Linha += 60
TRACO_BOLD1 
Linha += 20   
oPrn:Say( Linha , 0010 , "CLIENTE"                                      , oFont2 ) 
oPrn:Say( Linha , 0950 , "QTD.(MI) VENDA"                               , oFont2 ) 
oPrn:Say( Linha , 1450 , "QTD.(MI) DEVOLUÇÃO"                           , oFont2 )
oPrn:Say( Linha , 2150 , "TOTAL"                                        , oFont2 )
Linha += 70
TRACO_BOLD1
Linha += 30 

Return Nil



//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//
// Função....: VldPerg                             //
// Data......: 03/02/05                            //
// Descrição.: Verifica as perguntas incluindo-as  //
//             caso não existam                    //
// Uso.......: CRWFAT01                            //
//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//
*-----------------------*
Static Function VldPerg() 
*-----------------------*     

*-----------------------------------------*
*Alterado por J.Francisco em 17/01/11 - A024/10 *
*-----------------------------------------*

PutSx1(cPerg,"01","Data De?        ","","","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(cPerg,"02","Data Até?       ","","","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(cPerg,"03","Do Produto   ?  ","","","mv_ch3","C",15,0,0,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(cPerg,"04","Ate Produto  ?  ","","","mv_ch4","C",15,0,0,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(cPerg,"05","Do Grupo     ?  ","","","mv_ch5","C",04,0,0,"G","","SBM","","","mv_par05","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(cPerg,"06","Ate Grupo    ?  ","","","mv_ch6","C",04,0,0,"G","","SBM","","","mv_par06","","","","","","","","","","","","","","","","",{"",""},{},{})


*-----------------------------------------*

Return