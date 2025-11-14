#INCLUDE "Rwmake.ch"

/*                                   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF640  ºAutor  ³Fernando Machima    º Data ³  23/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para filtrar a serie "R  " para as Notas deº±±
±±º          ³Envio de Saida e as series da NF, Contado ou Credito        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS - Loc. Guatemala                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF640(_cFiltro)

//Local _aArea     := GetArea()
Local _nTamSerie := TamSX3("F2_SERIE")[1]

/*Local _cTipoDoc  := AllTrim(aCfgNf[8])
Local _lContado  := .F.
Local _lSeqEspecie := GetMV("MV_SEQESPE",,.F.)	

If cPaisLoc == "GUA" .And. _lSeqEspecie
   If _cTipoDoc == "NF" .And. aCfgNf[2] == "SA1"
      SA1->(DbSetOrder(1))      
      If SA1->(DbSeek(xFilial("SA1")+M->F2_CLIENTE+M->F2_LOJA))
         _lContado  := Empty(SA1->A1_DIASPRA) .And. Empty(SA1->A1_DIAFIXO) .And. Empty(SA1->A1_DIAFIX2)
      EndIf      
      If _lContado 
         If SX5->(DbSeek(xFilial("SX5")+"AB"+"NFCON"))
            _cFiltro  := "NFO"+Padr(X5Descri(),_nTamSerie)
            cEspecDoc := "NFO"  //Variavel Private na LOCXNF
         EndIf
      ElseIf SX5->(DbSeek(xFilial("SX5")+"AB"+"NFCRE"))
         _cFiltro  := "NFR"+Padr(X5Descri(),_nTamSerie)
         cEspecDoc := "NFR"         
      EndIf   
   Else
      If SX5->(DbSeek(xFilial("SX5")+"AB"+_cTipoDoc))
         _cFiltro   := _cTipoDoc+Padr(X5Descri(),_nTamSerie)
      EndIf      
   EndIf
EndIf

RestArea(_aArea)
*/

If cPaisLoc=="NIC" .And. aCfgNf[1] >= 50
   _cFiltro   := Padr("R",_nTamSerie)
EndIf

Return (_cFiltro)