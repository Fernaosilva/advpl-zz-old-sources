#include "rwmake.ch"
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXF780   บAutor  ณM. Farineli			  บ Data ณ  23/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPonto de entrada para filtrar pedidos por Rota.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณKRMS 5.08, 6.09 e 7.10                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION KEXF780(cTipo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCheca existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			ณ
//ณ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	ณ
//ณ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local lKM468MKB := ExistBlock("KM468MKB")

local xRet      := ""
Local _aArea    := GetArea()
Local _nPedOrig := mv_par27   //Pedido(Origem) - Envelope / Produto / Ambos
Local cSpaceEnv := Space(Len(SC9->C9_ENVELO))
Local cIni      := ""
Local cFim      := ""

Default cTipo := "" 

if ctipo == "Q"  //Query
   if lpedidos
      if mv_par24 == 1 //utiliza fatura ruta
         cini  := mv_par25
         cfim  := mv_par26
         xret  := " AND SA1.A1_ROTA >= '"+cini+"' and SA1.A1_ROTA <= '"+cfim+"' "
      endif
      if _nPedOrig == 1 //envelopes
         xRet += " and SC9.C9_ENVELO <> '' "
      elseif _nPedOrig == 2 //pedidos com produtos
         xRet += " and SC9.C9_ENVELO = '' "      
      endif
   else
      if mv_par24 == 1 //utiliza fatura ruta
         cini  := mv_par25  //ruta inicial
         cfim  := mv_par26  //ruta final
         xret  := " AND SA1.A1_ROTA >= '"+cini+"' and SA1.A1_ROTA <= '"+cfim+"' "
      endif
      if _nPedOrig == 1 //envelopes
         xRet += " and SD2.D2_ENVELO <> '' "
      elseif _nPedOrig == 2 //pedidos com produtos
         xRet += " and SD2.D2_ENVELO = '' "      
      endif   
   endif
Elseif ctipo == "D"
   if lpedidos
      if mv_par24 == 1 //mv_par14 - Trazer pedidos marcados //mv_par24 - utiliza fatura ruta
         cini  := mv_par25
         cfim  := mv_par26
         xret  := " SA1->A1_ROTA >= '"+cini+"' .and. SA1->A1_ROTA <= '"+cfim+"' .And. "      
      endif
      if _nPedOrig == 1 //envelopes
         xRet += " SC9->C9_ENVELO <> '"+cSpaceEnv+"' "
      elseif _nPedOrig == 2 //pedidos com produtos
         xRet += " SC9->C9_ENVELO = '"+cSpaceEnv+"' "      
      Else
         xRet += " SC6->C6_GERANF <> 'N' "        
      endif      
   Else
      if mv_par24 == 1 //utiliza fatura ruta
         cini  := mv_par25
         cfim  := mv_par26
         xret  := " SA1->A1_ROTA >= '"+cini+"' .and. SA1->A1_ROTA <= '"+cfim+"' .And. "      
      endif      
      if _nPedOrig == 1 //envelopes
         xRet += " SD2->D2_ENVELO <> '"+cSpaceEnv+"' "
      elseif _nPedOrig == 2 //pedidos com produtos
         xRet += " SD2->D2_ENVELO = '"+cSpaceEnv+"' "
      Else  
         xRet += " SD2->D2_GERANF == 'S'"
      endif         
   endif
endif

If lKM468MKB
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณo ponto de entrada de customizacoes de erp sera	ณ
   //ณ executado. 												ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   xRet := KM468MKB(xRet)
EndIf

restarea(_aArea)

Return (xREt)