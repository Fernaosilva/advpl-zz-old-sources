#INCLUDE "PROTHEUS.CH"
#INCLUDE "FIVEWIN.CH" 
#include 'Ap5Mail.ch'
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "Font.ch"
#INCLUDE "avprint.ch"



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Crw_Aging ³AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Informacoes consolidadas da carteira receber -             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe        ³17/08/06³ Chamada para funcao de envio por e-mail      ³±±
±±³ Michele Silva ³10/04/12³ Correção no relatorio conforme Ch.: 241559   ³±±
±±³ Cristiane     ³03/05/12³ Correção no relatorio conforme Ch.: 243097   ³±±
±±³               ³        ³ Troquei a condição                           ³±±
±±³ Cristiane     ³05/06/12³ Troquei a condição >= para > Chamado:245370  ³±±
±±³ Alberto       ³29/10/14³ Correcao da chamada da funcao topen apos     ³±±
±±³               ³        ³ atualizacao da build.chamado 279402.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ RICARDO LIMA  ³08/01/15³ NAO EXIBIR TITULO COM TIPO NCC, PR e RA      ³±±
±±³               ³        ³ Chamado: 312427                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ALEX BORGES   ³16/09/15³ Chamado: 330525. Problema com titulos dif.   ³±±
±±³               ³        ³ da moeda 1. Houve uma grande mudança no rela-³±±
±±³               ³        ³ -tório portanto não foi viavel comentar a    ³±±
±±³               ³        ³ mudança do fonte para não "sujar" o fonte.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
                                            
User Function Crw_Aging()


// Declaração de Variaveis locais e privadas

Local _n3        := ''						
Local _n4        := ''						
Local _n5        := ''						
Local _n1        := ''						
Local oMainWnd    := Nil
               
Local _cQuery  := ''   

Private _aCpoTRBA:= {	{ "TRB_EMP"       , "C",   3, 0	},;
						{ "TRB_CAR"   , "N",  14, 2	},;
						{ "TRB_CARRA" , "N",  14, 2	}}

Private _aCpoTRBB:= {	{ "TRB_EMP"       , "C",   3, 0	},;
						{ "TRB_JUD"   , "N",  14, 2	},;
						{ "TRB_JUDRA" , "N",  14, 2	}}
						
Private _aCpoTRBC:= {	{ "TRB_EMP"       , "C",   3, 0	},;
						{ "TRB_ATR"   , "N",  14, 2	},;
						{ "TRB_ATRRA" , "N",  14, 2	}}
						
Private _aCpoTRBD:= {	{ "TRB_EMP"       , "C",   3, 0	},;
						{ "TRB_AVE"   , "N",  14, 2	},;
						{ "TRB_AVERA" , "N",  14, 2	}} 
						
Private _nVcVd    := 1
Private _nPag     := 0
Private _n2       := ''
Private _cPerg    := 'AGING'
Private _aTable   := {}
Private _aSource  := {}   
Private _aTarget  := {}   
Private _dRefi    := ctod('  /  /  ')
Private _dRefi1   := ctod('  /  /  ')
Private _dRefi2   := ctod('  /  /  ')
Private _dReff    := ctod('  /  /  ')
Private _dDataF   := ctod('  /  /  ')
Private _dDataI   := ctod('  /  /  ')
Private _oArial08N	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private _oArial10N	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private _oArial12N	:= TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)
Private _oArial14N	:= TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
Private _oArial16N	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
Private _ctitulo := "AGING SEMANAL/MENSAL"
Private _nLin
Private _nCartLiv
Private _cStartPath := GetSrvProfString("StartPath","")
Private _nTipAgi :=1 , _nStatus:=1, _nSdVenc:=1, _dd1:="  ", _dd2:="  ", _dd3:="  "


Private _oPrint		:= TMSPrinter():New(_ctitulo )
//Alberto- 29/10/14- Correcao na chamado TPen() apos atualizacao da build
Private nRGBColor  := CLR_BLACK
Private _oPen       := TPen():New(,7,nRGBColor,oMainWnd)
//Private _oPen		:= TPen():New(,7,CLR_BLACK,_oPrint) 
Private _aTrve := {}

_oPrint:SetLandscape()
// Monta tela para seleção das empresas

SelGrup()     

If len(_aTarget) == 0
   Return
Endif   

// Desvio para Query's Aging Mensal

If _nTipAgi = 2

   u_AMVencer()
   
   u_AMVencid()
   
   _oPrint:SetLandScape()

   u_Aging()
   
   _oPrint:Preview() 	// Visualiza antes de imprimir
   
   	/*----------------------------------------------------------------------*
     * Alterado por Felipe em 17/08/06 - Chamada funcao de envio por e-mail *
     *----------------------------------------------------------------------*/
	ACSendMail()
	/*----------------------------------------------------------------------*/


   Return(.T.)
   
Endif


// Query's Aging Semanal

// Query - _cTitulos em carteira

For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           
   
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)
      // ALEX BORGES - 16/09/15 - Chamado 330525
      _cQuery += " SELECT Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
      _cQuery += " SELECT E1_TIPO, "
      _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END RA, "
      _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END SALDO "
      _cQuery += " FROM "+alltrim(_aTable[_n2])+", SM2010 "
      _cQuery += " WHERE E1_SALDO > 0 "
      _cQuery += " AND E1_EMISSAO = M2_DATA "
      _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefi)+"' AND '"+Dtos(_dReff)+"'"
      _cQuery += " AND E1_AGING <> '2' "         
      _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15         
      _cQuery += " AND "+alltrim(_aTable[_n2])+".D_E_L_E_T_ <> '*' "      
      _cQuery += " AND SM2010.D_E_L_E_T_ <> '*' "      
      _cQuery += " GROUP BY E1_TIPO )"

      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBA", .F., .F. )
_cTabAux := CriaTrab(_aCpoTrba, .T.)

dbUseArea(.T.,,_cTabAux,"TRB1",.F.)
IndRegua("TRB1",_cTabAux,"TRB_EMP",,)   

// Grava dados em tabela temporaria
u_GvCarteira()

// Query - _ctitulos protestados

For _n1:=1 to len(_aTarget)
  
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)
      // ALEX BORGES - 16/09/15 - Chamado 330525
      _cQuery += " SELECT Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
      _cQuery += " SELECT E1_TIPO, "
      _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END RA, "
      _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END SALDO "
      _cQuery += " FROM "+alltrim(_aTable[_n2])+", SM2010 "
      _cQuery += " WHERE E1_SALDO > 0 "
      _cQuery += " AND E1_EMISSAO = M2_DATA "
      _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefi)+"' AND '"+Dtos(_dReff)+"'"
      _cQuery += " AND E1_PROTEST = 'S' "  
      _cQuery += " AND E1_AGING <> '2' "         
      _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15                  
      _cQuery += " AND "+alltrim(_aTable[_n2])+".D_E_L_E_T_ <> '*' "      
      _cQuery += " AND SM2010.D_E_L_E_T_ <> '*' "
      _cQuery += " GROUP BY E1_TIPO )"

      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   
      
   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBB", .F., .F. )
_cTabAux := CriaTrab(_aCpoTrbb, .T.)

dbUseArea(.T.,,_cTabAux,"TRB2",.F.)
IndRegua("TRB2",_cTabAux,"TRB_EMP",,)

// Grava dados em tabela temporaria
u_GvJudicial()

// Query - Títulos com atraso corrente

For _n1:=1 to len(_aTarget)
  
   _cQuery := ''
   _DDATAF :=  ddatabase - 1
   
   For _n2:=1 to len(_aTable)
      // ALEX BORGES - 16/09/15 - Chamado 330525
      _cQuery += " SELECT Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
      _cQuery += " SELECT E1_TIPO, "
      _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END RA, "
      _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END SALDO "
      _cQuery += " FROM "+alltrim(_aTable[_n2])+", SM2010 "
      _cQuery += " WHERE E1_SALDO > 0 "
      _cQuery += " AND E1_EMISSAO = M2_DATA "
      _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefi)+"' AND '"+Dtos(_DDATAF)+"'"
      _cQuery += " AND E1_PROTEST <> 'S' "   
      _cQuery += " AND E1_AGING <> '2' "         
      _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15         
      _cQuery += " AND "+alltrim(_aTable[_n2])+".D_E_L_E_T_ <> '*' "      
      _cQuery += " AND SM2010.D_E_L_E_T_ <> '*' "
      _cQuery += " GROUP BY E1_TIPO, E1_VENCREA )"

      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   
      
   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBC", .F., .F. )
_cTabAux := CriaTrab(_aCpoTrbc, .T.)

dbUseArea(.T.,,_cTabAux,"TRB3",.F.)
IndRegua("TRB3",_cTabAux,"TRB_EMP",,)

// Grava dados em tabela temporaria
u_GvAtraso()

// Query - Títulos a vencer

For _n1:=1 to len(_aTarget)

   _cQuery := ''
   _DDATAF := ctod("31/12/2999")
   _DDATAI := Ddatabase
   
   For _n2:=1 to len(_aTable)
      // ALEX BORGES - 16/09/15 - Chamado 330525
      _cQuery += " SELECT Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
      _cQuery += " SELECT E1_TIPO, "
      _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END RA, "
      _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END SALDO "
      _cQuery += " FROM "+alltrim(_aTable[_n2])+", SM2010 "
      _cQuery += " WHERE E1_SALDO > 0 "
      _cQuery += " AND E1_EMISSAO = M2_DATA "
      _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_DDATAI)+"' AND '"+Dtos(_DDATAF)+"'"
      _cQuery += " AND E1_AGING <> '2' "   
      _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15   
      _cQuery += " AND "+alltrim(_aTable[_n2])+".D_E_L_E_T_ <> '*' "      
      _cQuery += " AND SM2010.D_E_L_E_T_ <> '*' "
      _cQuery += " GROUP BY E1_TIPO )"

      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   
      
   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBD", .F., .F. )
_cTabAux := CriaTrab(_aCpoTrbd, .T.)

dbUseArea(.T.,,_cTabAux,"TRB4",.F.)
IndRegua("TRB4",_cTabAux,"TRB_EMP",,)

// Grava dados em tabela temporaria
u_GvAVenc()

// Query - Saldo em Aberto dos Clientes

For _n1:=1 to len(_aTarget)

