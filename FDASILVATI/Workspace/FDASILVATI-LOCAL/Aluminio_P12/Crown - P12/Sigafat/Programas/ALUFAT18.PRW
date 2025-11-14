#include "protheus.ch"                                 
#include "topconn.ch"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณALUFAT18  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬอออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.      ณ Rotina de Requisi็ใo/Dev  de Etiqueta	                   บฑฑ
ฑฑฬอออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ Especifico Crown                                           บฑฑ
ฑฑฬอออออออออออุออออออออัอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Marion    ณ08/03/08ณ-Adicionar filtro de codigo de linha na Query      บฑฑ
ฑฑบ Alex MR   ณ29/12/14ณChamado 312109 Acrescentado controle de transa็ใo  บฑฑ
ฑฑบ           ณ        ณde registros.                                      บฑฑ
ฑฑฬอออออออออออุออออออออัอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlex Borgesณ28/06/17ณChamado:362811. Ajuste Layout Protheus 12          บฑฑ
ฑฑศอออออออออออฯออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

*/
User function ALUFAT18()


Local _cQuery	:= ""
local lInverte	:= .F.
Local _nSaldo := 0
Private oDlg
Private cAlias:=""
private _cArqTrb3  := CriaTrab(NIL,.F.) ,_aTotalEti:={}
Private _lRet := .T.
Private _cPerg:="CRWERD"
Private _oDlg,oGet,oMark,oBrowse,oTipoMv
Private _nVez := 0
Private aRotina:={}
Private _nOpca	  := 0
//C๓digo On site - Define o "C๓digo On site" que serแ considerado no filtro da rotina (Amarra็ใo Usuแrio X OnSite).
Private _cCodOns  := CriaVar("PB5_CODONS",.F.)
//Requisi็ใo / Devolu็ใo - Define o tipo de opera็ใo a ser realizada: Requisi็ใo para WIP ou Devolu็ใo para Estoque (Estorno das requisi็๕es).
Private _cTipoMv := " "
//N๚mero da Solicita็ใo - Define o "N๚mero da Solicita็ใo" (N๚mero seqüencial gerado automaticamente pela rotina).
Private _cNumReq  := CriaVar("PB6_NUMREQ")
//Linha de produ็ใo - Define a "Linha de produ็ใo" que serแ considerada para realizar a requisi็ใo (Movimentos de linha de produ็ใo).
Private _cCodLin  := CriaVar("PB4_CODLIN",.F.)
//Produto - Define o "Produto" que estแ sendo produzido no momento na linha de produ็ใo selecionada acima (Movimentos de linha de produ็ใo).
Private _cCodPro  := CriaVar("PB6_CODPRO",.F.)
Private _nQtdOri  := Criavar("PB5_QTDORI",.F.)
Private _cStaReq  := " "
Private _cStaLin  := "A"
Private _cNumPrc  := CriaVar("PB7_NUMPRC",.F.)
//N๚mero de Controle - Define o "N๚mero de controle" da linha de produ็ใo selecionada acima (Movimentos de linha de produ็ใo).

private cArqTrb3  := CriaTrab(NIL,.F.) //"PFIN013"

Private _nRecProd	:= 0
Private _aButton   := {}
Private nUsado	  := 0
Private cMarca    := Getmark()
Private aHeader	  := {}
Private aCols
Private aSize  	  := MsAdvSize(,.F.,400)
Private aObjects  := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo     := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj   := MsObjSize( aInfo, aObjects, .T. )
Private aButton   := {}
Private _aTipoMv   := {}
Private _aCores := { {'PB5_STATUS = "T"', 'BR_VERDE' },;    //TRANSITO
{'PB5_STATUS = "W"', 'BR_VERMELHO' },; //WIP
{'PB5_STATUS = "E"', 'BR_AZUL'},;      //ESTOQUE
{'PB5_STATUS = "H"', 'BR_AMARELO'},;   //HFI
{'PB5_STATUS = "F"', 'BR_CINZA'}}     //FATURADA

