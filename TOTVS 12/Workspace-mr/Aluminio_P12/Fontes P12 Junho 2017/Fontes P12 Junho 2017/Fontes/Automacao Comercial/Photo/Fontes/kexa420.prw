#include "rwmake.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA420  | Autor  TI1469  Paulo Felix | Data   12/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Retorna se o cliente valida rota ou nao                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Alteracao - 13/07/2001 - Marcelo L. Hruschka TI 1724                   |
|            Incluido nova verificacao de duas novas perguntas no grupo |
|          - MT461A (16) Agrupa pedido, o campo A1_AGRUP define se pode |
|            ou nao agrupar, filtrando. Caso nao deseje esta opcao, co- |
|            loque na pergunta "NAO" e deixe o campo em branco. Se for  |
|            necessario Agrupar os Pedido, na pergunta de "Gera Nota",  |
|            basta, mudar a pergunta; para operacao desejada.           |
|          - (17) Pedido (Origem), faz o filtro se o pedido originou-se |
|            de uma precificacao, ou atraves do faturamento normal, ou  |
|            ainda, ambos.                                              |
|Alteracao - 07/10/2003 - Ronaldo Ricardo TI 1156					    |				 
|			 Alterado para utilizar o Alias "MA460PROC" quando for cha- |
|			 mada pela rotina MA460PROC (ProcName(1) = "MA460PROC")     |
+-----------------------------------------------------------------------+
*/

Function KEXA420(cCodCli, cLojCli)
                  
Local _nRespA1
Local aAlias := GetArea()
// Incluido por Marcelo L. Hruschka
// Se o parametro existir e estiver falso, nao considera 
// paramentro de Aglutina e Pedido (origem), perguntados
// na preparacao de nota fiscal
Local _lMATA460 := GetNewPar("MV_MATA460",.T.)
Local _cAlias := "SC9"

#IFDEF TOP
	If Alltrim(Upper(ProcName(1))) == "MA460PROC"
		_cAlias := "MA460PROC"
	EndIf
#ENDIF


If Alltrim(FunName()) <> "MATA460A" .and. Alltrim(FunName()) <> "MATA468N"
   Return(.T.)
Endif   

If lKX42FtRot                                
   // Verifica se o cliente pertence à rota informada pelo cliente.
   //
   If Kx420Rota(cCodCli, cLojCli) >= cKx42Ini .AND. Kx420Rota(cCodCli, cLojCli) <= cKx42Fim
      If cPaisLoc == "BRA"
         If !_lMATA460
            Return(.T.)
         Else
            dbSelectArea("SA1")
            If dbSeek(xFilial("SA1")+(_cAlias)->C9_CLIENTE+(_cAlias)->C9_LOJA)
               If SA1->A1_AGLUT == "S"
                  _nResp := 1
               Else
                  _nResp := 2
               Endif
               If _nResp <> _nAgluti
                  RestArea(aAlias)
                  Return(.F.)
               Endif   
            Endif   
         Endif
      Endif   
      If !_lMATA460
         Return(.T.)
      Else
         If _nPedOrig == 1   // somente Envelopes
            If Empty((_cAlias)->C9_ENVELO)
               RestArea(aAlias)
               Return(.F.)
            Else
               RestArea(aAlias)
               Return(.T.)    
            Endif
         ElseIf _nPedOrig == 2  // somente pedidos c/ produtos
            If Empty((_cAlias)->C9_ENVELO)
               RestArea(aAlias)
               Return(.T.)
            Else
               RestArea(aAlias)
               Return(.F.)    
            Endif
         Else
            RestArea(aAlias)
            Return(.T.)
         Endif
      Endif   
   Else
      RestArea(aAlias)
      RETURN(.F.)
   Endif
Else                                       
   If cPaisLoc == "BRA"
      If !_lMATA460
         Return(.T.)
      Else
         dbSelectArea("SA1")
         If dbSeek(xFilial("SA1")+(_cAlias)->C9_CLIENTE+(_cAlias)->C9_LOJA)
            If SA1->A1_AGLUT == "S"
               _nResp := 1
            Else
               _nResp := 2
            Endif
            If _nResp <> _nAgluti    
               RestArea(aAlias)
               Return(.F.)
            Endif   
         Endif   
      Endif
   Endif   
   If !_lMATA460
      Return(.T.)
   Else
      If _nPedOrig == 1   // somente Envelopes
         If Empty((_cAlias)->C9_ENVELO)
            RestArea(aAlias)
            Return(.F.)
         Else               
            RestArea(aAlias)      
            Return(.T.)    
         Endif
      ElseIf _nPedOrig == 2  // somente pedidos c/ produtos
         If Empty((_cAlias)->C9_ENVELO)
            RestArea(aAlias)      
            Return(.T.)
         Else               
            RestArea(aAlias)      
            Return(.F.)    
         Endif
      Else                  
         RestArea(aAlias)   
         Return(.T.)
      Endif   
   Endif   
Endif

RestArea(aAlias)
                 
Return(.T.)

/*
+----------+-----------+---------------------------+--------------------+
|Programa  | Kx420Rota |Autor  TI1469  Paulo Felix | Data   12/09/2000  |
+----------+-----------+---------------------------+--------------------|
|Descricao | Retorna a rota cadastrada no SA1 para o cliente            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx420Rota(cRCliente, cRLoja)
LOCAL aAreaSav
LOCAL cRota

aAreaSav := GetArea()

dbSelectArea("SA1")
IF dbSeek(xFilial("SA1")+cRCliente+cRLoja)
   cRota := SA1->A1_ROTA
ELSE
   cRota := "*/*"
ENDIF

RestArea(aAreaSav)

RETURN(cRota)