_cQuery := ''
_dDataf := ctod("31/12/2999")
_dDatai := dDatabase   
   
For _n2:=1 to len(_aTable)
   // ALEX BORGES - 16/09/15 - Chamado 330525
   _cQuery += "SELECT '"+_aTarget[_n2]+"' AS EMP ,A1_OBSFIN ,E1_NOMCLI ,Sum(RA_VENCER) AS RA_VER ,Sum(SALDO_VENCER) AS SALDO_VER, Sum(RA_VENCID) AS RA_VED, Sum(SALDO_VENCID) AS SALDO_VED FROM ("
   _cQuery += "SELECT  E1_NOMCLI, E1_TIPO, E1_VENCREA, A1_OBSFIN, " 
   _cQuery += "CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+dtos(_dDatai)+"' AND '"+dtos(_dDataf)+"' THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END RA_VENCER, "
   _cQuery += "CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+dtos(_dDatai)+"' AND '"+dtos(_dDataf)+"' THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0  END SALDO_VENCER, "
   _cQuery += "CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+dtos(_dRefi)+"' AND '"+dtos(dDatabase-1)+"' THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END RA_VENCID, "
   _cQuery += "CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+dtos(_dRefi)+"' AND '"+dtos(dDatabase-1)+"' THEN Sum(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) ELSE 0 END SALDO_VENCID " 
   _cQuery += "FROM " +alltrim(_aTable[_n2])+" E1 , SA1"+Substr(Alltrim(_aTable[_n2]),4,3)+" A1, SM2010 "
   _cQuery += "WHERE E1_SALDO > 0 AND "
   _cQuery += "E1_VENCREA >= '"+dtos(_dRefi)+"' " 
   _cQuery += "E1_EMISSAO = M2_DATA "
   _cQuery += "AND E1_PROTEST <> 'S' "   
   _cQuery += "AND E1_AGING <> '2' "   
   _cQuery += "AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15   
   _cQuery += "AND E1.E1_CLIENTE = A1.A1_COD "
   _cQuery += "AND E1.E1_LOJA = A1.A1_LOJA "
   _cQuery += "AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += "AND A1.D_E_L_E_T_ <> '*' "
   _cQuery += "AND M2.D_E_L_E_T_ <> '*' "   
   _cQuery += "GROUP BY  E1_NOMCLI, E1_TIPO, E1_VENCREA, A1_OBSFIN ) "
   _cQuery += "GROUP BY E1_NOMCLI, A1_OBSFIN "
   
   If _n2 < len(_aTable)
      _cQuery += " UNION ALL "
   Endif   

   _cQuery := ChangeQuery( _cQuery )
   
   Next
   
Next   

dbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBE", .F., .F. )

_oPrint:SetLandScape()

// Efetua a impressao

u_Aging()     

_oPrint:Preview() 	// Visualiza antes de imprimir


/*----------------------------------------------------------------------*
 * Alterado por Felipe em 17/08/06 - Chamada funcao de envio por e-mail *
 *----------------------------------------------------------------------*/
ACSendMail()
/*----------------------------------------------------------------------*/

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³SELGRUP   ³AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Tela principal - Selecao das empresas                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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

Static Function SelGrup()

Local _oRadio, _oRadio2, _oRadio3


DbSelectArea("SX5")
DbGotop()
DbSeek(xFilial("SX5")+"ZB")

While ! sx5->(Eof()) .AND. SX5->X5_TABELA="ZB"
   aadd(_aSource, sx5->x5_descri)
   sx5->(dbSkip())
Enddo   

_nTarget  := 0
_nSource  := 0

DEFINE MSDIALOG _oCrwAging TITLE "Aging Semanal / Mensal" From 105,074 to 404,516 PIXEL

@ 015,010 SAY " Esta rotina gera informacoes, para o Aging - Relatorio Consolidado (a Receber) " Of _oCrwAging PIXEL
@ 025,010 SAY " De acordo com os parametros abaixo, por favor selecione os grupos : " Of _oCrwAging PIXEL

@ 040,004 ListBox _oSource Var _nSource Items _aSource Pixel Size 86,45 
@ 039,133 ListBox _oTarget Var _nTarget Items _aTarget Pixel Size 85,45 

@ 045,094 BUTTON _oBtnAdd PROMPT "Adicionar >>" SIZE 035,012 OF _oCrwAging PIXEL ACTION AddDemo()		//"Adicionar >>"
@ 063,094 BUTTON _oBtnRem PROMPT "<< Remover  " SIZE 035,012 OF _oCrwAging PIXEL ACTION RemoveDemo()	 //"<< Remover  "

@ 090,010 SAY " Aging " Of _oCrwAging PIXEL
@ 090,050 SAY " Dias para Analise - (Mensal) " Of _oCrwAging Pixel
@ 090,133 SAY " Imprime Saldo a Vencer " Of _oCrwAging PIXEL

@ 100,010 Radio _oRadio    VAR _nTipAgi ITEMS "Semanal","Mensal"  SIZE 40,10 OF _oCrwAging PIXEL 
@ 100,133 Radio _oRadio3   VAR _nSdVenc ITEMS "Sim","Nao"  SIZE 40,10 OF _oCrwAging PIXEL 

@ 100,060 MSGET _dd1 Picture "99" Of _oCrwAging PIXEL
@ 100,080 MSGET _dd2 Picture "99" Of _oCrwAging PIXEL
@ 100,100 MSGET _dd3 Picture "99" Of _oCrwAging PIXEL
@ 130,010 SAY " Data de Referencia " Of _oCrwAging PIXEL
@ 130,070 MSGET _dRefi Of _oCrwAging PIXEL                                                                         
@ 130,110 MSGET _dReff Of _oCrwAging PIXEL                                                                         

DEFINE SBUTTON FROM 130,193 TYPE 1 ENABLE OF _oCrwAging ACTION (_oCrwAging:End())

Activate MSDialog _oCrwAging Centered

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³AddDemo() ³AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Adiciona plantas ao objeto                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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

Static Function AddDemo()
    If _nSource != 0
        aAdd(_aTarget,_aSource[_nSource])
        ObjectMethod(_oTarget,"SetItems(_aTarget)")
        _nNewTam  := Len(_aSource) - 1
        _aSource := aSize(aDel(_aSource,_nSource),_nNewTam)
        ObjectMethod(_oSource,"SetItems(_aSource)")
    Endif
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³AddDemo() ³AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Remove plantas do objeto                                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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

Static function RemoveDemo()
    If _nTarget != 0
        aAdd(_aSource,_aTarget[_nTarget])
        ObjectMethod(_oSource,"SetItems(_aSource)")
        _nNewTam := Len(_aTarget) - 1
        _aTarget := aSize(aDel(_aTarget,nTarget), _nNewTam)
        ObjectMethod(_oTarget,"SetItems(_aTarget)")
    Endif
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³GvCarteira³AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Grava tabela auxiliar - Carteira livre                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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

User Function GvCarteira()

While ! TRBA->(Eof())

   If Reclock("TRB1",.T.)
      TRB1->TRB_EMP   := _aTarget[TRBA->(Recno())]
      TRB1->TRB_CAR   := TRBA->SALDO
      TRB1->TRB_CARRA := TRBA->RA
      MsUnlock()
   Endif
   
   TRBA->(DbSkip())
      
Enddo 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³GvJudicial³AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Grava tabela auxiliar - Judiciais                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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
User Function GvJudicial()

While ! TRBB->(Eof())

   If Reclock("TRB2",.T.)
      TRB2->TRB_EMP   := _aTarget[TRBB->(Recno())]
      TRB2->TRB_JUD   := TRBB->SALDO
      TRB2->TRB_JUDRA := TRBB->RA      
      MsUnlock()
   Endif
   
   TRBB->(DbSkip())
      
Enddo 

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³GvAtraso  |AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Grava tabela auxiliar - Atrasos                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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
User Function GvAtraso()

While ! TRBC->(Eof())

   If Reclock("TRB3",.T.)
      TRB3->TRB_EMP   := _aTarget[TRBC->(Recno())]
      TRB3->TRB_ATR   := TRBC->SALDO
      TRB3->TRB_ATRRA := TRBC->RA      
      MsUnlock()
   Endif
   
   TRBC->(DbSkip())
      
Enddo 

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³GvAVenc   |AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Grava tabela auxiliar - Titulos a Vencer                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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
User Function GvAVenc()

While ! TRBD->(Eof())

   If Reclock("TRB4",.T.)
      TRB4->TRB_EMP   := _aTarget[TRBD->(Recno())]
      TRB4->TRB_AVE   := TRBD->SALDO
      TRB4->TRB_AVERA := TRBD->RA      
      MsUnlock()
   Endif
   
   TRBD->(DbSkip())
      
Enddo 

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Aging()   |AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Impressao do Aging Semanal/Mensal                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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

User Function Aging()

Local _nTCart := 0
Local _nTJud  := 0
Local _nTCLiv := 0
Local _nTAtr  := 0
Local _ntVen  := 0
Local _nTdd1  := 0
Local _nTdd2  := 0
Local _nTdd3  := 0
Local _nTdd4  := 0
Local _nTdV1  := 0
Local _nTdV2  := 0
Local _nTdV3  := 0
Local _nTdV4  := 0
Local _nTSt1  := 0
Local _nTSt2  := 0
Local _nTv    := 0
Local _nTd    := 0

//* Chamada do Cabecalho *//

u_Agg_Cabec()

// Impressao cabeçalho 0 Primeiro relatorio
  
If _nTipAgi = 1   // Semanal
 
   _oPrint:Say(_nLin+20,100,"",_oArial10N)

   _oPrint:Line(_nLin,420,_nLin+100,420)   	// linha vertical

   _oPrint:Say(_nLin+20,620,"CARTEIRA",_oArial10N)

   _oPrint:Line(_nLin,920,_nLin+100,920)   	// linha vertical

   _oPrint:Say(_nLin+20,1070,"JUDICIAIS",_oArial10N)              

   _oPrint:Line(_nLin,1420,_nLin+100,1420)   	// linha vertical

   _oPrint:Say(_nLin+20,1500,"CARTEIRA LIVRE",_oArial10N)        

   _oPrint:Line(_nLin,1920,_nLin+100,1920)   	// linha vertical

   _oPrint:Say(_nLin+20,1970,"ATRASO CORRENTE",_oArial10N)
                                                         
   _oPrint:Line(_nLin,2420,_nLin+100,2420)   	// linha vertical

   _oPrint:Say(_nLin+20,2490,"TOTAL A VENCER",_oArial10N)

   _oPrint:Line(_nLin,2920,_nLin+100,2920)   	// linha vertical

   _oPrint:Say(_nLin+20,2940,"% DO ATRASO",_oArial10N)

   _oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal
   
