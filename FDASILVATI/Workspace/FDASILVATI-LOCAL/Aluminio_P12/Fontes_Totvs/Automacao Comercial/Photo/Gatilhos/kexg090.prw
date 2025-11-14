#INCLUDE "KEXG080.CH" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXG090  ºAutor  ³Fabio Fongaro       º Data ³  27/04/01      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Localizacao para Chile:                                      º±±
±±º          ³  Verifica nas rotinas ligadas a Faturamento:                  º±±
±±º          ³    - Saida de Material (MATA467) D2_COD, D2_PRCVEN e D2_TES   º±±
±±º          ³    - Pedido de Venda (MATA410) C6_Produto, C6_PrcVen, C6_Tes  º±±
±±º          ³    - Nota Credito/Debito (MATA465) D1_COD, D1_TES, D1_VUnit   º±±
±±º          ³    - Guia de Despacho (MATA462) CN_Produto, CN_TES            º±±
±±º          ³                                                               º±±
±±º          ³    Nestas rotinas ajusta quando o TS esta vindo com 502/504   º±±
±±º          ³  (IVC) e muda para 501/503 (IVA)                              º±±
±±º          ³                                                               º±±
±±º          ³    Apenas na Nota Credito/Debito verifica os T.S da Nota      º±±
±±º          ³  de Origem (D2) e converte 501 - 001                          º±±
±±º          ³                            502 - 002                          º±±
±±º          ³                            503 - 003                          º±±
±±º          ³                            504 - 004                          º±±
±±º          ³    Outros TS usa o padrao do B1_TE.                           º±±
±±º          ³  Nas rotinas que usam preco, busca o preco pela SX5.          º±±
±±º          ³  Este programa esta nos seguintes gatilhos da base Chile :    º±±
±±º          ³  C6_PRODUTO, CN_PRODUTO, D2_COD, D2_TES, C6_TES, CN_TES       º±±
±±º          ³ pois so e usado no Chile.									 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ 23/09/2003 - Ronaldo										     º±±
±±º		     ³ Alterado para verificar o TES do produto e se este estiver    º±±
±±º 		 ³ branco sera trazido o TES dos parametros MV_TESSAI (p/ saidas)º±±
±±º          ³ ou MV_TESENT (p/ entradas).Caso o usuario informe um outro TESº±±
±±º          ³ este e que sera considerado como retorno da funcao.			 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG090( nOpcao , cDevolve )
/*
nOpcao = 1 -> SD2
         2 -> SC6
*/
LOCAL cTS      := ""    // armazena o codigo do TS
LOCAL aArea    := GETAREA()
LOCAL _cTESSai := GETMV("MV_TESSAI")

// Saida de Material, Remito ou Nota de Debito
IF nOpcao = 1
   IF Alltrim(FunName()) $ "MATA467N|MATA465N|MATA462N"      
  	   // verifica se passou o TES
      cTS := cDevolve
	  If Empty(cDevolve)
         cTS := IIF(Empty(SB1->B1_TS),_cTESSai,SB1->B1_TS)
      Endif
   ENDIF     
// Pedido de Vendas
ELSEIF nOpcao = 2
	IF Alltrim(FunName()) = "MATA410"
  	   // verifica se passou o TES
      cTS := cDevolve
	  If Empty(cDevolve)
	     cTS := IIF(Empty(SB1->B1_TS),_cTESSai,SB1->B1_TS)
	  Endif			
	ENDIF               
ENDIF
    
RESTAREA( aArea )

RETURN(cTS)