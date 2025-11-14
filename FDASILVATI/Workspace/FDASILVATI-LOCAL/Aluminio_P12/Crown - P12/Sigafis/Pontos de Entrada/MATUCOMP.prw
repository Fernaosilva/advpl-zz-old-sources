#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATUCOMP  º Autor ³ Luis Alberto          º Data ³  27/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada para gravar automaticamente a tabela         º±±
±±º          ³ CDD na inclusao das notas fiscais de entrada.                 º±±
±±º          ³ A partir dessa tabela o sistema gera os registros C110 e      º±±
±±º          ³ C113 no SPED FISCAL.                                          º±±
±±º          ³ Para que esse ponto de entrada seja ativado eh necessario     º±±
±±º          ³ configurar o parametro MV_ATUCOMP como .t.                    º±±
±±º          ³ Chamado 206519-Projeto SPED FISCAL                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPROGRAMADOR ³  DATA  ³ ALTERACAO OCORRIDA 			    	             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlex Borges ³07/02/17³ Projeto A010/17. Chamado 359640. Permitir a        º±±
±±º            ³        ³ geração da tabela CDD para entrada e Saída.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlex Borges ³10/02/17³ Projeto A010/17. Chamado 359640. Correção de       º±±
±±º            ³        ³ error.log na entrada de NF.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRicardo Lima³07/04/17³CH:362908, Alterado a forma de buscar a chave da nf º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

// _________________________________________________________________________________________________
//|Quando se referir aos complementos para geracao dos registros C110, C111, C112, C113, C114 e C115|
//|  a tabela CDT também deve ser alimentada, pois ela que efetua o relacionamentos com as outras   |
//|  conforme registro. C110 = Tab. CDT, C111 = Tab. CDG, , C112 = Tab. CDC, C113 = Tab. CDD,       |
//|  C114 = Tab. CDE e C115 = Tab. CDF                                                              |
//|_________________________________________________________________________________________________|
User Function MATUCOMP()

_cEntSai    := ParamIXB[1]
_cSerie     := ParamIXB[2]
_cDoc       := ParamIXB[3]
_cCliefor   := ParamIXB[4]
_cLoja      := ParamIXB[5]
_cInfCompl  := ""  // Alex Borges - 07/02/17 - Chamado 359640
_cChave     := ""  // Alex Borges - 07/02/17 - Chamado 359640
_lGerCDT    := .F. // Alex Borges - 07/02/17 - Chamado 359640

_aArea := GetArea()

If _cEntSai ="E" 
    //	Quando o campo F4_A_COMPL estiver prenchido o sistema ira gravar os registros na tabela CDD para geracao do registro C113 e C110 do SPED FISCAL
	// _aArea := GetArea() // Alex Borges - 07/02/17 - Chamado 359640
	
    Dbselectarea("SD1")
    Dbsetorder(1)
    Dbseek(xfilial("SD1")+_cDoc+_cSerie+_cClieFor+_cLoja)
    If found() 
       While !eof() .and. xfilial("SD1")+_cDoc+_cSerie+_cClieFor+_cLoja = SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
            _cInfCompl:=GetAdvFVal("SF4","F4_A_COMPL",XFILIAL("SF4")+SD1->D1_TES,1,"")
            If !empty(_cInfCompl) .and. !EMPTY(SD1->D1_NFORI)
				_lExiste 	:= CDD->(dbSeek(xFilial("CDD")+_cEntSai+_cDoc+_cSerie+_cClieFor+_cLoja+SD1->D1_NFORI+SD1->D1_SERIORI+_cClieFor+_cLoja))
				If _lExiste
					RecLock("CDD",.F.)
				Else	
					RecLock("CDD",.T.)	
					CDD->CDD_FILIAL	:= xFilial("CDD")	
					CDD->CDD_TPMOV	:= _cEntSai	
					CDD->CDD_DOC	:= _cDoc	
					CDD->CDD_SERIE	:= _cSerie	
					CDD->CDD_CLIFOR	:= _cClieFor	
					CDD->CDD_LOJA	:= _cLoja
					CDD->CDD_DOCREF := SD1->D1_NFORI
					CDD->CDD_SERREF := SD1->D1_SERIORI
					CDD->CDD_PARREF := _cClieFor
					CDD->CDD_LOJREF := _cLoja									
				EndIf						
				
				// Alex Borges - 07/02/17 - Chamado 359640
				//Busca a Chave de acesso da nota fiscal de origem
				IF SD1->D1_TIPO $ 'D|B|N' // Ricardo Lima - 07/04/17
					_aAreaSF2 := SF2->(GetArea())
					dbSelectArea("SF2") 
					dbSetOrder(1)
					If dbSeek(xFilial("SF2")+SD1->D1_NFORI+SD1->D1_SERIORI+_cClieFor+_cLoja)
						_cChave := SF2->F2_CHVNFE 
					EndIf
					RestArea(_aAreaSF2)
				Else
			   		_aAreaSF1 := SF1->(GetArea())
					dbSelectArea("SF1") 
					dbSetOrder(1)
					If dbSeek(xFilial("SF1")+SD1->D1_NFORI+SD1->D1_SERIORI+_cClieFor+_cLoja)
						_cChave := SF1->F1_CHVNFE 
					EndIf
					RestArea(_aAreaSF1)			 
				EndIf
				CDD->CDD_CHVNFE := _cChave
				CDD->CDD_IFCOMP := _cInfCompl
				MsUnLock()
				_lGerCDT := .T. // Alex Borges - 07/02/17 - Chamado 359640
            Endif
		    Dbselectarea("SD1")
			Dbskip()
    	Enddo
    Endif
	//RestArea(_aArea) // Alex Borges - 07/02/17 - Chamado 359640