Else    // Mensal


   _oPrint:Say(_nLin+20,0970,"VENCIDOS",_oArial10N)
   _oPrint:Say(_nLin+20,2270,"A VENCER",_oArial10N)
   
   _oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal   

   _oPrint:Say(_nLin+20,100,"",_oArial10N)

   _oPrint:Line(_nLin,480,_nLin+100,480)   	// linha vertical

   _oPrint:Say(_nLin+20,520,"ATE "+_dD1+" DIAS",_oArial08N)

   _oPrint:Line(_nLin,750,_nLin+100,750)   	// linha vertical

   _oPrint:Say(_nLin+20,770,_dD1+" A "+_dD2+" DIAS",_oArial08N)              

   _oPrint:Line(_nLin,1020,_nLin+100,1020)   	// linha vertical

   _oPrint:Say(_nLin+20,1040,_dD2+ " A "+_dD3+ " DIAS",_oArial08N)        

   _oPrint:Line(_nLin,1290,_nLin+100,1290)   	// linha vertical

   _oPrint:Say(_nLin+20,1305,"MAIS DE "+_dD3+" DIAS",_oArial08N)
   
   _oPrint:Line(_nLin,1560,_nLin+100,1560)   	// linha vertical
   
   _oPrint:Say(_nLin+20,1590,"SUB-TOTAL",_oArial08N)
   
   _oPrint:Line(_nLin,1830,_nLin-100,1830)   	// linha vertical
   _oPrint:Line(_nLin,1830,_nLin+100,1830)   	// linha vertical
   _oPrint:Line(_nLin,1820,_nLin-100,1820)   	// linha vertical
   _oPrint:Line(_nLin,1820,_nLin+100,1820)   	// linha vertical

   _oPrint:Say(_nLin+20,1850,"ATE "+_dD1+" DIAS",_oArial08N)

   _oPrint:Line(_nLin,2100,_nLin+100,2100)   	// linha vertical

   _oPrint:Say(_nLin+20,2110,_dD1+" A "+_dD2+" DIAS",_oArial08N)              

   _oPrint:Line(_nLin,2370,_nLin+100,2370)   	// linha vertical

   _oPrint:Say(_nLin+20,2390,_dD2+ " A "+_dD3+ " DIAS",_oArial08N)        

   _oPrint:Line(_nLin,2640,_nLin+100,2640)   	// linha vertical

   _oPrint:Say(_nLin+20,2655,"MAIS DE "+_dD3+" DIAS",_oArial08N)

   _oPrint:Line(_nLin,2910,_nLin+100,2910)   	// linha vertical

   _oPrint:Say(_nLin+20,2930,"SUB-TOTAL",_oArial08N)
    
   _oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal   
   
Endif   


// Impressao dos dados - Primeiro relatorio

For _n3 := 1 to len(_aTarget)

   If _nTipAgi == 1 // Relatorio Semanal

      _nCartLiv := 0
   
      _oPrint:Say(_nLin+15,100,_aTarget[_n3],_oArial10N)
   
      _oPrint:Line(_nLin,420,_nLin+100,420)   	// linha vertical

      DbselectArea("TRB1")
      If DbSeek(alltrim(_aTarget[_n3]))
   
         _oPrint:Say(_nLin+15,570,Transform(TRB1->TRB_CAR-TRB1->TRB_CARRA,"@R 999,999,999.99"),_oArial10N)
         
      Endif
   
      _oPrint:Line(_nLin,920,_nLin+100,920)   	// linha vertical      
   
      _nTCart+=TRB1->TRB_CAR-TRB1->TRB_CARRA
      
      DbselectArea("TRB2")
      DbSetOrder(1)   
      If DbSeek(alltrim(_aTarget[_n3]))
   
        _oPrint:Say(_nLin+15,1070,Transform(TRB2->TRB_JUD-TRB2->TRB_JUDRA,"@R 999,999,999.99"),_oArial10N)
                  
      Endif 

      _oPrint:Line(_nLin,1420,_nLin+100,1420)   	// linha vertical      
   
      _nTjud+=TRB2->TRB_JUD-TRB2->TRB_JUDRA

      _nCartLiv := (TRB1->TRB_CAR-TRB1->TRB_CARRA)-(TRB2->TRB_JUD-TRB2->TRB_JUDRA)

      _oPrint:Say(_nLin+15,1570,Transform(_nCartLiv,"@R 999,999,999.99"),_oArial10N)   
   
      _oPrint:Line(_nLin,1920,_nLin+100,1920)   	// linha vertical   
      
      _nTcliv+=_nCartLiv
   
      DbselectArea("TRB3")
      DbSetOrder(1)   
      If DbSeek(alltrim(_aTarget[_n3]))
   
         _oPrint:Say(_nLin+15,2070,Transform(TRB3->TRB_ATR-TRB3->TRB_ATRRA,"@R 999,999,999.99"),_oArial10N)
         
      Endif
   
      _nTAtr+=(TRB3->TRB_ATR-TRB3->TRB_ATRRA)
   
      _oPrint:Line(_nLin,2420,_nLin+100,2420)   	// linha vertical   
   
      DbselectArea("TRB4")
      DbSetOrder(1)      
      If DbSeek(alltrim(_aTarget[_n3]))
   
         _oPrint:Say(_nLin+15,2570,Transform(TRB4->TRB_AVE-TRB4->TRB_AVERA,"@R 999,999,999.99"),_oArial10N)
        
      Endif 

      _nTVen+=TRB4->TRB_AVE-TRB4->TRB_AVERA   
      
      _oPrint:Line(_nLin,2920,_nLin+100,2920)   	// linha vertical   
      
      // so imprime quando o aging for semanal
    
      _oPrint:Say(_nLin+15,2970,Transform(((TRB3->TRB_ATR-TRB3->TRB_ATRRA)/_nCartLiv)*100,"@R 999,999,999.99"),_oArial10N)  

      
      _oPrint:Line(_nLin+=60,0080,_nLin,3200)   	// linha horizontal   
      
   Endif
      
Next