Private _aCampos	:= { { "PB5_STATUS","C",02,0 },;
{"PB5_OK"        ,"C",02,0 },;
{"PB5_FILIAL"  ,"C",02,0 },;
{"PB5_CODONS " ,"C",08,0 },;
{"PB5_CODETI " ,"C",10,0 },;
{"PB5_CODPRO"  ,"C",15,0 },;
{"PB5_DESCRI"  ,"C",30,0 },;
{"PB5_SALDO"  ,"N",12,3 },;
{"PB5_NFORI"  ,"C",09,0 },;
{"PB5_SERORI " ,"C",03,0 },;
{"PB5_DTORI"  ,"D",08,0 }}
Private aCampos2 := {{"PB5_STATUS" ,,"St","@X"} ,;
{"PB5_OK",,"Ok",""},;
{"PB5_CODETI" ,,"Etiqueta","@X"}   ,;
{"PB5_CODPRO" ,,"Produto","@X"}    ,;
{"PB5_DESCRI" ,,"Descri็ใo","@X"}    ,;
{"PB5_SALDO" ,,"Qtd Sal","@E 9,999,999,999.999"},;
{"PB5_NFORI"  ,,"Nf Ori","@X"}   ,;
{"PB5_SERORI" ,,"Serie Ori","@X"}    ,;
{"PB5_DTORI"  ,,"Emissao","@X"}}
Private _nTotalUn := _nMarcaUn := _nTotalEt := _nMarcaEt := 0
Private _oMarcaUn,_oMarcaEt
Private _aMarcaEti:={},_aMarcaUn:={}
Private linverte	:=.f.
Private _lNumReq := .F.
Private lButton  := .F.
Private lMontaBrow:= .F.
Private _lMarca := .F.
Private _lMarcall := .F.

If _nVez < 1
   U_RCrwEFil()
EndIf

aAdd(_aTipoMv  ,' ' )
aAdd(_aTipoMv  ,'R-Requisicao')
aAdd(_aTipoMv  ,'D-Devolucao')

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Primeiro Filtro                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Tela                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_lRet:=.T.
_cCodPro := ""
_lNumReq := .F.