Else // Alex Borges - 07/02/17 - Chamado 359640
	 //	Quando o campo F4_A_COMPL estiver prenchido o sistema ira gravar os registros na tabela CDD para geracao do registro C113 e C110 do SPED FISCAL

    Dbselectarea("SD2")
    Dbsetorder(3)
    Dbseek(xfilial("SD2")+_cDoc+_cSerie+_cClieFor+_cLoja)
    If found() 
       While !eof() .and. xfilial("SD2")+_cDoc+_cSerie+_cClieFor+_cLoja = SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
            _cInfCompl:=GetAdvFVal("SF4","F4_A_COMPL",XFILIAL("SF4")+SD2->D2_TES,1,"")
            If !empty(_cInfCompl) .and. !EMPTY(SD2->D2_NFORI)
				_lExiste 	:= CDD->(dbSeek(xFilial("CDD")+_cEntSai+_cDoc+_cSerie+_cClieFor+_cLoja+SD2->D2_NFORI+SD2->D2_SERIORI+_cClieFor+_cLoja))
				If _lExiste
					RecLock("CDD",.F.)
				Else	
					RecLock("CDD",.T.)	
					CDD->CDD_FILIAL	:= xFilial("CDD")	
					CDD->CDD_TPMOV	:= _cEntSai	
					CDD->CDD_DOC	:= _cDoc	
					CDD->CDD_SERIE	:= _cSerie	
					CDD->CDD_CLIFOR	:= _cClieFor	
					CDD->CDD_LOJA	:= _cLoja
					CDD->CDD_DOCREF := SD2->D2_NFORI
					CDD->CDD_SERREF := SD2->D2_SERIORI
					CDD->CDD_PARREF := _cClieFor
					CDD->CDD_LOJREF := _cLoja
				EndIf
				// Alex Borges - 07/02/17 - Chamado 359640
				//Busca a Chave de acesso da nota fiscal de origem
				IF SD2->D2_TIPO $ 'D|B|N' // Ricardo Lima - 07/04/17
			   		_aAreaSF1 := SF1->(GetArea())
					dbSelectArea("SF1") 
					dbSetOrder(1)
					If dbSeek(xFilial("SF1")+SD2->D2_NFORI+SD2->D2_SERIORI+_cClieFor+_cLoja)
						_cChave := SF1->F1_CHVNFE 
					EndIf
					RestArea(_aAreaSF1)
				Else
			 		_aAreaSF2 := SF2->(GetArea())
					dbSelectArea("SF2") 
					dbSetOrder(1)
					If dbSeek(xFilial("SF2")+SD2->D2_NFORI+SD2->D2_SERIORI+_cClieFor+_cLoja)
						_cChave := SF2->F2_CHVNFE 
					EndIf
					RestArea(_aAreaSF2)			 
				EndIf
				CDD->CDD_CHVNFE := _cChave									
				CDD->CDD_IFCOMP := _cInfCompl
				MsUnLock()
				_lGerCDT := .T. // Alex Borges - 07/02/17 - Chamado 359640
            Endif
		    Dbselectarea("SD2")
			Dbskip()
    	Enddo
    Endif	
Endif

If _lGerCDT 
	lCDT 	:= CDT->(dbSeek(xFilial("CDT")+_cEntSai+_cDoc+_cSerie+_cClieFor+_cLoja))       
	If lCDT	
		RecLock("CDT",.F.)
	Else	
		RecLock("CDT",.T.)	
		CDT->CDT_FILIAL	:= xFilial("CDT")	
		CDT->CDT_TPMOV	:= _cEntSai 
		CDT->CDT_DOC	:= _cDoc
		CDT->CDT_SERIE	:= _cSerie	
		CDT->CDT_CLIFOR	:= _cClieFor	
		CDT->CDT_LOJA	:= _cLoja
	EndIf								   
	CDT->CDT_IFCOMP := _cInfCompl
	MsUnLock()
EndIf

RestArea(_aArea)

Return
