
#include "PROTHEUS.CH"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSM190    Ё Autor Ё Totvs             Ё Data Ё 22.10.2002 Ё╠╠                    
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Status do peg						                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSM190
LOCAL aSays     := {}
LOCAL aButtons  := {}
LOCAL cPerg     := "PLM190"
LOCAL cCadastro := "Processamento dos Status das PEGS"
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria o sx1 sob demanda...                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CRIASX1(cPerg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta texto para janela de processamento                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aSays,"Processamento dos Status das PEGS")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes para janela de processamento                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
aadd(aButtons, { 1,.T.,{|| PLSM190Pro(cPerg) } })
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Mudo o status da PEG                                                     
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe janela de processamento                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FormBatch( cCadastro, aSays, aButtons,, 160 )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSM190Pro Ё Autor Ё Totvs		      Ё Data Ё 22.10.2002 Ё╠╠                    
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё xxxxxxxxxx												  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSM190Pro(cPerg,lPerg,cCodOpe,cCodLDPDe,cCodLDPAte,cCodPEGDe,cCodPEGAte,cAnoDe,cMesDe,cAnoAte,cMesAte,lJob,lAuto,nRecCor)
LOCAL aArea			:= GetArea()
LOCAL aAreaBCI		:= BCI->( GetArea() )
LOCAL aAreaBD5		:= BD5->( GetArea() )
LOCAL cFase			:= ""
LOCAL cSQL      	:= ""
LOCAL cSQL1			:= ""
LOCAL cSQL2			:= ""
LOCAL nQtdTot 		:= 0


DEFAULT cPerg      	:= space(6)
DEFAULT lPerg      	:= .T.
DEFAULT cCodOpe    	:= PLSINTPAD()
DEFAULT cCodLDPDe	:= space(4)
DEFAULT cCodLDPAte	:= space(4)
DEFAULT cCodPEGDe	:= space(8)
DEFAULT cCodPEGAte	:= space(8)
DEFAULT cAnoDe     	:= space(4)
DEFAULT cMesDe     	:= space(2)
DEFAULT cAnoAte    	:= space(4)
DEFAULT cMesAte    	:= space(2)
DEFAULT lJob       	:= .F.
DEFAULT lAuto      	:= .F.

If Empty(cCodOpe)
	cCodOpe := PLSINTPAD()
EndIf

If lAuto
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   //Ё devolve o status do peg
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   cFase := PLSMDVFA(nRecCor)
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   //Ё Atualiza peg...                                                     
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   BCI->(RecLock("BCI",.F.))
   BCI->BCI_FASE := cFase
   BCI->(MsUnLock())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Processo Normal														
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Else
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Busca dados dos parametros...                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  lPerg
	    Pergunte(cPerg,.F.)
	    cCodOpe    := mv_par01
	    cCodLDPDe  := mv_par02
	    cCodLDPAte := mv_par03
	    cCodPEGDe  := mv_par04
	    cCodPEGAte := mv_par05
	    cAnoDe     := mv_par06
	    cMesDe     := mv_par07
	    cAnoAte    := mv_par08
	    cMesAte    := mv_par09
	Endif    
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Seleciona todos os grupos empresas parametrizados...                Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSQL1 := "SELECT R_E_C_N_O_ AS REG FROM "+RetSQLName("BCI")+" WHERE "
	
	cSQL2 := "SELECT COUNT(*) AS REGTOT FROM "+RetSQLName("BCI")+" WHERE "
	
	cSQL := "( BCI_FILIAL = '"+xFilial("BCI")+"' ) AND "
	cSQL += "( BCI_CODOPE = '"+cCodOpe+"' ) AND "
	cSQL += "( BCI_CODLDP >= '"+cCodLDPDe+"' AND BCI_CODLDP <= '"+cCodLDPAte+"' ) AND "
	cSQL += "( BCI_CODPEG >= '"+cCodPEGDe+"' AND BCI_CODPEG <= '"+cCodPEGAte+"' ) AND "
	cSQL += "( BCI_CODRDA >= '"+cRdaDe+"' AND BCI_CODRDA <= '"+cRdaAte+"' ) AND  "
	cSQL += "( BCI_ANO+BCI_MES >= '"+cAnoDe+cMesDe+"' AND BCI_ANO+BCI_MES <= '"+cAnoAte+cMesAte+"' ) AND "
	cSQL += "( D_E_L_E_T_ = '' )"
	
	PLSQuery(cSQL2+cSQL,"Trb")
	
	nQtdTot := Trb->REGTOT
	
	Trb->(DbCloseArea())
	
	PLSQuery(cSQL1+cSQL,"Trb")
	
	While ! Trb->(Eof())
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё devolve o status do peg
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		cFase := PLSMDVFA(Trb->REG)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Atualiza peg...
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		BCI->(RecLock("BCI",.F.))
		BCI->BCI_FASE := cFase
		BCI->(MsUnLock())
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Acessa proxima peg a ser analisada...                               
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	Trb->(dbSkip())
	EndDo
	Trb->(DbCloseArea())
	If  lPerg
	    If !lJob
	       MsgInfo("Processamento concluido com sucesso.")
	    EndIf
	Endif    