While _lRet
// Alex Borges - 28/06/17	
	define msDialog oDlg title 'Requisi็ใo/Devolu็ใo' from 00,00 to 680,1024 pixel
	
	@ 040,001 Say	'Cod.On Site:' 	        size 060,07 of oDlg pixel
	@ 040,081 MSGET _cCodOns  F3 "PBA" VALID U_fExistPBA(_cCodOns,__cUserID) .and. _fValFil() Picture '@!' SIZE 060,07 PIXEL OF oDlg
	@ 040,151 say	'Linha de Produ็ใo:'    size 060,07 of oDlg pixel
	@ 040,211 MSGET _cCodLin  Picture '@!' F3 "PB7" Valid  _fCodLin() .And. _fValFil() Size 060,07 PIXEL OF oDlg
	@ 040,312 say	'Produto:' 	            size 060,07 of oDlg pixel
	@ 040,371 MSGET _cCodPro  Picture '@!' WHEN .F. Size 060,07 PIXEL OF oDlg
	
	@ 060,001 say	'Tipo Mov. Req/Dev:' size 060,07 of oDlg pixel
	@ 060,081 MSCOMBOBOX oTipoMv VAR _cTipoMv ITEMS _aTipoMv Valid _fReqFil() .And. _fValFil() SIZE 60,50 OF oDlg PIXEL
	@ 060,151 say	'Numero Req/Dev: '  size 060,07 of oDlg pixel
	@ 060,211 MSGET _cNumReq  Picture '@!' WHEN .F. Valid _fValFil() size 060,07 PIXEL OF oDlg
	@ 060,312 say	'Numero Controle:' 	        size 060,07 of oDlg pixel
	@ 060,371 MSGET _cNumPrc  Picture '@!' WHEN .F. Valid _fValFil() size 060,07 PIXEL OF oDlg
	
	@220,011 TO 240,400 LABEL '' OF oDlg  PIXEL
	
	@ 230,040 say 'Total Unidade:'  size 060,07 of oDlg pixel
	@ 230,070 Say _nTotalUn Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg
	@ 230,100 say 'Total Etiqueta:' size 060,07 of oDlg pixel
	@ 230,130 Say  _nTotalEt Picture '@E 999,999' SIZE 060,07 PIXEL OF oDlg	
	   
	@ 230,210 say  'Marcados Unidade:'  size 060,07 of oDlg pixel
	@ 230,250 Say _oMarcaUn Var _nMarcaUn   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg

	@ 230,280 say 'Marcados Etiqueta:' size 060,07 of oDlg pixel
	@ 230,320 Say _oMarcaEt Var _nMarcaEt   Picture '@E 999,999' SIZE 060,07 PIXEL OF oDlg
	
	oMark:=MsSelect():New("REQ","PB5_OK","",aCampos2,@lInverte,@cMarca,{095, 000, 200, 498},,,,,_aCores)
	oMark:bMark:= {||CRW79Display(cMarca,linverte,_oMarcaUn,_oMarcaEt)}
	oMark:obrowse:bAllMark := {||RdMarkAll(cAlias,oMark,cMarca,"PB5_OK")}
	oMark:oBrowse:lhasMark = .T.
	oMark:oBrowse:lCanAllmark := .F.
	_nOpca    := 0
	_nRecProd := 0
	
	If !lButton
		aadd(_aButton , {"BAR", { || _fLegEti()}, "Legenda", "Legenda" } )
		lButton:=.T.
	EndIf
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||iif(VldTela(),(_nOpca:=1, oDlg:End()),oDlg:refresh())},{||(_nOpca:=2, oDlg:End())},,_aButton)
	
	If _nOpca == 1 
		
		Begin Transaction // Alex Borges - Chamado 312109 - 29/12/2014
		
			ConfirmSx8()
			
			_fReqEti(Substr(_cTipoMv,1,1))
			//_cTipoMv := " "
	        if substr(_cTipoMv,1,1)='D'
	           // imprime requisicao de devolucao
	           U_ALUFAT42(_cCodons,PB5->PB5_CODPRO,PB5->PB5_CODPRO,ddatabase,ddatabase,_cNumreq,_cNumreq,_cNumprc,_cNumprc)
	           
	        elseif substr(_cTipoMv,1,1)='R'
	           // imprime requisicao de consumo
	           U_ALUFAT41(_cCodons,PB5->PB5_CODPRO,PB5->PB5_CODPRO,ddatabase,ddatabase,_cNumreq,_cNumreq,_cNumprc,_cNumprc)
	        endif 
        
        End Transaction // Alex Borges - Chamado 312109 - 29/12/2014 
	
	ElseIf _nOpca == 2
		
		_lRet:= .F.
		
		RollBackSX8()
		
		If SELECT("REQ")<>0
			REQ->(dbclosearea())
		EndIf
	
		_cTipoMv := " "		
	
	Endif
	
	_cTipoMv := " "
		
EndDo

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fReqEtiบAutor  ณAntonio Domingos    บ Data ณ  02/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Transferencia de Etiqueta                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function _fReqEti(_cTipo)