If _nTipAgi = 2

    // a Vencer
         
     _nLinAnt := _nLin 
     _aTv     := {}
     _aTd     := {}
     
     DbSelectArea("TRVA")
     DbGotop()
     While ! TRVA->(Eof())
     
       _nPtv := Ascan(_aTv, { |x,y| x[1] == TRVA->EMP } )
       
       If _nPtv > 0
       
          _aTv[_nPtv][2]+=(TRVA->SALDO-TRVA->RA)
          
       Else 
       
          Aadd(_aTv, {TRVA->EMP,TRVA->SALDO-TRVA->RA,0,0,0})
          
       Endif   
  
       _oPrint:Say(_nLin+15,100,TRVA->EMP,_oArial08N)
   
       _oPrint:Line(_nLin,480,_nLin+100,480)   	// linha vertical

       _oPrint:Say(_nLin+15,520,Transform(TRVA->SALDO-TRVA->RA,"@R 999,999,999.99"),_oArial08N)
         
       _oPrint:Line(_nLin,750,_nLin+100,750)   	// linha vertical   
         
       _nTdv1+=TRVA->SALDO-TRVA->RA
      
       _oPrint:Line(_nLin+50,0080,_nLin+50,750)   	// linha horizontal         
       
       TRVA->(DbSkip())
      
       _nLin+=50
      
    Enddo  
      
    _nLin := _nLinAnt
      
    DbSelectArea("TRVB")
    DbGotop()
    While ! TRVB->(Eof())


       _nPtv := Ascan(_aTv, { |x,y| x[1] == TRVB->EMP } )
       
       If _nPtv > 0
       
          _aTv[_nPtv][2]+=(TRVB->SALDO-TRVB->RA)
          
       Else 
       
          Aadd(_aTv, {TRVB->EMP,0,TRVB->SALDO-TRVB->RA,0,0})
          
       Endif   

       _oPrint:Say(_nLin+15,770,Transform(TRVB->SALDO-TRVB->RA,"@R 999,999,999.99"),_oArial08N)
                  
       _oPrint:Line(_nLin,1020,_nLin+100,1020)   	// linha vertical      
   
       _nTdv2+=TRVB->SALDO-TRVB->RA
       
       _oPrint:Line(_nLin+50,0750,_nLin+50,1020)   	// linha horizontal         
      
       TRVB->(DbSkip())
      
       _nLin+=50
      
    Enddo  

    _nLin := _nLinAnt
      
    DbSelectArea("TRVC")
    DbGotop()
 
    While ! TRVC->(Eof())

       _nPtv := Ascan(_aTv, { |x,y| x[1] == TRVC->EMP } )
       
       If _nPtv > 0
       
          _aTv[_nPtv][2]+=(TRVC->SALDO-TRVC->RA)
          
       Else 
       
          Aadd(_aTv, {TRVC->EMP,0,0,TRVC->SALDO-TRVC->RA,0})
          
       Endif   

       _oPrint:Say(_nLin+15,1040,Transform(TRVC->SALDO-TRVC->RA,"@R 999,999,999.99"),_oArial08N)

       _nTdv3+=TRVC->SALDO-TRVC->RA
   
       _oPrint:Line(_nLin,1290,_nLin+100,1290)   	// linha vertical   
       
       _oPrint:Line(_nLin+50,1020,_nLin+50,1290)   	// linha horizontal                
      
       TRVC->(DbSkip())
       
       _nLin+=50
       
    Enddo     
   
    _nLin := _nLinAnt 
      
    DbSelectArea("TRVD")
    DbGotop()

    While ! TRVD->(Eof())

       _nPtv := Ascan(_aTv, { |x,y| x[1] == TRVD->EMP } )
       
       If _nPtv > 0
       
          _aTv[_nPtv][2]+=(TRVD->SALDO-TRVD->RA)
          
       Else 
       
          Aadd(_aTv, {TRVB->EMP,0,0,0,TRVD->SALDO-TRVD->RA})
          
       Endif   

        _oPrint:Say(_nLin+15,1305,Transform(TRVD->SALDO-TRVD->RA,"@R 999,999,999.99"),_oArial08N)

        _nTdv4+=TRVD->SALDO-TRVD->RA   

        _oPrint:Line(_nLin+50,1290,_nLin+50,1830)   	// linha horizontal         
         
        TRVD->(DbSkip())

        
        _nLin+=50       
      
    Enddo 

    _nLin := _nLinAnt 
        
    _nTtv := 0
    
    For _nX := 1 to len(_aTv)
                  
        _nTtv := 0
        
        _nTtv+= _aTv[_nx][2]+_aTv[_nx][3]+_aTv[_nx][4]+_aTv[_nx][5]
    
       	_oPrint:Line(_nLin,1560,_nLin+100,1560)   	// linha vertical

    	_oPrint:Say(_nLin+15,1590,Transform(_nTtv,"@R 999,999,999.99"),_oArial08N)
    	
    	_nlin+=50 
    	
   
    Next

    // Vencidos
    
     _nLin := _nLinAnt 
     DbSelectArea("TRBA")
     DbGotop()
     While ! TRBA->(Eof())
  
       _nPtd := Ascan(_aTd, { |x,y| x[1] == TRBA->EMP } )
       
       If _nPtd > 0
       
          _aTd[_nPtd][2]+=(TRBA->SALDO-TRBA->RA)
          
       Else 
       
          Aadd(_aTd, {TRBA->EMP,TRBA->SALDO-TRBA->RA,0,0,0})
          
       Endif   

       _oPrint:Line(_nLin,1830,_nLin+100,1830)   	// linha vertical
       _oPrint:Line(_nLin,1820,_nLin+100,1820)   	// linha vertical

       _oPrint:Say(_nLin+15,1850,Transform(TRBA->SALDO-TRBA->RA,"@R 999,999,999.99"),_oArial08N)
         
       _nTdd1+=TRBA->SALDO-TRBA->RA
      
       _oPrint:Line(_nLin+50,1830,_nLin+50,2100)   	// linha horizontal         
       
       TRBA->(DbSkip())
      
       _nLin+=50
      
    Enddo  
      
    _nLin := _nLinAnt
      
    DbSelectArea("TRBB")
    DbGotop()
    While ! TRBB->(Eof())

       _nPtd := Ascan(_aTd, { |x,y| x[1] == TRBB->EMP } )
       
       If _nPtd > 0
       
          _aTd[_nPtd][2]+=(TRBB->SALDO-TRBB->RA)
          
       Else 
       
          Aadd(_aTd, {TRBA->EMP,0,TRBB->SALDO-TRBB->RA,0,0})
          
       Endif   

       _oPrint:Say(_nLin+15,2120,Transform(TRBB->SALDO-TRBB->RA,"@R 999,999,999.99"),_oArial08N)
       
       _oPrint:Line(_nLin,2100,_nLin+100,2100)   	// linha vertical                 
       
       _nTdd2+=TRBB->SALDO-TRBB->RA
       
       _oPrint:Line(_nLin+50,2100,_nLin+50,2370)   	// linha horizontal         
      
       TRBB->(DbSkip())
      
       _nLin+=50
      
    Enddo  

    _nLin := _nLinAnt
      
    DbSelectArea("TRBC")
    DbGotop()
 
    While ! TRBC->(Eof())
    
       _nPtd := Ascan(_aTd, { |x,y| x[1] == TRBC->EMP } )
       
       If _nPtd > 0
       
          _aTd[_nPtd][2]+=(TRBC->SALDO-TRBC->RA)
          
       Else 
       
          Aadd(_aTd, {TRBC->EMP,0,0,TRBC->SALDO-TRBC->RA,0})
          
       Endif   

       _oPrint:Say(_nLin+15,2390,Transform(TRBC->SALDO-TRBC->RA,"@R 999,999,999.99"),_oArial08N)

       _nTdd3+=TRBC->SALDO-TRBC->RA
   
       _oPrint:Line(_nLin,2370,_nLin+100,2370)   	// linha vertical   
       
       _oPrint:Line(_nLin+50,2100,_nLin+50,2640)   	// linha horizontal                
      
       TRBC->(DbSkip())
       
       _nLin+=50
       
    Enddo     
   
    _nLin := _nLinAnt 
      
    DbSelectArea("TRBD")
    DbGotop()

    While ! TRBD->(Eof())


       _nPtd := Ascan(_aTd, { |x,y| x[1] == TRBD->EMP } )
       
       If _nPtd > 0
       
          _aTd[_nPtd][2]+=(TRBD->SALDO-TRBD->RA)
          
       Else 
       
          Aadd(_aTd, {TRBD->EMP,0,0,0,TRBD->SALDO-TRBD->RA,0})
          
       Endif   

        _oPrint:Say(_nLin+15,2655,Transform(TRBD->SALDO-TRBD->RA,"@R 999,999,999.99"),_oArial08N)
        
        _nTdd4+=TRBD->SALDO-TRBD->RA   
        
       _oPrint:Line(_nLin,2640,_nLin+100,2640)   	// linha vertical           

        _oPrint:Line(_nLin+50,2640,_nLin+50,3200)  	// linha horizontal         
         
        TRBD->(DbSkip())


       _nLin+=50       
      
    Enddo 
    
    _nLin := _nLinAnt 
        
    _nTtd := 0
    
    For _nX := 1 to len(_aTd)
                  
        _nTtd := 0
        
        _nTtd+= _aTd[_nx][2]+_aTd[_nx][3]+_aTd[_nx][4]+_aTd[_nx][5]
    
       	_oPrint:Line(_nLin,2910,_nLin+100,2910)   	// linha vertical

    	_oPrint:Say(_nLin+15,2930,Transform(_nTtd,"@R 999,999,999.99"),_oArial08N)
    	
    	_nlin+=50 
    	
   
    Next
    
Endif

// Imprime totais (Aging Mensal / Semanal)

If _nTipAgi == 1

   _oPrint:Say(_nLin+=30,100,"TOTAL",_oArial12N)
   _oPrint:Line(_nLin,420,_nLin+80,420)   	// linha vertical   
   _oPrint:Say(_nLin,0570,Transform(_nTcart,"@R 999,999,999.99"),_oArial10N)
   _oPrint:Line(_nLin,920,_nLin+80,920)   	// linha vertical   
   _oPrint:Say(_nLin,1070,Transform(_nTjud,"@R 999,999,999.99"),_oArial10N)
   _oPrint:Line(_nLin,1420,_nLin+80,1420)   	// linha vertical   
   _oPrint:Say(_nLin,1570,Transform(_nTcliv,"@R 999,999,999.99"),_oArial10N)
   _oPrint:Line(_nLin,1920,_nLin+80,1920)   	// linha vertical   
   _oPrint:Say(_nLin,2070,Transform(_nTatr,"@R 999,999,999.99"),_oArial10N)
   _oPrint:Line(_nLin,2420,_nLin+80,2420)   	// linha vertical   
   _oPrint:Say(_nLin,2570,Transform(_nTven,"@R 999,999,999.99"),_oArial10N)
   _oPrint:Line(_nLin,2920,_nLin+80,2920)   	// linha vertical  