EndIf	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Restaura area
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
RestArea(aArea)
BCI->( RestArea(aAreaBCI) )
BD5->( RestArea(aAreaBD5) )
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da rotina principal...                                          
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return

Static Function CRIASX1(cPerg)

SX1->( DbSetOrder(1) )

If SX1->( dbSeek(Padr('PLS190',Len(SX1->X1_GRUPO))) )
	While !SX1->( Eof() ) .and. SX1->X1_GRUPO == Padr('PLS190',Len(SX1->X1_GRUPO))
		SX1->( RecLock("SX1", .F.) )
			SX1->( dbDelete() )
		SX1->( MsUnlock() )
		SX1->( dbSKip() )
	Enddo
Endif


If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"01"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "Operadora"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par01"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"02"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Local Dig. De"
   SX1->X1_VARIAVL := "mv_ch2"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par02"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"03"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "03"
   SX1->X1_PERGUNT := "Local Dig. Ate"
   SX1->X1_VARIAVL := "mv_ch3"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par03"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT := "PEG De"
   SX1->X1_VARIAVL := "mv_ch4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par04"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"05"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "05"
   SX1->X1_PERGUNT := "PEG Ate"
   SX1->X1_VARIAVL := "mv_ch5"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par05"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"06"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "06"
   SX1->X1_PERGUNT := "Ano De"
   SX1->X1_VARIAVL := "mv_ch6"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par06"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"07"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "07"
   SX1->X1_PERGUNT := "Mes De"
   SX1->X1_VARIAVL := "mv_ch7"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 02
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par07"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"08"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "08"
   SX1->X1_PERGUNT := "Ano Ate"
   SX1->X1_VARIAVL := "mv_ch8"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 04
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par86"
   SX1->(MsUnLock())  
Endif   

SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"09"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := cPerg
   SX1->X1_ORDEM   := "09"
   SX1->X1_PERGUNT := "Mes Ate"
   SX1->X1_VARIAVL := "mv_ch9"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 02
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par09"
   SX1->(MsUnLock())  
Endif 

Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSMDVFA   Ё Autor Ё Totvs             Ё Data Ё 22.10.2002 Ё╠╠                    
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё devolve qual e a fase que o peg vai ficar                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
static function PLSMDVFA(nRecno)
LOCAL cFase 	:= "1"
LOCAL cSituac 	:= "1"
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Posiciona no peg
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
BCI->(DbGoTo(nRecno))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё De acordo com o tipo de guia posiciona no cabecalho da guia...
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If BCI->BCI_TIPGUI $ "01,02,04,06"
	
	BD5->(DbSetOrder(4)) //BD5_FILIAL + BD5_CODOPE + BD5_CODLDP + BD5_CODPEG + BD5_FASE + BD5_SITUAC
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё veririca a fase da guia para refletir no peg - 1=Em digitacao;2=Em conferencia;3=Pronto;4=Faturada
	//Ё situac 1=Ativo;2=Cancelado;3=Bloqueado
	// ModificaГЦo feita para que o Ressarcimento ao SUS pegue verique se tem 
	//algumas dessas guias antes de excluir
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cFase := "2" // Em fase Faturada 
	if !BD5->(MsSeek(xFilial("BD5")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
		cFase := "1" // Em Fase Pronta
		if !BD5->(MsSeek(xFilial("BD5")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
			cFase := "3" // Em conferencia
			if !BD5->(MsSeek(xFilial("BD5")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
				cFase := "4"//  Em DigitaГЦo
				if !BD5->(MsSeek(xFilial("BD5")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
					cFase := "1"
			    endIf
			endIf
		endIf
	endif
ElseIf BCI->BCI_TIPGUI $ "03|05"
	
	BE4->(DbSetOrder(13)) //BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_FASE + BE4_SITUAC
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё veririca a fase da guia para refletir no peg - 1=Em digitacao;2=Em conferencia;3=Pronto;4=Faturada
	//Ё situac 1=Ativo;2=Cancelado;3=Bloqueado
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cFase := "2"
	if !BE4->(MsSeek(xFilial("BE4")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
		cFase := "1"
		if !BE4->(MsSeek(xFilial("BE4")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
			cFase := "3"
			if !BE4->(MsSeek(xFilial("BE4")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
				cFase := "4"
				if !BE4->(MsSeek(xFilial("BE4")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cFase+cSituac))
					cFase := "1"
				endIf
			endIf
		endIf
	endIf
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return(cFase)