REQ->(dbGotop())
While !REQ->(EOF())
	
	If !Empty(REQ->PB5_OK)
		
		PB5->(dbSetOrder(2))
		If PB5->(DbSeek(xFilial("PB5")+REQ->(PB5_CODONS+PB5_NFORI+PB5_SERORI+PB5_CODETI+PB5_CODPRO)))
			
			PB5->(RECLOCK("PB5",.F.))
			//Muda Status da Etiqueta W (Wip - Linha de Producao ) quando faz requisi็ใo
			//Muda Status da Etiqueta E (Estoque) quando faz devolu็ใo
			PB5->PB5_STATUS := IF(_cTipo=="R","W","E")
			IF _cTipo=="R"
				PB5->PB5_SALDO  -= REQ->PB5_SALDO
				PB5->PB5_NUMREQ := _cNumReq			
			ELSEIF  _cTipo=="D"
				PB5->PB5_SALDO  += REQ->PB5_SALDO
				PB5->PB5_NUMDEV := _cNumReq			
			ENDIF
			PB5->(MsUnLock())
			
			//Atualiza a tabela de Movimenta็๕es da Etiqueta On Site
			PB6->(RECLOCK("PB6",.T.))
			PB6->PB6_FILIAL := xFilial("PB6")
			PB6->PB6_CODONS := REQ->PB5_CODONS
			PB6->PB6_CODETI := REQ->PB5_CODETI
			PB6->PB6_CODPRO := REQ->PB5_CODPRO
			PB6->PB6_CODLIN := _cCodLin
			PB6->PB6_QUANT  := REQ->PB5_SALDO
			PB6->PB6_DATA   := dDatabase
			PB6->PB6_HISTOR := IF(_cTipo=="R","EM PRODUCAO","DEVOLUCAO WIP")
			PB6->PB6_HORA   := TIME()
			PB6->PB6_ORIGEM := IF(_cTipo=="R","E","W")
			PB6->PB6_DESTIN   := IF(_cTipo=="R","W","E")
			PB6->PB6_USUARI   := SUBST(cUsuario,7,15)
			PB6->PB6_TIPOMV   := IF(_cTipo=="R","REQ","DEV")
			PB6->PB6_NUMREQ := _cNumReq
			PB6->PB6_DOC        := REQ->PB5_NFORI
			PB6->PB6_NUMPRC := _cNumPrc
			PB6->(MsUnLock())
			
			//*****************Marion 08/03/08 - Flag para requisicoes devolvidas
			_aArea := GetArea()
			If _cTipo == "D"
  			   DbSelectArea("PB6")                    
			   DbOrderNickName("PB6REQ")
			   If DbSeek(xFilial("PB6") + REQ->PB5_CODONS + REQ->PB5_CODETI + PB5->PB5_NUMREQ + "REQ")
                  PB6->(RECLOCK("PB6",.F.))
                  PB6->PB6_FLAGRE := 'S'
			      PB6->(MsUnLock())		   
			   Endif
               PB5->(RECLOCK("PB5",.F.))
        	   PB5->PB5_NUMREQ := ""    
               PB5->(MsUnLock())    	    
			Endif
            RestArea(_aArea)
			//************************

		EndIf
		
	EndIf
	
	REQ->(dbSkip())
	
EndDo

Return

Static Function _fLegEti()

BrwLegenda("Etiqueta","legenda",{{"BR_VERDE","TRANSITO"},;
{"BR_VERMELHO","WIP"},;
{"BR_AZUL","ESTOQUE"},;
{"BR_AMARELO","HFI"},;
{"BR_CINZA","FATURADA"}})

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTela   บAutor  ณAntonio Domingos    บ Data ณ  02/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a tela toda na Transferencia de Etiqueta            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function VldTela()
local _lRet := .T.
/*
if empty(_cCodOns)
	Msgstop("Informe o c๓digo On Site!")
	_lRet := .F.
endif

if empty(_cCodLin)
	Msgstop("Informe o c๓digo da Linha de Produ็ใo!","ATENCAO!")
	_lRet := .F.
endif

if empty(_cTipoMv)
	Msgstop("Informe o Tipo do Movimento!","ATENวรO!")
	_lRet := .F.
endif

If !_lMarca
	Msgstop("Nenhuma linha marcada!!!","ATENวรO!")
	_lRet := .F.
EndIf
	
If !lMontaBrow
	Msgstop("Nใo hแ Movimenta็ใo!!!","ATENวรO!")
	_lRet := .F.
EndIf
*/
if empty(_cCodOns)
	Msgstop("Informe o c๓digo On Site!")
	_lRet := .F.