Else

   _oPrint:Say(_nLin+=30,100,"TOTAL",_oArial12N)
   _oPrint:Line(_nLin,480,_nLin+80,480)   	// linha vertical   
   _oPrint:Say(_nLin,0520,Transform(_nTdv1,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,750,_nLin+80,750)   	// linha vertical   
   _oPrint:Say(_nLin,770,Transform(_nTdv2,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,1020,_nLin+80,1020)   	// linha vertical   
   _oPrint:Say(_nLin,1040,Transform(_nTdv3,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,1290,_nLin+80,1290)   	// linha vertical   
   _oPrint:Say(_nLin,1305,Transform(_nTdv4,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,1560,_nLin+80,1560)   	// linha vertical   
   _oPrint:Say(_nLin,1590,Transform(_nTdv1+_nTdv2+_nTdv3+_nTdv4,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,1830,_nLin+80,1830)   	// linha vertical   
   _oPrint:Line(_nLin,1820,_nLin+80,1820)   	// linha vertical      
   _oPrint:Say(_nLin,1850,Transform(_nTdd1,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,2100,_nLin+80,2100)   	// linha vertical   
   _oPrint:Say(_nLin,2110,Transform(_nTdd2,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,2370,_nLin+80,2370)   	// linha vertical   
   _oPrint:Say(_nLin,2390,Transform(_nTdd3,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,2640,_nLin+80,2640)   	// linha vertical   
   _oPrint:Say(_nLin,2655,Transform(_nTdd4,"@R 999,999,999.99"),_oArial08N)
   _oPrint:Line(_nLin,2910,_nLin+80,2910)   	// linha vertical   
   _oPrint:Say(_nLin,2930,Transform(_nTdd1+_nTdd2+_nTdd3+_nTdd4,"@R 999,999,999.99"),_oArial08N)

Endif   
      
   _oPrint:Line(_nLin+=80,0080,_nLin,3200)   	// linha horizontal
   _oPrint:Line(_nLin+=20,0080,_nLin,3200)   	// linha horizontal


// Imprime Saldo em Aberto - Aging Semanal / Mensal

If _nTipAgi = 1 // Semanal

   DbSelectArea("TRBE")

   While ! TRBE->(Eof()) 

      _cEmp  := TRBE->EMP
      _nTvcr := 0
      _nTvcd := 0

      If _nLin >= 2300
         _oPrint:EndPage()
         u_Agg_Cabec()            
      Endif   
   
      _oPrint:Say(_nLin+=60,100,TRBE->EMP,_oArial12N)
      _oPrint:Say(_nLin,200," - SALDO EM ABERTO DE CLIENTES ",_oArial12N)
      _oPrint:Line(_nLin+=60,0080,_nLin,3200)   	// linha horizontal

      If _nLin >= 2300
         _oPrint:EndPage()
         u_Agg_Cabec()            
      Endif   
   
      _oPrint:Say(_nLin+30,100,"CLIENTES",_oArial10N)

      If _nSdVenc == 1
         _oPrint:Line(_nLin,1300,_nLin+100,1300)   	// linha vertical   
         _oPrint:Say(_nLin+30,1330,"A VENCER",_oArial10N)
      Endif   
      
      _oPrint:Line(_nLin,1600,_nLin+100,1600)   	// linha vertical   
      _oPrint:Say(_nLin+30,1625,"VENCIDOS",_oArial10N)                  
      _oPrint:Line(_nLin,1850,_nLin+100,1850)   	// linha vertical                
      _oPrint:Say(_nLin+30,1900,"OBSERVACOES ",_oArial10N)          

      _oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal
   
      While TRBE->EMP=_cEmp .and. ! TRBE->(Eof())      
  
         If _nLin+60 >= 2300
      
            _oPrint:EndPage()
         
            u_Agg_Cabec()            
         
            _oPrint:Say(_nLin+=60,100,TRBE->EMP,_oArial12N)
            _oPrint:Say(_nLin,200," - SALDO EM ABERTO DE CLIENTES ",_oArial12N)
        	_oPrint:Line(_nLin+=60,0080,_nLin,3200)   	// linha horizontal
   
            _oPrint:Say(_nLin+30,100,"CLIENTES",_oArial10N)

         	If _nSdVenc == 1
                _oPrint:Line(_nLin,1300,_nLin+100,1300)   	// linha vertical   
                _oPrint:Say(_nLin+30,1330,"A VENCER",_oArial10N)
      	    Endif   
      
      	    _oPrint:Line(_nLin,1600,_nLin+100,1600)   	// linha vertical   
      	    _oPrint:Say(_nLin+30,1625,"VENCIDOS",_oArial10N)                  

		    _oPrint:Line(_nLin,1850,_nLin+100,1850)   	// linha vertical                
   		    _oPrint:Say(_nLin+30,1900,"OBSERVACOES",_oArial10N)          

      	    _oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal
      	 
         Endif
       
         If (TRBE->SALDO_VER-TRBE->RA_VER) > 0  .or. (TRBE->SALDO_VED-TRBE->RA_VED) > 0
       
            If _nSdVenc == 1
               _oPrint:Line(_nLin,1300,_nLin+60,1300)   	// linha vertical   
               If (TRBE->SALDO_VER-TRBE->RA_VER) > 0 
                  _oPrint:Say(_nLin+15,1330,Transform(TRBE->SALDO_VER-TRBE->RA_VER,"@R 999,999,999.99"),_oArial08N)
                  _nTvcr+=TRBE->SALDO_VER-TRBE->RA_VER
               Endif
            Endif   
       
            _oPrint:Line(_nLin,1600,_nLin+60,1600)   	// linha vertical          
            If (TRBE->SALDO_VED-TRBE->RA_VED) > 0          
               _oPrint:Say(_nLin+15,1655,Transform(TRBE->SALDO_VED-TRBE->RA_VED,"@R 999,999,999.99"),_oArial08N)  
               _nTvcd+=TRBE->SALDO_VED-TRBE->RA_VED                     

            Endif  
            
            If _nSdVenc == 2 .and. (TRBE->SALDO_VED-TRBE->RA_VED) > 0
               _oPrint:Say(_nLin+15,100,TRBE->E1_NOMCLI,_oArial08N)    
               _oPrint:Line(_nLin,1850,_nLin+60,1850)   	// linha vertical                
               _oPrint:Say(_nLin+15,1900,TRBE->A1_OBSFIN,_oArial08N)          
               _nLin+=60                                   
               
            ElseIF (TRBE->SALDO_VED-TRBE->RA_VED) > 0 .or. (TRBE->SALDO_VER-TRBE->RA_VER) > 0  .and. _nSdVenc == 1  
               _oPrint:Say(_nLin+15,100,TRBE->E1_NOMCLI,_oArial08N)    
               _oPrint:Line(_nLin,1850,_nLin+60,1850)   	// linha vertical                
               _oPrint:Say(_nLin+15,1900,TRBE->A1_OBSFIN,_oArial08N)          
               _nLin+=60                                   

            Endif   

            If _nLin <= 2300
               _oPrint:Line(_nLin,0080,_nLin,3200)   	// linha horizontal       
            Endif
         
         Endif   
       
         TRBE->(DbSkip())
         
      Enddo
   
      If _nLin >= 2200
         _oPrint:EndPage()
         u_Agg_Cabec()            
      Endif   
   
      _oPrint:Say(_nLin+=60,100,"TOTAL",_oArial12N)
      
      If _nSdVenc == 1       
         _oPrint:Line(_nLin-60,1300,(_nLin-60)+120,1300)   	// linha vertical   
         _oPrint:Say(_nLin,1330,Transform(_nTvcr,"@R 999,999,999.99"),_oArial10N)
      Endif   
      
      _oPrint:Say(_nLin,1625,Transform(_nTvcd,"@R 999,999,999.99"),_oArial10N)  
      _oPrint:Line(_nLin-60,1600,(_nLin-60)+120,1600)   	// linha vertical          
      _oPrint:Line(_nLin-60,1850,(_nLin-60)+120,1850)   	// linha vertical                  
      _oPrint:Line(_nLin+=60,0080,_nLin,3200)   	// linha horizontal  
      _oPrint:Line(_nLin+=20,0080,_nLin,3200)   	// linha horizontal  
   
   Enddo      
   
Else // Mensal

   DbSelectArea("TRBE")

   While ! TRBE->(Eof()) 

      _cEmp  := TRBE->EMP
      _nTdd1 := 0
      _nTdd2 := 0
      _nTdd3 := 0
      _nTdd4 := 0
      _nTdv1 := 0
      _nTdv2 := 0
      _nTdv3 := 0
      _nTdv4 := 0
      _nStot := 0
      
      If _nLin >= 2300
         _oPrint:EndPage()
         u_Agg_Cabec()            
      Endif   
   
      _oPrint:Say(_nLin+=60,100,TRBE->EMP,_oArial12N)
      _oPrint:Say(_nLin,200," - SALDO EM ABERTO DE CLIENTES ",_oArial12N)
      _oPrint:Line(_nLin+=60,0080,_nLin,3200)   	// linha horizontal

      If _nLin >= 2300
         _oPrint:EndPage()
         u_Agg_Cabec()            
      Endif   

      _oPrint:Say(_nLin+20,0970,"VENCIDOS",_oArial10N)
      _oPrint:Say(_nLin+20,2270,"A VENCER",_oArial10N)
   
      _oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal   
   
      _oPrint:Say(_nLin+30,100,"CLIENTES",_oArial08N)
      
      _oPrint:Line(_nLin,480,_nLin+100,480)   	// linha vertical

      _oPrint:Say(_nLin+20,520,"ATE "+_dD1+" DIAS",_oArial08N)    
      
      _oPrint:Line(_nLin,750,_nLin+100,750)   	// linha vertical

      _oPrint:Say(_nLin+20,770,_dD1+" A "+_dD2+" DIAS",_oArial08N)              

      _oPrint:Line(_nLin,1020,_nLin+100,1020)   	// linha vertical

      _oPrint:Say(_nLin+20,1040,_dD2+ " A "+_dD3+ " DIAS",_oArial08N)        

      _oPrint:Line(_nLin,1290,_nLin+100,1290)   	// linha vertical

      _oPrint:Say(_nLin+20,1305,"MAIS DE "+_dD3+" DIAS",_oArial08N)
      
      _oPrint:Line(_nLin,1560,_nLin+100,1560)   	// linha vertical

      _oPrint:Say(_nLin+20,1590,"SUB-TOTAL ",_oArial08N)

      _oPrint:Line(_nLin,1830,_nLin+100,1830)   	// linha vertical
      _oPrint:Line(_nLin,1830,_nLin-100,1830)   	// linha vertical      
      _oPrint:Line(_nLin,1820,_nLin+100,1820)   	// linha vertical
      _oPrint:Line(_nLin,1820,_nLin-100,1820)   	// linha vertical      
      
      _oPrint:Say(_nLin+20,1850,"ATE "+_dD1+" DIAS",_oArial08N)    
      
      _oPrint:Line(_nLin,2100,_nLin+100,2100)   	// linha vertical

      _oPrint:Say(_nLin+20,2120,_dD1+" A "+_dD2+" DIAS",_oArial08N)              

      _oPrint:Line(_nLin,2370,_nLin+100,2370)   	// linha vertical

      _oPrint:Say(_nLin+20,2390,_dD2+ " A "+_dD3+ " DIAS",_oArial08N)        

      _oPrint:Line(_nLin,2640,_nLin+100,2640)   	// linha vertical

      _oPrint:Say(_nLin+20,2655,"MAIS DE "+_dD3+" DIAS",_oArial08N)

      _oPrint:Line(_nLin,2910,_nLin+100,2910)   	// linha vertical

      _oPrint:Say(_nLin+20,2940,"SUB-TOTAL",_oArial08N)

      _oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal
   
      While TRBE->EMP=_cEmp .and. ! TRBE->(Eof())      
  
         If _nLin+60 >= 2300
      
            _oPrint:EndPage()
         
            u_Agg_Cabec()            
            
      		_oPrint:Say(_nLin+20,0970,"VENCIDOS",_oArial10N)
		    _oPrint:Say(_nLin+20,2270,"A VENCER",_oArial10N)
   
      		_oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal   
   
      		_oPrint:Say(_nLin+30,100,"CLIENTES",_oArial08N)
      
      		_oPrint:Line(_nLin,480,_nLin+100,480)   	// linha vertical

      		_oPrint:Say(_nLin+20,520,"ATE "+_dD1+" DIAS",_oArial08N)    
      
      		_oPrint:Line(_nLin,750,_nLin+100,750)   	// linha vertical

      		_oPrint:Say(_nLin+20,770,_dD1+" A "+_dD2+" DIAS",_oArial08N)              

      		_oPrint:Line(_nLin,1020,_nLin+100,1020)   	// linha vertical

      		_oPrint:Say(_nLin+20,1040,_dD2+ " A "+_dD3+ " DIAS",_oArial08N)        

      		_oPrint:Line(_nLin,1290,_nLin+100,1290)   	// linha vertical

      		_oPrint:Say(_nLin+20,1305,"MAIS DE "+_dD3+" DIAS",_oArial08N)
      
      		_oPrint:Line(_nLin,1560,_nLin+100,1560)   	// linha vertical

      		_oPrint:Say(_nLin+20,1590,"SUB-TOTAL ",_oArial08N)

      		_oPrint:Line(_nLin,1830,_nLin+100,1830)   	// linha vertical
      		_oPrint:Line(_nLin,1830,_nLin-100,1830)   	// linha vertical      
      		_oPrint:Line(_nLin,1820,_nLin+100,1820)   	// linha vertical
      		_oPrint:Line(_nLin,1820,_nLin-100,1820)   	// linha vertical      
      
      		_oPrint:Say(_nLin+20,1850,"ATE "+_dD1+" DIAS",_oArial08N)    
      
      		_oPrint:Line(_nLin,2100,_nLin+100,2100)   	// linha vertical

      		_oPrint:Say(_nLin+20,2120,_dD1+" A "+_dD2+" DIAS",_oArial08N)              

      		_oPrint:Line(_nLin,2370,_nLin+100,2370)   	// linha vertical

      		_oPrint:Say(_nLin+20,2390,_dD2+ " A "+_dD3+ " DIAS",_oArial08N)        

      		_oPrint:Line(_nLin,2640,_nLin+100,2640)   	// linha vertical

      		_oPrint:Say(_nLin+20,2655,"MAIS DE "+_dD3+" DIAS",_oArial08N)

      		_oPrint:Line(_nLin,2910,_nLin+100,2910)   	// linha vertical

      		_oPrint:Say(_nLin+20,2930,"SUB-TOTAL",_oArial08N)


      		_oPrint:Line(_nLin+=100,0080,_nLin,3200)   	// linha horizontal
      	 
         Endif

         _oPrint:Line(_nLin,480,_nLin+60,480)   	// linha vertical   
         _oPrint:Line(_nLin,750,_nLin+60,750)   	// linha vertical
      	 _oPrint:Line(_nLin,1020,_nLin+60,1020)   	// linha vertical
      	 _oPrint:Line(_nLin,1290,_nLin+60,1290)   	// linha vertical      		       
      	 _oPrint:Line(_nLin,1560,_nLin+60,1560)   	// linha vertical      		             	 
      	 _oPrint:Line(_nLin,1830,_nLin+60,1830)   	// linha vertical      		             	       	 
      	 _oPrint:Line(_nLin,1820,_nLin+60,1820)   	// linha vertical      		             	       	 
      	 _oPrint:Line(_nLin,2100,_nLin+60,2100)   	// linha vertical      		             	 
       	 _oPrint:Line(_nLin,2370,_nLin+60,2370)   	// linha vertical      		             	 
      	 _oPrint:Line(_nLin,2640,_nLin+60,2640)   	// linha vertical      		             	 
      	 _oPrint:Line(_nLin,2910,_nLin+60,2910)   	// linha vertical      		             	       	       	 
      	 
      	 _nStot := 0
      	 
         _oPrint:Say(_nLin+15,1840,Transform(TRBE->SALDO_DD1-TRBE->RA_DD1,"@R 999,999,999.99"),_oArial08N)
         _nTdd1+=TRBE->SALDO_DD1-TRBE->RA_DD1
            
         _oPrint:Say(_nLin+15,2110,Transform(TRBE->SALDO_DD2-TRBE->RA_DD2,"@R 999,999,999.99"),_oArial08N)
         _nTdd2+=TRBE->SALDO_DD2-TRBE->RA_DD2   
            
         _oPrint:Say(_nLin+15,2380,Transform(TRBE->SALDO_DD3-TRBE->RA_DD3,"@R 999,999,999.99"),_oArial08N)
         _nTdd3+=TRBE->SALDO_DD3-TRBE->RA_DD3   
            
         _oPrint:Say(_nLin+15,2650,Transform(TRBE->SALDO_DD4-TRBE->RA_DD4,"@R 999,999,999.99"),_oArial08N)
         _nTdd4+=TRBE->SALDO_DD4-TRBE->RA_DD4
         
         _nStot+=(TRBE->SALDO_DD1-TRBE->RA_DD1)+(TRBE->SALDO_DD2-TRBE->RA_DD2)+(TRBE->SALDO_DD3-TRBE->RA_DD3)+(TRBE->SALDO_DD4-TRBE->RA_DD4)   
         
         _oPrint:Say(_nLin+15,2920,Transform(_nStot,"@R 999,999,999.99"),_oArial08N)
           
         _oPrint:Say(_nLin+15,100,TRBE->E1_NOMCLI,_oArial08N)    
         
         _nPos := Ascan(_Atrve,{|x,y| x[1]+x[2] == TRBE->EMP+TRBE->E1_NOMCLI})    
         
         _nStot := 0
               
         If _nPos > 0
         
            _oPrint:Say(_nLin+15,510,Transform(_Atrve[_nPOS,3]-_Atrve[_nPos,4],"@R 999,999,999.99"),_oArial08N)
         	_nTdv1+=_Atrve[_nPOS,3]-_Atrve[_nPos,4]
            
         	_oPrint:Say(_nLin+15,760,Transform(_Atrve[_nPOS,5]-_Atrve[_nPos,6],"@R 999,999,999.99"),_oArial08N)
         	_nTdv2+=_Atrve[_nPOS,5]-_Atrve[_nPos,6]
            
         	_oPrint:Say(_nLin+15,1030,Transform(_Atrve[_nPOS,7]-_Atrve[_nPos,8],"@R 999,999,999.99"),_oArial08N)
         	_nTdv3+=_Atrve[_nPOS,7]-_Atrve[_nPos,8]
            
         	_oPrint:Say(_nLin+15,1300,Transform(_Atrve[_nPOS,9]-_Atrve[_nPos,10],"@R 999,999,999.99"),_oArial08N)
         	_nTdv4+=_Atrve[_nPOS,9]-_Atrve[_nPos,10]
         	
         	_nStot+=(_Atrve[_nPOS,3]-_Atrve[_nPos,4])+(_Atrve[_nPOS,5]-_Atrve[_nPos,6])+(_Atrve[_nPOS,7]-_Atrve[_nPos,8])+(_Atrve[_nPOS,9]-_Atrve[_nPos,10])
         	
         	_oPrint:Say(_nLin+15,1560,Transform(_nStot,"@R 999,999,999.99"),_oArial08N)
         
         Endif

         _nLin+=60                                   
         
         If _nLin <= 2300
            _oPrint:Line(_nLin,0080,_nLin,3200)   	// linha horizontal       
         Endif

         TRBE->(DbSkip())
         
      Enddo
   
      If _nLin >= 2200
         _oPrint:EndPage()
         u_Agg_Cabec()            
      Endif   
   
      _oPrint:Say(_nLin+=60,100,"TOTAL",_oArial12N)

      _oPrint:Say(_nLin+15,510,Transform(_nTdv1,"@R 999,999,999.99"),_oArial08N)

      _oPrint:Say(_nLin+15,760,Transform(_nTdv2,"@R 999,999,999.99"),_oArial08N)

      _oPrint:Say(_nLin+15,1030,Transform(_nTdv3,"@R 999,999,999.99"),_oArial08N)

      _oPrint:Say(_nLin+15,1300,Transform(_nTdv4,"@R 999,999,999.99"),_oArial08N)
      
      _nTst1+=_ntdv1+_ntdv2+_ntdv3+_ntdv4
      
      _oPrint:Say(_nLin+15,1570,Transform(_nTSt1,"@R 999,999,999.99"),_oArial08N)
      
      _oPrint:Say(_nLin+15,1840,Transform(_nTdd1,"@R 999,999,999.99"),_oArial08N)

      _oPrint:Say(_nLin+15,2110,Transform(_nTdd2,"@R 999,999,999.99"),_oArial08N)

      _oPrint:Say(_nLin+15,2380,Transform(_nTdd3,"@R 999,999,999.99"),_oArial08N)

      _oPrint:Say(_nLin+15,2650,Transform(_nTdd4,"@R 999,999,999.99"),_oArial08N)
      
      _nTst2+=_ntdd1+_ntdd2+_ntdd3+_ntdd4      
      
      _oPrint:Say(_nLin+15,2920,Transform(_nTSt2,"@R 999,999,999.99"),_oArial08N)
      
      _nTst1 := 0
      _nTst2 := 0
      
      _oPrint:Line(_nLin-60,0480,(_nLin-60)+120,0480)   	// linha vertical
      _oPrint:Line(_nLin-60,0750,(_nLin-60)+120,0750)   	// linha vertical
      _oPrint:Line(_nLin-60,1020,(_nLin-60)+120,1020)   	// linha vertical
      _oPrint:Line(_nLin-60,1290,(_nLin-60)+120,1290)   	// linha vertical      		       
      _oPrint:Line(_nLin-60,1560,(_nLin-60)+120,1560)   	// linha vertical      		             	 
      _oPrint:Line(_nLin-60,1830,(_nLin-60)+120,1830)   	// linha vertical      		             	       
      _oPrint:Line(_nLin-60,1820,(_nLin-60)+120,1820)   	// linha vertical      		             	       
      _oPrint:Line(_nLin-60,2100,(_nLin-60)+120,2100)   	// linha vertical      		             	 
      _oPrint:Line(_nLin-60,2370,(_nLin-60)+120,2370)   	// linha vertical      		             	 
      _oPrint:Line(_nLin-60,2640,(_nLin-60)+120,2640)   	// linha vertical      		             	       	       	 
      _oPrint:Line(_nLin-60,2910,(_nLin-60)+120,2910)   	// linha vertical      		             	       	       	 
      
      _oPrint:Line(_nLin+=60,0080,_nLin,3200)   	// linha horizontal  
      _oPrint:Line(_nLin+=20,0080,_nLin,3200)   	// linha horizontal  
   
   Enddo      
   
Endif

// Fecha tabelas

If _nTipAgi = 2
   TRVA->(DbCloseArea())
   TRVB->(DbCloseArea())
   TRVC->(DbCloseArea())
   TRVD->(DbCloseArea())  
   TRVE->(DbCloseArea())          
   
Else
   TRBA->(DbCloseArea())
   TRBB->(DbCloseArea())
   TRBC->(DbCloseArea())
   TRBD->(DbCloseArea())  
   TRBE->(DbCloseArea())          
   TRB1->(DbCloseArea())
   TRB2->(DbCloseArea())
   TRB3->(DbCloseArea())
   TRB4->(DbCloseArea())  

Endif   

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Agg_Cabec |AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Impressao do Cabecalho                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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
User Function Agg_cabec()

_oPrint:StartPage() 

_nLin := 100
_nPag+=1

_oPrint:Box(_nLin,0080,2300 ,3200,_open)   // Box //Alberto - 29/10/14
//_oPrint:Box(_nLin,0080,2300 ,3200)   // Box

If _nTipAgi = 1
   _oPrint:Say(_nLin+150,1500,"AGING SEMANAL",_oArial12N) 
Else   
   _oPrint:Say(_nLin+150,1500,"AGING MENSAL",_oArial12N) 
Endif
   
_oPrint:SayBitmap(_nLin+80,120, _cStartPath+"c2.bmp",200,200) // Busca logo do rootpath

_oPrint:Say(_nLin+150,2960,"Pagina :",_oArial08N) 
_oPrint:Say(_nLin+150,3060,Transform(_nPag,"@R 999"),_oArial08N) 

_oPrint:Say(_nLin+200,2960,"Data   :",_oArial08N) 
_oPrint:Say(_nLin+200,3060,dtoc(ddatabase),_oArial08N) 

_oPrint:Line(_nLin+=300,0080,_nLin,3200)   	// linha horizontal

Return
       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³AMVencer()|AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Query's para o Aging Mensal a vencer                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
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
User Function AMVencer()

_dRefi1  := _dRefi
_dRefid1 := _dRefi1+Val(_dd1)
_dRefid2 := _dRefi1+Val(_dd2)
_dRefid3 := _dRefi1+Val(_dd3)

For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           
   
   // Query - (Aging Mensal) - Ate primeira data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable) 
   // ALEX BORGES - 16/09/15 - Chamado 330525
   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( " 
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "                   //Michele Silva - 10/04/2012: trocado o operador de >= para <=  Cristiane: Troquei para >
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR "         //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5"   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') "   //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefi1)+"' AND '"+Dtos(_dRefid1)+"' " 
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_AGING <> '2' "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "

      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRBA", .F., .F. )

_aTable := {}                                                                    

For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           

  // Query - (Aging Mensal) - De primeira data de referencia ate segunda data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)
   
   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "             //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR "   //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5 "   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA >  '"+Dtos(_dRefi)+"') "  //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefid1+1)+"' AND '"+Dtos(_dRefid2)+"' " 
   _cQuery += " AND E1_AGING <> '2' "
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' " 
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "
   
      If _n2 < len(_aTable)
          _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRBB", .F., .F. )

_aTable := {}  

For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           
   
  // Query - (Aging Mensal) - De segunda data de referencia ate terceira data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)
   
   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "              //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR "    //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5 "   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2  "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') "  //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefid2+1)+"' AND '"+Dtos(_dRefid3)+"' " 
   _cQuery += " AND E1_AGING <> '2' "
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "
   
      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRBC", .F., .F. )

_aTable := {}                                                                          
For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           
   
  // Query - (Aging Mensal) - Acima da terceira data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)
   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "			//Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
   _cQuery += " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR "  //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5"   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') " //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA > '"+Dtos(_dRefid3+1)+"'"   
   _cQuery += " AND E1_AGING <> '2' "
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "
   
      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRBD", .F., .F. )

For _n1:=1 to len(_aTarget)

// Query - (Aging Mensal) - Saldo em aberto - considerando as datas de referencia
_cQuery := ''      
                
For _n2:=1 to len(_aTable)

 _cQuery+= " SELECT  '"+_aTarget[_n2]+"' AS EMP,E1_NOMCLI,SUM(RA_DD1) AS RA_DD1,SUM(SALDO_DD1) AS SALDO_DD1,SUM(RA_DD2) AS RA_DD2,SUM(SALDO_DD2) AS SALDO_DD2,SUM(RA_DD3) AS RA_DD3,SUM(SALDO_DD3) AS SALDO_DD3,SUM(RA_DD4) AS RA_DD4,SUM(SALDO_DD4) AS SALDO_DD4 "  
 _cQuery+= " FROM(SELECT E1_NOMCLI,E1_TIPO,E1_VENCREA, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefi)+"' AND '"+Dtos(_dRefid1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA_DD1, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefi)+"' AND '"+Dtos(_dRefid1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD1, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid1+1)+"' AND '"+Dtos(_dRefid2)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA_DD2, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid1+1)+"' AND '"+Dtos(_dRefid2)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD2, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid2+1)+"' AND '"+Dtos(_dRefid3)+"' THEN SUM(E1_SALDO  + E5_VALOR) ELSE 0 END RA_DD3, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid2+1)+"' AND '"+Dtos(_dRefid3)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD3, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA > '"+Dtos(_dRefid3+1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA_DD4, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA > '"+Dtos(_dRefid3+1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD4 "
 _cQuery+= " FROM "
 _cQuery+= " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,E1_VENCREA,Sum(E5_VALOR) E5_VALOR FROM "
 _cQuery+= " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E1_VENCREA,E5_DATA,E5_TIPODOC, "
 _cQuery+= " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "              //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
 _cQuery+= " (CASE WHEN E5_DATA >  '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR "    //Michele Silva - 10/04/2012: trocado o operador de >= para <= Cristiane: Troquei para >
 _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5 " 
 _cQuery+= " ON(E5_FILIAL = E1_FILIAL "
 _cQuery+= " AND E5_PREFIXO = E1_PREFIXO "
 _cQuery+= " AND E5_NUMERO = E1_NUM "
 _cQuery+= " AND E5_PARCELA = E1_PARCELA "
 _cQuery+= " AND E5_TIPO = E1_TIPO "
 _cQuery+= " AND E5_CLIFOR = E1_CLIENTE "
 _cQuery+= " AND E5_LOJA = E1_LOJA "
 _cQuery+= " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
 _cQuery+= " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') " //Cristiane-03/05/12 trocado o operador de >= para > 
 _cQuery+= " AND E1_AGING <> '2' "
 _cQuery+= " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
 _cQuery+= " AND E1_PROTEST <> 'S' "
 _cQuery+= " AND E1_EMISSAO = M2_DATA
 _cQuery+= " AND E1_EMISSAO <= '"+Dtos(_dReff)+"' "
 _cQuery+= " AND E1.D_E_L_E_T_ <> '*' "
 _cQuery+= " AND M2.D_E_L_E_T_ <> '*' "
 _cQuery+= " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E1_VENCREA,E5_DATA,E5_TIPODOC) "
 _cQuery+= " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,E1_VENCREA) "
 _cQuery+= " GROUP BY E1_NOMCLI,E1_TIPO,E1_VENCREA) "
 _cQuery+= " GROUP BY E1_NOMCLI "

If _n2 < len(_aTable)
   _cQuery += " UNION ALL "
Endif   

_cQuery := ChangeQuery( _cQuery ) 

   
Next
   
Next   

dbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBE", .F., .F. )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³AMVencid()|AUTOR  ³Katia C.Cruz Bugov(JMJ)³DATA: ³ 11/05    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Query's para o Aging Mensal vencidos                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Petropar/Crown Tampas/CTA/Atoba               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia (JMJ)    ³04/04/07³ Ajustes nos totalizadores                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function AMVencid()

_aTable := {}                                                                    


_dRefi1  := _dRefi-1
_dRefid1 := _dRefi1-Val(_dd1)
_dRefid2 := _dRefi1-Val(_dd2)
_dRefid3 := _dRefi1-Val(_dd3)

For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           
   
   // Query - (Aging Mensal) - Ate primeira data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)


   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "   // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR " // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5"   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') " //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefid1)+"' AND '"+Dtos(_dRefi1)+"' " 
   _cQuery += " AND E1_AGING <> '2' " 
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "


      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRVA", .F., .F. )

_aTable := {}                                                                    

For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           

  // Query - (Aging Mensal) - De primeira data de referencia ate segunda data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)

   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - " // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR " // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5"   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') " //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefid2+1)+"' AND '"+Dtos(_dRefid1)+"' " 
   _cQuery += " AND E1_AGING <> '2' " 
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "


      If _n2 < len(_aTable)
          _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRVB", .F., .F. )

_aTable := {}                                                                                                                                        

For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           
   
  // Query - (Aging Mensal) - De segunda data de referencia ate terceira data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)


   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "  // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR " // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5"   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') " //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(_dRefid3+1)+"' AND '"+Dtos(_dRefid2)+"' " 
   _cQuery += " AND E1_AGING <> '2' "
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "

      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
   
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRVC", .F., .F. )

_aTable := {}                                                                          
For _n1:=1 to len(_aTarget)

   DbSelectArea("SX5")
   DbSeek(xFilial("SX5")+'ZC'+alltrim(_aTarget[_n1]),.T.)
   
   While ! sx5->(Eof()) .and. alltrim(sx5->x5_chave)==alltrim(_aTarget[_n1])
      aadd(_aTable, sx5->x5_descri)
      sx5->(DbSkip())
   Enddo           
   
  // Query - (Aging Mensal) - Acima da terceira data de referencia
   _cQuery := ''
   
   For _n2:=1 to len(_aTable)

   _cQuery += " SELECT '"+_aTarget[_n2]+"' AS EMP, Sum(RA) AS RA,Sum(SALDO)AS SALDO FROM ( "
   _cQuery += " SELECT E1_TIPO, "
   _cQuery += " CASE WHEN E1_TIPO IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA, "
   _cQuery += " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO "
   _cQuery += " FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,Sum(E5_VALOR) E5_VALOR FROM "
   _cQuery += " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E5_DATA,E5_TIPODOC, "
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - "  // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR " // 05/06/12 - Cristiane: Tirei o >= e deixei >
   _cQuery += " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5"   
   _cQuery += " ON(E5_FILIAL = E1_FILIAL "
   _cQuery += " AND E5_PREFIXO = E1_PREFIXO "
   _cQuery += " AND E5_NUMERO = E1_NUM "
   _cQuery += " AND E5_PARCELA = E1_PARCELA "
   _cQuery += " AND E5_TIPO = E1_TIPO "
   _cQuery += " AND E5_CLIFOR = E1_CLIENTE "
   _cQuery += " AND E5_LOJA = E1_LOJA "
   _cQuery += " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
   _cQuery += " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') " //Cristiane-03/05/12 trocado o operador de >= para > 
   _cQuery += " AND E1_VENCREA < '"+Dtos(_dRefid3+1)+"'"   
   _cQuery += " AND E1_AGING <> '2' "
   _cQuery += " AND E1_EMISSAO = M2_DATA "
   _cQuery += " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
   _cQuery += " AND E1_PROTEST <> 'S' "
   _cQuery += " AND E1_EMISSAO <= '"+Dtos(_dReff)+"'"
   _cQuery += " AND E1.D_E_L_E_T_ <> '*' "
   _cQuery += " AND M2.D_E_L_E_T_ <> '*' "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E5_DATA,E5_TIPODOC) "
   _cQuery += " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO) "
   _cQuery += " GROUP BY E1_TIPO ) "


      If _n2 < len(_aTable)
         _cQuery += " UNION ALL "
      Endif   

   Next
   
Next   
                                                                                     
_cQuery := ChangeQuery( _cQuery )
DbUseArea( .T.,"TOPCONN", TCGenQry(,,_cQuery), "TRVD", .F., .F. )

For _n1:=1 to len(_aTarget)

// Query - (Aging Mensal) - Saldo em aberto - considerando as datas de referencia
_cQuery := ''      

   
For _n2:=1 to len(_aTable)
  
 _cQuery+= " SELECT  '"+_aTarget[_n2]+"' AS EMP,E1_NOMCLI,SUM(RA_DD1) AS VDRA_D1,SUM(SALDO_DD1) AS VDSALDO_D1,SUM(RA_DD2) AS VDRA_D2,SUM(SALDO_DD2) AS VDSALDO_D2,SUM(RA_DD3) AS VDRA_D3,SUM(SALDO_DD3) AS VDSALDO_D3,SUM(RA_DD4) AS VDRA_D4,SUM(SALDO_DD4) AS VDSALDO_D4 "  
 _cQuery+= " FROM(SELECT E1_NOMCLI,E1_TIPO,E1_VENCREA, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid1)+"' AND '"+Dtos(_dRefi1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA_DD1, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid1)+"' AND '"+Dtos(_dRefi1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD1, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid2+1)+"' AND '"+Dtos(_dRefid1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA_DD2, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid2+1)+"' AND '"+Dtos(_dRefid1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD2, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid3+1)+"' AND '"+Dtos(_dRefid2)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA_DD3, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA BETWEEN '"+Dtos(_dRefid3+1)+"' AND '"+Dtos(_dRefid2)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD3, "
 _cQuery+= " CASE WHEN E1_TIPO IN ('RA ','NCC') AND E1_VENCREA < '"+Dtos(_dRefid3+1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END RA_DD4, "
 _cQuery+= " CASE WHEN E1_TIPO NOT IN ('RA ','NCC') AND E1_VENCREA < '"+Dtos(_dRefid3+1)+"' THEN SUM(E1_SALDO + E5_VALOR) ELSE 0 END SALDO_DD4 "
 _cQuery+= " FROM "
 _cQuery+= " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,E1_VENCREA,Sum(E5_VALOR) E5_VALOR FROM "
 _cQuery+= " (SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END) E1_SALDO,E1_VENCREA,E5_DATA,E5_TIPODOC, "
 _cQuery+= " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('VL') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA) ELSE 0 END) - " // 05/06/12 - Cristiane: Tirei o >= e deixei >
 _cQuery+= " (CASE WHEN E5_DATA > '"+Dtos(_dRefi)+"' AND E5_TIPODOC IN('ES') THEN SUM(E5_VALOR+E5_VLDESCO-E5_VLJUROS-E5_VLMULTA)*-1 ELSE 0 END) E5_VALOR " // 05/06/12 - Cristiane: Tirei o >= e deixei >
 _cQuery+= " FROM " +alltrim(_aTable[_n2])+" E1 LEFT JOIN SE5"+Substr(Alltrim(_aTable[_n2]),4,3)+" E5 " 
 _cQuery+= " ON(E5_FILIAL = E1_FILIAL "
 _cQuery+= " AND E5_PREFIXO = E1_PREFIXO "
 _cQuery+= " AND E5_NUMERO = E1_NUM "
 _cQuery+= " AND E5_PARCELA = E1_PARCELA "
 _cQuery+= " AND E5_TIPO = E1_TIPO "
 _cQuery+= " AND E5_CLIFOR = E1_CLIENTE "
 _cQuery+= " AND E5_LOJA = E1_LOJA "
 _cQuery+= " AND E5.D_E_L_E_T_ <> '*' ) , SM2010 M2 "
 _cQuery+= " WHERE (E1_SALDO > 0 OR E1_BAIXA > '"+Dtos(_dRefi)+"') " //Cristiane-03/05/12 trocado o operador de >= para > 
 _cQuery+= " AND E1_AGING <> '2' "
 _cQuery+= " AND E1_EMISSAO = M2_DATA "
 _cQuery+= " AND E1_TIPO NOT IN ('PR ','NCC','RA') " // RICARDO LIMA - 08/01/15
 _cQuery+= " AND E1_PROTEST <> 'S' "
 _cQuery+= " AND E1_EMISSAO <= '"+Dtos(_dReff)+"' "
 _cQuery+= " AND E1.D_E_L_E_T_ <> '*' "
 _cQuery+= " AND M2.D_E_L_E_T_ <> '*' "
 _cQuery+= " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,(CASE WHEN E1_MOEDA <> '1' THEN E1_SALDO*M2_MOEDA2 ELSE E1_SALDO END),E1_VENCREA,E5_DATA,E5_TIPODOC) "
 _cQuery+= " GROUP BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_NOMCLI,E1_LOJA,E1_SALDO,E1_VENCREA) "
 _cQuery+= " GROUP BY E1_NOMCLI,E1_TIPO,E1_VENCREA) "
 _cQuery+= " GROUP BY E1_NOMCLI "


   If _n2 < len(_aTable)
      _cQuery += " UNION ALL "
   Endif   

   _cQuery := ChangeQuery( _cQuery )
   
   Next
   
Next   

dbUseArea( .T., "TOPCONN", TCGenQry(,,_cQuery), "TRVE", .F., .F. )   
		
DbSelectArea("TRVE") 
DbGotop()

_aTRVE := {}

While ! TRVE->(EOF())

  Aadd(_aTRVE, {TRVE->EMP,TRVE->E1_NOMCLI, TRVE->VDSALDO_D1, TRVE->VDRA_D1, TRVE->VDSALDO_D2, TRVE->VDRA_D2, TRVE->VDSALDO_D3, TRVE->VDRA_D3, TRVE->VDSALDO_D4, TRVE->VDRA_D4})
  
  TRVE->(DbSkip())

Enddo  

ASort(_Atrve,,,{ |x,y| x[1]+x[2] < y[1]+y[2] } )

Return     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ACSendMail³ Autor ³ Felipe                ³ Data ³ 17/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia relatorio por e-mail                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ACSendMail

Local _cServer   := "mail.crowncork.com.br"
Local _cAccount  := SPACE(20)
Local _cEnvia    := SPACE(100)
Local _cRecebe   := SPACE(100)
Local _cPassword := SPACE(20)
Local _lEnviado  := .f.
Local _cPath     := "\RELATO\FIN\CBV\AGING\"
Local _nPag      := 1
Local _bTmp      := .T.
Local _catch     := {}
Local _cFiles    := ""
_cMensagem       := "Relatorio -  Aging Financeiro"

If MsgYesNo("Deseja Enviar o Relatorio Por E-Mail ?" ,"AVISO")
	
	@ 200,1 TO 380,380 DIALOG oACDlg TITLE OemToAnsi("Envio de Relatorio por E-mail")
	@ 02,10 TO 085,180
	@ 10,018 Say "Destinatario:"
	@ 10,058 Get _cRecebe Size 100,50
	@ 25,018 Say "Remetente:"
	@ 25,058 Get _cAccount Size 50,50
	@ 60,130 BMPBUTTON TYPE 01 ACTION Close(oACDlg)
	Activate Dialog oACDlg Centered          
	_cRecebe   := ALLTRIM(_cRecebe)
	_cAccount  := ALLTRIM(_cAccount)
	_cPassword := ALLTRIM(_cPassword)
	_cEnvia    := _cAccount + "@crowncork.com.br"
	
	If Empty(_cRecebe) .OR. Empty(_cAccount)
		MsgAlert("Nem todos os campos foram preenchidos. E-mail nao sera enviado.")
		Return
	Else
		MsgAlert("Sera enviado para " + _cRecebe)
	EndIf
	
	//DELETA TODOS ARQUIVOS EXISTENTES NO DIRETORIO
	While _bTmp
		If File (_cPath + "AGING_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			FErase(_cPath+"AGING_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			_nPag := _nPag + 1
		Else
			_bTmp := .F.
		EndIf
	End
	
	//GERA OS NOVOS ARQUIVOS
	_oPrint:SaveAllAsJpeg(_cPath+"AGING",1700,1280,200)
	
	_nPag      := 1
	_bTmp      := .T.
    
   	//INSERE TODAS AS PAGINAS NO MESMO ARRAY
    While _bTmp
		If File (_cPath + "AGING_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			AADD(_catch,_cPath + "AGING_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			_nPag := _nPag + 1
		Else
			_bTmp := .F.
		EndIf
	End

	If Empty(_catch)
		MsgAlert("Nao anexou nenhum arquivo. E-mail nao sera enviado.")
		Return
	EndIf

	CONNECT SMTP SERVER _cServer ACCOUNT _cAccount PASSWORD _cPassword Result _lConectou    

	If _lConectou
		MsgAlert("Conectado com servidor de E-Mail - " + _cServer)
	Endif   

	ConfirmMailRead( .T. )
    
    //O ANEXO NAO PODE SER UM ARRAY
    For nX:= 1 to Len(_catch) - 1
	     _cFiles := _cFiles + _catch[nX] + ","
	Next
	 _cFiles := _cFiles + _catch[nX]
	 
	SEND MAIL FROM _cEnvia;
		 TO _cRecebe;
	     SUBJECT "Relatorio - Aging Financeiro" ;
	     BODY _cMensagem ;
	     ATTACHMENT _cFiles;
		 RESULT _lEnviado  
	     
	If _lEnviado
		MsgAlert("Enviado E-Mail")
	Else
		_cMensagem := ""
		GET MAIL ERROR _cMensagem 
		Alert(_cMensagem)
	Endif

	DISCONNECT SMTP SERVER Result _lDisConectou

	If _lDisConectou
		MsgAlert("Desconectado com servidor de E-Mail - " + _cServer)
	Endif

	Return nil
Else
	Return nil
Endif

Return
