#Include "Protheus.ch"
#include "topconn.ch"
                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MS520VLD  ºAutor  ³Leandro Goes      º Data ³ 20/09/2013    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE que atualiza o campo D2_ZZLOTEFOR com base na amarracao º±±
±±º          ³ Fabricante x Item.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MS520VLD()    

Local _aArea    := GetArea()
Local _aAreaSF2 := SF2->(GetArea())
Local _aAreaSD2 := SD2->(GetArea())
Local cNFSaida  := SF2->F2_DOC
Local cSerie    := SF2->F2_SERIE  
Local cLoteFor  := ""
                                          
dbSelectArea("SD2")
SD2->(dbSetOrder(3))
If dbSeek(xFilial("SD2")+cNFSaida+cSerie)   

	While SD2->(!Eof()) .And. SD2->D2_DOC == cNFSaida .And. SD2->D2_SERIE == cSerie
	
		dbSelectArea("SC6")
		SC6->(dbSetOrder(1))
		If SC6->( dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD) )

			RecLock("SD2",.F.)               
				SD2->D2_ZZLOTEF := SC6->C6_ZZLOTEF
			SD2->(MsUnLock())
			
		EndIf
	      
	SD2->(DbSkip())
	EndDo
	
EndIf

RestArea(_aAreaSD2)
RestArea(_aAreaSF2)

Return()