Elseif empty(_cCodLin)
	Msgstop("Informe o c๓digo da Linha de Produ็ใo!","ATENCAO!")
	_lRet := .F.
Elseif empty(_cTipoMv)
	Msgstop("Informe o Tipo do Movimento!","ATENวรO!")
	_lRet := .F.
ElseIf !lMontaBrow
	Msgstop("Nใo hแ Movimenta็ใo!!!","ATENวรO!")
	_lRet := .F.
EndIf

return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGEIsHora  บAutor  ณRafael Rodrigues    บ Data ณ  17/12/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o horario passado como parametro eh valido.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fMQueryPB5()

Local cQuery := " "

If SELECT("RQDV")<>0
	RQDV->(DbCloseArea())
EndIf

If substr(_ctipomv,1,1) = "R" .or. Empty(_ctipomv)
	CQUERY += " SELECT PB5_FILIAL FILIAL,PB5_CODONS CODONS,PB5_CODETI CODETI,PB5_CODPRO CODPRO,"
	CQUERY += " PB5_SALDO  SALDO,'TIPOMV' TIPOMV,'NUMREQ' NUMREQ,PB5_NFORI    NFORI,PB5_SERORI  SERORI,PB5_DTORI     DTORI,PB5_STATUS STATUS,PB7.*"
	CQUERY += " FROM "+RETSQLNAME('PB5')+" PB5 "
	CQUERY += " INNER JOIN "+RETSQLNAME('PB7')+" PB7 "
	CQUERY += " ON PB5.PB5_FILIAL   =  PB7.PB7_FILIAL "
	CQUERY += " AND PB5.PB5_CODONS  =  PB7.PB7_CODONS "
	CQUERY += " AND PB5.PB5_CODPRO  =  PB7.PB7_CODPRO "
	CQUERY += " AND PB7.PB7_STATUS   =  '"+_cStaLin+"' "
    CQUERY += " AND PB7.PB7_CODLIN   =  '"+_cCodlin+"' "	//Marion 08/03
	CQUERY += " AND PB7.D_E_L_E_T_   <> '*' "
	CQUERY += " WHERE PB5.PB5_FILIAL =  '"+xFilial('PB5')+"' "
	CQUERY += " AND PB5.PB5_CODONS   =  '"+_cCodOns+"' "
	CQUERY += " AND PB5.PB5_CODPRO   =  '"+_cCodPro+"' "
	CQUERY += " AND PB5.PB5_STATUS   =  'E' "
	CQUERY += " AND PB5.PB5_SALDO    <> 0 "
	CQUERY += " AND PB5.D_E_L_E_T_   <> '*' "
EndIf
If Empty(_ctipomv)

	CQUERY += " UNION "
EndIf
If substr(_ctipomv,1,1) = "D" .or. Empty(_ctipomv)
    CQUERY += " SELECT PB5_FILIAL FILIAL,PB5_CODONS CODONS,PB5_CODETI CODETI,PB5_CODPRO CODPRO,"
	//CQUERY += " PB6_QUANT  SALDO,PB5_NFORI    NFORI,PB5_SERORI  SERORI,PB5_DTORI     DTORI,PB5_STATUS STATUS,PB7.* "
    CQUERY += " PB6_QUANT SALDO,PB6_TIPOMV TIPOMV,PB6_NUMREQ NUMREQ,PB5_NFORI NFORI,PB5_SERORI SERORI,PB5_DTORI DTORI,PB5_STATUS STATUS,PB7.* " //Marion 08/03
	CQUERY += " FROM "+RETSQLNAME('PB5')+" PB5 "
	CQUERY += " INNER JOIN "+RETSQLNAME('PB7')+" PB7 "
	CQUERY += " ON PB5.PB5_FILIAL   =  PB7.PB7_FILIAL "
	CQUERY += " AND PB5.PB5_CODONS  =  PB7.PB7_CODONS "
	CQUERY += " AND PB5.PB5_CODPRO  =  PB7.PB7_CODPRO "
	CQUERY += " AND PB7.PB7_STATUS   =  '"+_cStaLin+"' "
    CQUERY += " AND PB7.PB7_CODLIN   =  '"+_cCodlin+"' " //Marion 08/03
    CQUERY += " AND PB7.D_E_L_E_T_   <> '*' "
	CQUERY += " INNER JOIN "+RETSQLNAME('PB6')+" PB6 "
	CQUERY += " ON  PB6.PB6_FILIAL = '"+xFilial('PB5')+"' "
	CQUERY += " AND PB6.PB6_CODONS = PB5.PB5_CODONS
	CQUERY += " AND PB6.PB6_CODPRO = PB5.PB5_CODPRO
	CQUERY += " AND PB6.PB6_CODETI = PB5.PB5_CODETI
	CQUERY += " AND PB6.D_E_L_E_T_   <> '*' "
	CQUERY += " AND PB6.PB6_NUMPRC = PB7.PB7_NUMPRC "	
	CQUERY += "	AND PB6.PB6_TIPOMV = 'REQ' "
	CQUERY += "	AND PB6.PB6_FLAGRE <> 'S' " //MARION 08/03
	CQUERY += "	AND RTRIM(PB6.PB6_DESTIN) = 'W' "
	CQUERY += " AND PB6.PB6_DOC  = PB5.PB5_NFORI
	CQUERY += " WHERE PB5.PB5_FILIAL =  '"+xFilial('PB5')+"' "
	CQUERY += " AND PB5.PB5_CODONS   =  '"+_cCodOns+"' "
	CQUERY += " AND PB5.PB5_CODPRO   =  '"+_cCodPro+"' "
	CQUERY += " AND PB5.PB5_STATUS   =  'W'
	CQUERY += " AND PB5.PB5_SALDO    = 0 "
	CQUERY += " AND PB5.D_E_L_E_T_   <> '*' "
EndIf

CQUERY += " ORDER BY FILIAL,CODONS,CODETI,CODPRO "

memowrite("CRWREQDEV.APQ",cQuery)

cQuery := CHANGEQUERY(cQuery)

TcQuery cQuery ALIAS RQDV NEW

TcSetField("RQDV", "DTORI", "D", 8, 0)

Return


User Function RCrwEFil()

_aCores := {{'PB5_STATUS = "T"', 'BR_VERDE' },;  //TRANSITO
{'PB5_STATUS = "W"', 'BR_VERMELHO' },;  //WIP
{'PB5_STATUS = "E"', 'BR_AZUL'},;  //ESTOQUE
{'PB5_STATUS = "H"', 'BR_AMARELO'},;  //HFI
{'PB5_STATUS = "F"', 'BR_CINZA'}}



If SELECT("REQ") <> 0
	REQ->(DbCloseArea())
	Ferase(_cArqTrb3+OrdBagExt())
EndIf

_cChave  := "PB5_CODONS+PB5_CODETI+PB5_CODPRO""
dbcreate(_cArqTrb3,_acampos)
dbUseArea(.T.,,_cArqTrb3,"REQ",.F.,.F.)

IndRegua("REQ",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

lMontaBrow:= .F.

_fMQueryPB5()

_nTotalUn:=_nTotalEt:=_nMarcaUn:=_nMarcaEt:=0

_aTotalEti:={}
_aMarcaEti:={}

cAlias:='REQ'
RQDV->(dbgotop())
while RQDV->(!eof())
	
	lMontaBrow:= .T.
	_nTotalUn:=RQDV->SALDO+_nTotalUn
	
	If Ascan(_aTotalEti,{|x| Upper(x[1]) == RQDV->CODETI }) = 0
		AADD(_aTotalEti,{RQDV->CODETI})
		_nTotalEt++
	Endif
	
	REQ->(RecLock("REQ",.T.))
	
	REQ->PB5_CODONS 	:= RQDV->CODONS
	REQ->PB5_CODETI 	    := RQDV->CODETI
	REQ->PB5_CODPRO 	:= RQDV->CODPRO
	REQ->PB5_STATUS     := RQDV->STATUS
	REQ->PB5_DESCRI	    := POSICIONE("SB1",1,xFilial("SB1")+RQDV->CODPRO,"B1_DESC")
	REQ->PB5_SALDO 	    := RQDV->SALDO
	REQ->PB5_NFORI  	    := RQDV->NFORI
	REQ->PB5_SERORI 	    := RQDV->SERORI
	REQ->PB5_DTORI        := RQDV->DTORI
	If  _lMarcall
		REQ->PB5_OK := cMarca
        If Ascan(_aMarcaEti,{|x| Upper(x[1]) == REQ->PB5_CODETI }) = 0
		   AADD(_aMarcaEti,{REQ->PB5_CODETI})

	    Endif
	 	_nMarcaEt++
	    _nMarcaUn:=REQ->PB5_SALDO+_nMarcaUn
	Else
		REQ->PB5_OK := " "
	EndIf
	REQ->(MsUnlock())
	
	RQDV->(dbskip())
	
Enddo


IF SELECT("RQDV") <> 0
	RQDV->(dbCloseArea())
EndIf

REQ->(DBGOTOP())

If _nvez>0
	oMark:obrowse:Refresh(.t.)
	oDlg:Refresh(.t.)
EndIf

DlgRefresh(.t.)

_nVez++

Return

Static Function _fCodLin()
LOCAL _lReturn:=.f.
DbSelectArea("PBA")
DbSetOrder(1)
dbSelectArea("PB4")
dbSetOrder(1)
DbSelectArea("PB7")
DbSetOrder(1)
PB7->(dbSeek(xFilial("PB7")+_cCodOns+_cCodLin))
While !Eof() .and. xFilial("PB7")+_cCodOns+_cCodLin = PB7->PB7_FILIAL+ PB7->PB7_CODONS+ PB7->PB7_CODLIN

   If PB7->PB7_FILIAL+PB7->PB7_CODONS+PB7->PB7_CODLIN=xFilial("PB7")+_cCodOns+_cCodLin .and. PB7->PB7_STATUS<>'F' .AND.;
   PB4->(DbSeek(xFilial("PB4")+_cCodOns+_cCodLin+"A")) .AND.   PBA->(DbSeek(xFilial("PBA")+_cCodOns+__cUserID)) .and.;
   _cCodOns=PBA->PBA_CODONS .AND. _cCodOns=PB4->PB4_CODONS
     	_cCodPro  := PB7->PB7_CODPRO
	    _cNumPrc := PB7->PB7_NUMPRC
	    _lReturn    := .t.
	    Exit
   EndIf
   DbSkip()
End
If !_lReturn
   Alert("Linha invแlida!!")
Endif
Return(_lReturn)

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAf045Displayณ Autor ณ Claudio D. de Souza   ณ Data ณ 16/02/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณAtualiza tela de seleao de registros da baixa autom tica     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   |Af045Display( cMarca,_linverte,oValor,oQtda )                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ATFA045								                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CRW79Display(cMarca,_linverte,oValor,oQtda)
If IsMark("PB5_OK",cMarca,_linverte)

	If Ascan(_aMarcaEti,{|x| Upper(x[1]) == REQ->PB5_CODETI }) = 0
		AADD(_aMarcaEti,{REQ->PB5_CODETI})
	Endif
	_nMarcaEt++
	    _nMarcaUn:=_nMarcaUn+REQ->PB5_SALDO

Else
	If Ascan(_aMarcaEti,{|x| Upper(x[1]) == REQ->PB5_CODETI }) = 0
		AADD(_aMarcaEti,{REQ->PB5_CODETI})
	Endif
	_nMarcaEt--
	    _nMarcaUn:=_nMarcaUn-REQ->PB5_SALDO
End
If ValType(_oMarcaUn) == "O" 
	_oMarcaUn:Refresh()
	_oMarcaEt:Refresh()
Endif

Return
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ RDMarkAllณ Autor ณ Jose Lucas            ณ Data ณ 20/05/92 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Inverter a marca para todos regitros marcados/desmarcados. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ bAllMark:={|| RdMarkAll(cAlias, _oMark, cMarca, cCp_oMark)}  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ณฑฑ
ฑฑณ          ณ _oMark  := Objeto RDMarkBrowse.                             ณฑฑ
ฑฑณ          ณ cMarca := cMarca ( _cMarca:=GetMark() ).                    ณฑฑ
ฑฑณ          ณ cCp_oMark := Campo de controle ex: E1_OK.                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ _oMark:obrowse:bAllMark                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso    ณ RDSelect()                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RDMarkAll( cAlias, _oMark, cMarca, cCp_oMark )
Local nRecno    := REQ->(Recno())
_lMarcall:=If(_lMarcall,.f.,.t.)
_lMarca:=.F.
   _nMarcaEt:=0
   _nMarcaUn:=0
REQ->(DbGoTop())
Do While !REQ->(Eof())
	REQ->(RecLock("REQ",.F.))
	If _lMarcall
		REQ->PB5_OK := cMarca
        If Ascan(_aMarcaEti,{|x| Upper(x[1]) == REQ->PB5_CODETI }) = 0
		   AADD(_aMarcaEti,{REQ->PB5_CODETI})

	    Endif
	   _nMarcaEt++
	    _nMarcaUn:=REQ->PB5_SALDO+_nMarcaUn
        
        _lMarca:=.T.
	Else
		REQ->PB5_OK := " "
	EndIf
	REQ->(MsUnlock())
	REQ->(DbSkip())
EndDo
REQ->(DbGoTo(nRecno))

_oMark:obrowse:Refresh()
If _nvez>0
	_oMark:obrowse:Refresh(.t.)
	_oMarcaUn:Refresh()
	_oMarcaEt:Refresh()	
	oDlg:Refresh(.t.)
EndIf

Return( .T. )

Static Function _fReqFil()

If !Empty(_cNumReq )
	RollBackSx8()
EndIf

If Subs(_cTipoMv,1,1) == "D"
	_cStaReq  := "W"
ElseIf Subs(_cTipoMv,1,1) == "R"
	_cStaReq  := "E"
EndIf

U_RCrwEFil()

If Subs(_cTipoMv,1,1) == "D"
	//Cria Numero de Requisi็ใo somente se hแ itens na requisi็ใo
	If lMontaBrow
		_cNumReq  := GetSX8Num("PB6","PB6_NUMREQ")
	Else
		RollBackSx8()
		_cNumReq  := " "
	EndIf
ElseIf Subs(_cTipoMv,1,1) == "R"
	_cStaReq  := "E"
	If lMontaBrow
		_cNumReq  := GetSX8Num("PB6","PB6_NUMREQ")
	Else
		RollBackSx8()
		_cNumReq  := " "
	EndIf
EndIf

Return(.T.)

Static Function _fValFil()

U_RCrwEFil()

Return(.T.)


User Function fPB7Exist(_cFilial,_cCodOns,_cCodLin)
Local _lRet:=.F.

PB7->(dbSetOrder(1))
If !PB7->(dbSeek(_cFilial+_cCodOns+_cCodLin,.T.))
	MsgStop("Linha "+_cCodLin+" nใo cadastrada!","ATENวรO")
	_lRet:=.F.
Else
	_lRet:=.T.
EndIf

Return(_lRet)
