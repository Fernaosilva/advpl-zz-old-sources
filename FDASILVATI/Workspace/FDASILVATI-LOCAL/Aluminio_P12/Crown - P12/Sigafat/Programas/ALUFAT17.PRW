#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT17  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Transferencia de Etiqueta	                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar     ณ24/04/09ณCorrecao do tamanho dos parametros            ณฑฑ
ฑฑณLuis Alberto   ณ14/10/09ณGravar campo PB5_ORIGEM (Projeto On Site      ณฑฑ
ฑฑณ               ณ        ณJaguariuna)                                   ณฑฑ
ฑฑณLuiz Cesar     ณ01/12/09ณCorrecao de travamento sem clicar no browse   ณฑฑ
ฑฑณLuis Alberto   ณ23/03/11ณRecebimento da etiqueta pelo projeto PIA      ณฑฑ
ฑฑณFelipe Geraldo ณ11/07/11ณInclusao de um dbseek no PB5 antes de incluir ณฑฑ
ฑฑณ               ณ        ณa etiqueta na tabela para evitar duplicidade  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe Geraldo ณ31/05/12ณProjeto Protheus 11 - Substituicao do SetOrderณฑฑ
ฑฑณ               ณ        ณpor OrderNickName							  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges    ณ15/10/14ณChamado 307242 - Implementa็ใo de um controle ณฑฑ
ฑฑณ               ณ        ณde transi็ใo para gera็ใo dos registros na PB5ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges    ณ28/06/17ณChamado:362811 ajuste no layout.Protheus 12   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User function ALUFAT17()
Processa( { || u__fImporta() } )
u_ALUFAT11(.F.) //Marion 10/03
Private _lMarkall:=.f.
Private _cPerg:="CRWE79"
Private oDlg,_oFiltro,_oMark,obrowse,oSituaca
Private _nVez := 0
private _cArqTrb3  := CriaTrab(NIL,.F.) //"PFIN013"
private _cArqTrb4
Private _nOpca1	  := 0
Private _cCodOns  := CriaVar("PB5_CODONS",.F.)
Private _cSituaca := CriaVar("PB5_STATUS",.F.)
Private _cNfOriDe  := CriaVar("PB5_NFORI",.F.)
Private _cNfOriAte := CriaVar("PB5_NFORI",.F.)
Private _cSerOriDe := CriaVar("PB5_SERORI",.F.)
Private _cSerOriAte:= CriaVar("PB5_SERORI",.F.)
Private _cCodProDe := CriaVar("PB5_CODPRO",.F.)
Private _cCodProAte:= CriaVar("PB5_CODPRO",.F.)
Private _cCodEtiDe := CriaVar("PB5_CODETI",.F.)
Private _cCodEtiAte:= CriaVar("PB5_CODETI",.F.)
Private _cMotSuc := Space(02) //Marion 10/03
Private _nQtdOri,_cStatus
Private _aStatus := {}
Private _aSituaca := {}
Private _nRecProd	:= 0
Private _aButton   := {}
aadd(_aButton , {"BAR", { || _fLegEti()}, "Legenda", "Legenda" } )
Private nUsado	  := 0
Private _cMarca    := Getmark()
Private _nTotalUn := _nTotalEt := _nMarcaUn := _nEtMarca := 0
Private _aTotalEti := {}
Private _aMarcaEti := {}
Private _cAlias:="ETIQ"
Private _cCp_oMark:="PB5_OK"
Private _cEtiquetaR:="       "
Private _aCores := { {'PB5_STATUS = "T"', 'BR_VERDE' },;    //TRANSITO
{'PB5_STATUS = "W"', 'BR_VERMELHO' },; //WIP
{'PB5_STATUS = "E"', 'BR_AZUL'},;      //ESTOQUE
{'PB5_STATUS = "H"', 'BR_AMARELO'},;   //HFI 
{'PB5_STATUS = "H"', 'BR_LARANJA'},;   //SUCATA
{'PB5_STATUS = "F"', 'BR_CINZA'}}     //FATURADA

Private _acampos	:= {	 {"PB5_OK"        ,"C",02,0 },;
{"PB5_FILIAL"  ,"C",02,0 },;
{"PB5_STATUS"  ,"C",01,0 },;
{"PB5_CODONS"  ,"C",08,0 },;
{"PB5_CODETI " ,"C",07,0 },;
{"PB5_CODPRO"  ,"C",15,0 },;
{"PB5_DESCRI"  ,"C",25,0 },;
{"PB5_QTDORI"  ,"N",17,3 },;
{"PB5_SALDO"  ,"N",17,3 },;
{"PB5_QTDQRM"  ,"N",17,3 },;
{"PB5_NFORI"  ,"C",09,0 },;
{"PB5_SERORI " ,"C",03,0 },;
{"PB5_NFFAT"  ,"C",09,0 },;
{"PB5_SERFAT" ,"C",03,0 },;
{"PB5_NFRETS"  ,"C",09,0 },;
{"PB5_SRRETS"  ,"C",03,0 },;
{"PB5_TRANSP" ,"C",01,0 },;
{"PB5_MOTHFI" ,"C",06,0 },;
{"PB5_MOTHS" ,"C",01,0 }}

Private _acampos2 := {	 {"PB5_OK",,"Ok",""},;
{"PB5_CODONS" ,,"On Site","@X",""},;
{"PB5_CODETI" ,,"Etiqueta","@X",""},;
{"PB5_CODPRO" ,,"Produto","@X",""},;
{"PB5_DESCRI" ,,"Descri็ใo","@X",""},;
{"PB5_SALDO" ,,"Saldo","@E 9,999,999,999.999",""},;
{"PB5_NFORI"  ,,"Nf Ori","@X",""},;
{"PB5_SERORI" ,,"Serie Ori","@X",""},;
{"PB5_NFFAT"  ,,"Nf Fat","@X",""},;
{"PB5_SERFAT" ,,"Serie Fat","@X",""},;
{"PB5_NFRETS" ,,"Nf.Ret.HFI","@X",""},;
{"PB5_SRRETS" ,,"Ser.Ret.HFI","@X",""},;
{"PB5_TRANSP" ,,"Transferir Para","@X",""},;
{"PB5_MOTHFI" ,,"Mot. HFI","@X",""},;
{"PB5_MOTHS",,"Hfi/Sucata","@X",""}}
Private _lRet      := .T.

// LUIZ CESAR - 24/04/2009 - Completar campos conforme tamanho
_cNfOriAte  := Replicate("Z",Len(_cNfOriAte))
_cSerOriAte := Replicate("Z",Len(_cSerOriAte))
_cCodProAte := Replicate("Z",Len(_cCodProAte))
_cCodEtiAte := Replicate("Z",Len(_cCodEtiAte))
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Tela                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_lInverte :=.F.
aAdd(_aSituaca,'T-TRANSITO')
aAdd(_aSituaca,'E-ESTOQUE')
aAdd(_aSituaca,'W-WIP')
aAdd(_aSituaca,'H-HFI')
aAdd(_aSituaca,'S-SUCATA')
aAdd(_aSituaca,'F-FATURADA')
aAdd(_aSituaca,'D-DEVOLVIDA')
aAdd(_aSituaca,'O-TODAS')

_cSituaca:="T-TRANSITO"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Filtro                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If _nVez < 1

// Luiz Cesar - 01/12/2009 - mudanca do tratamento do MSAguarde para evitar situacoes de travamentos
   MsAguarde({|| U_CrwEFil79()},"Aguarde ","Este processamento podera levar alguns minutos...")

EndIf

While _lRet
// Alex Borges - 28/06/17	
	define Dialog oDlg title 'Recebimento de Cargas' from 000,000 to 680,1024 pixel
	
	@ 035,010 say	'Cod.On Site:' 	size 060,07 of oDlg pixel
	@ 050,010 say	'Status  :' 	size 060,07 of oDlg pixel
	@ 035,130 say	'Nota De :' 	size 060,07 of oDlg pixel
	@ 035,250 say	'Nota Ate:' 	size 060,07 of oDlg pixel
	@ 050,130 say	'Serie De :' 	size 060,07 of oDlg pixel
	@ 050,250 say	'Serie Ate:' 	size 060,07 of oDlg pixel
	@ 065,130 say	'Produto De :'	size 060,07 of oDlg pixel
	@ 065,250 say	'Produto Ate:'	size 060,07 of oDlg pixel
	@ 080,130 say	'Etiqueta De :' size 060,07 of oDlg pixel
	@ 080,250 say	'Etiqueta Ate:' size 060,07 of oDlg pixel
	
	@ 035,050 MSGET _cCodOns  F3 "PBA" VALID U_fExistPBA(_cCodOns,__cUserID).AND._fValFil() Picture '@!' SIZE 060,07 PIXEL OF oDlg
	@ 050,050 MSCOMBOBOX oSituaca VAR _cSituaca ITEMS _aSituaca VALID VldSitu().AND._fValFil()  SIZE 60,50 OF oDlg PIXEL
	@ 035,160 MSGET _cNfOriDe   Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg  
	@ 035,290 MSGET _cNfOriAte  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg  
	@ 050,160 MSGET _cSerOriDe  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 050,290 MSGET _cSerOriAte Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 065,160 MSGET _cCodProDe  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 065,290 MSGET _cCodProAte Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 080,160 MSGET _cCodEtiDe  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 080,290 MSGET _cCodEtiAte Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	
	@220,011 TO 249,500 LABEL '' OF oDlg  PIXEL
	
	@ 230,040 say 'Total Unidade:'  size 060,07 of oDlg pixel
	@ 230,070 Say _nTotalUn Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg
	@ 230,100 say 'Total Etiqueta:' size 060,07 of oDlg pixel
	@ 230,130 Say  _nTotalEt Picture '@E 999,999' SIZE 060,07 PIXEL OF oDlg	
	   
	@ 230,210 say  'Marcados Unidade:'  size 060,07 of oDlg pixel
	@ 230,250 Say _oMarcaUn Var _nMarcaUn   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg

	@ 230,280 say 'Marcados Etiqueta:' size 060,07 of oDlg pixel
	@ 230,320 Say _oMarcaEt Var _nEtMarca   Picture '@E 999,999' SIZE 060,07 PIXEL OF oDlg
	
	@ 225,405 BUTTON _oRecebe  PROMPT "Receber NF"   SIZE 040,12 ACTION fRecNFT("RECEBE")  OF oDlg PIXEL
    @ 225,450 BUTTON _oEstNf   PROMPT "Estorna NF"   SIZE 040,12 ACTION fRecNFT("ESTORNA") OF oDlg PIXEL
	
	altera:=.T.
	
	_oMark:=MsSelect():New(_calias,_cCp_oMark,"",_acampos2,@_linverte,@_cMarca,{095, 010, 200, 498},,,,,_aCores)
	_oMark:bMark:= {||CRW79Display(_cMarca,_linverte,_oMarcaUn,_oMarcaEt)}
	_oMark:obrowse:bAllMark := {||RdMarkAll(_cAlias, _oMark, _cMarca, _cCp_oMark)}
	_oMark:obrowse:lhasMark = .T.
	_oMark:obrowse:lCanAllmark := .F.

	_nOpca1    := 0
	_nRecProd := 0
	_nReg     := (Alias())->(Recno())
	
	ACTIVATE DIALOG oDlg ON INIT EnchoiceBar(oDlg,{||iif(VldTela(),(_nOpca1:=1,oDlg:End()),oDlg:refresh())},{||(_nOpca1:=2, oDlg:End())},,_aButton)
	
	If _nOpca1 == 1 // Se confirmado o processamento
		
		fTrfMarca(_cAlias,_nReg,_nOpca1)
		
//		_lRet:=.F.
		
	ElseIf _nOpca1 == 2 //Se abandonado o processamento
		
		_lRet:=.F.
		
	Else
		
		Exit
		
	Endif
	
EndDo

If SELECT("ETIQ")<>0
	ETIQ->(dbclosearea())
EndIf
If SELECT("TPB5")<>0
	TPB5->(dbclosearea())
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fTransEtiบAutor  ณAntonio Domingos    บ Data ณ  02/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Transferencia de Etiqueta                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function _fTransEti()

Local _aGetArea := GetArea()
Local _aPB5GetA := PB5->(GetArea())
Local _cCampo
Local _lRet := .T.   


PB5->(DbSetOrder(1))

for _ni := 1 to len(aCols)
	_cNota:=GdFieldGet("PB5_NFORI",_ni)
	_cSerie:=GdFieldGet("PB5_SERORI",_ni)
	_cCodOns  := GdFieldGet("PB5_CODONS",_ni)
	_cCodEti  := GdFieldGet("PB5_CODETI",_ni)
	_cCodPro  := GdFieldGet("PB5_CODPRO",_ni)
	_cAtuTra  := GdFieldGet("PB5_TRANSP",_ni)
	If _cAtuTra $ "HS"
		_cHistor  := GdFieldGet("PB5_MOTHS",_ni)
	Else
		_cHistor  := "TRANSF P/"+fAchaHis(_cAtuTra)
	EndIf
	_nQtdSal  := GdFieldGet("PB5_SALDO",_ni)
	_cAtuSta  := GdFieldGet("PB5_STATUS",_ni)
    _cDoc     := " "  
    _cMotSuc  := " "

		If PB5->(dbseek(xFilial("PB5")+_cCodOns + _cCodEti + _cCodPro+_cNota+_cSerie))
			If PB5->(RecLock("PB5", .F.))
               _cTipoMov:="EST"
			   PB5->PB5_STATUS := _cAtuTra
			   PB5->PB5_TRANSP := ""
			   If  _cAtuTra $ "SH"
                  If _cAtuTra="S"
                    PB5->PB5_QTDSUC:= PB5->PB5_QTDSUC+PB5->PB5_QTDHFI
                    _cTipoMov := "SUC"                        
                    _cMotSuc  := substr(_cHistor,1,2)      
                    _nQtdSal  := PB5->PB5_QTDHFI
                    PB5->PB5_QTDHFI:=0       
                  Endif
                  If _cAtuTra="H"
                    PB5->PB5_QTDHFI := PB5->PB5_QTDHFI+PB5->PB5_SALDO
                    PB5->PB5_MOTHFI := SUBSTR(_cHistor,1,2)
                    _cTipoMov:="HFI"
			        PB5->PB5_SALDO:=0
                  Endif

			   Endif   
			   If _cAtuSta="H" .and. _cAtuTra $ "E"
                    PB5->PB5_SALDO:=PB5->PB5_QTDHFI +PB5->PB5_SALDO
                    _cTipoMov:="EST"
                    PB5->PB5_QTDHFI:=0
                    PB5->PB5_MOTHFI:=""
			   Endif
			   PB5->(MsUnlock())
			
			   _cDoc := PB5->PB5_NFORI
			
			   U_fAtuPB6(_cCodOns,_cCodEti,_cCodPro,_nQtdSal,_cAtuSta,_cAtuTra,_cHistor,_cDoc, _cTipoMov,_cMotSuc)
			Endif
		EndIf
	
next _ni
                 
RestArea(_aGetArea)
RestArea(_aPB5GetA)

return(_lRet)

//************************************************************************************************************
Static Function _fLegEti()
//************************************************************************************************************

BrwLegenda("Etiqueta","legenda",{{"BR_VERDE","TRANSITO"},;
{"BR_VERMELHO","WIP"},;
{"BR_AZUL","ESTOQUE"},;
{"BR_AMARELO","HFI"},;     
{"BR_CINZA","FATURADA"},;
{'BR_LARANJA',"SUCATA"}})   //SUCATA

Return(.T.)


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ RDMarkAllณ Autor ณ Jose Lucas            ณ Data ณ 20/05/92 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Inverter a marca para todos regitros marcados/desmarcados. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ bAllMark:={|| RdMarkAll(cAlias, _oMark, _cMarca, cCp_oMark)}  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ณฑฑ
ฑฑณ          ณ _oMark  := Objeto RDMarkBrowse.                             ณฑฑ
ฑฑณ          ณ _cMarca := _cMarca ( _cMarca:=GetMark() ).                    ณฑฑ
ฑฑณ          ณ cCp_oMark := Campo de controle ex: E1_OK.                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ _oMark:obrowse:bAllMark                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso    ณ RDSelect()                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RDMarkAll( cAlias, _oMark, _cMarca, cCp_oMark )
Local nRecno    := ETIQ->(Recno())
 _lMarkall:=if( _lMarkall,.f.,.t.)
 
   _nEtMarca:=0
   _nMarcaUn:=0

ETIQ->(DbGoTop())
Do While !ETIQ->(Eof())
	ETIQ->(RecLock("ETIQ",.F.))
	If  _lMarkall
		ETIQ->PB5_OK := _cMarca
        If Ascan(_aMarcaEti,{|x| Upper(x[1]) == ETIQ->PB5_CODETI }) = 0
		   AADD(_aMarcaEti,{ETIQ->PB5_CODETI})

	    Endif
	   _nEtMarca++
      
       If ETIQ->PB5_STATUS $ "HS"
 	      _nMarcaUn:=ETIQ->PB5_QTDORI+_nMarcaUn
       Else
	      _nMarcaUn:=ETIQ->PB5_SALDO+_nMarcaUn
	   Endif   

	Else
		ETIQ->PB5_OK := " "


	EndIf
	ETIQ->(MsUnlock())
	ETIQ->(DbSkip())
EndDo


ETIQ->(DbGoTo(nRecno))

_oMark:obrowse:Refresh()
If _nvez>0
	_oMark:obrowse:Refresh(.t.)
	_oMarcaUn:Refresh()
	_oMarcaEt:Refresh()	
	oDlg:Refresh(.t.)
EndIf

Return( .T. )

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

if empty(_cCodOns)
	Msgstop("Informe o c๓digo On Site.")
	_lRet := .F.
endif

if empty(_cSituaca)
	Msgstop("Informe o Status da Etiqueta.")
	_lRet := .F.
endif



return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTRAN   บAutor  ณAntonio Domingos    บ Data ณ  02/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a Transferencia                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function VldTran()
local _lRet := .T.

If !Subs(_cSituaca,1,1) $ "ODTEHSW"
	Msgstop("Situa็ใo invแlida!!!","ATENวรO!!!","Digite uma Situa็ใo vแlida!!!")
	_lRet := .F.
EndIf

return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑออฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณ_fMQueryPB5 บAutor  ณAntonio             บ Data ณ  07/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta query do Arquivo PB5 Etiquetas On Site.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fMQueryPB5()

Local cQuery := " "

If SELECT("TPB5") <> 0
	TPB5->(dbCloseArea())
EndIf

CQUERY := " SELECT PB5.* FROM "+RETSQLNAME('PB5')+" PB5 "
CQUERY += " WHERE PB5.PB5_FILIAL =  '"+xFilial('PB5')+"' "
CQUERY += " AND PB5.PB5_CODONS   =  '"+_cCodOns+"' "
If !Empty(_cSituaca) .AND. Subs(_cSituaca,1,1) <> "O"
	CQUERY += " AND PB5.PB5_STATUS   =  '"+Subs(_cSituaca,1,1)+"' "
EndIf
CQUERY += " AND PB5.PB5_NFORI    >= '"+_cNfOriDe+"' "
CQUERY += " AND PB5.PB5_NFORI    <= '"+_cNfOriAte+"' "
CQUERY += " AND PB5.PB5_SERORI   >= '"+_cSerOriDe+"' "
CQUERY += " AND PB5.PB5_SERORI   <= '"+_cSerOriAte+"' "
CQUERY += " AND PB5.PB5_CODETI   >= '"+_cCodEtiDe+"' "
CQUERY += " AND PB5.PB5_CODETI   <= '"+_cCodEtiAte+"' "
CQUERY += " AND PB5.PB5_CODPRO   >= '"+_cCodProDe+"' "
CQUERY += " AND PB5.PB5_CODPRO   <= '"+_cCodProAte+"' "
CQUERY += " AND PB5.D_E_L_E_T_   <> '*' "
CQUERY += " ORDER BY PB5.PB5_FILIAL,PB5.PB5_CODONS,PB5.PB5_CODETI,PB5.PB5_CODPRO "
       
cQuery := CHANGEQUERY(cQuery)

TcQuery cQuery ALIAS TPB5 NEW

// Marion 03/039/2009
TcSetField("TPB5","PB5_NFORI" ,"C",09,0)                                    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fContLatas บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para executar o controle de Latas conforme inform็๕es  บฑฑ
ฑฑบ          ณdigitadas pelo usuario                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fContLatas(_cCodOns1,_cCodEti1,_cCodPro1,_nQtdOri1)

Private lRet  := .T.
Private lRetP := .T.
Private	_nQtdFal := CriaVar("PB5_QTDFAL") // Quantidade Faltantes
Private	_nQtdQrm := Criavar("PB5_QTDQRM") // Quantidade QRM
Private	_nQtdAma := CriaVar("PB5_QTDAMA") // Quantidade Amassadas
Private _nQtdSal := _nQtdOri1
Private _nQtdOri := _nQtdOri1
Private _oCRW80
Private _cCadastro := "Controle de Latas"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa variaveis                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If _cSituaca == "T" //T-TRANSITO SO PARA E-ESTOQUE,H-HFI
	aAdd(_aStatus  ,'E-ESTOQUE')
	aAdd(_aStatus  ,'H-HFI')
ElseIf _cSituaca == "H" //H-HFI SO PARA E-ESTOQUE,S-SUCATA E T-TRANSITO
	aAdd(_aStatus  ,'E-ESTOQUE')
	aAdd(_aStatus  ,'S-SUCATA')
    aAdd(_aStatus  ,'T-TRANSITO')
ElseIf _cSituaca == "E" //E-ESTOQUE SO PARA H-HFI E T-TRANSITO
	aAdd(_aStatus  ,'T-TRANSITO')
	aAdd(_aStatus  ,'H-HFI')
Else
	MsgStop("Situa็ใo Invแlida")
EndIf

_nQtdFal  := _nQtdQrm := _nQtdAma := 0
_cTipoHfi := " "

define Dialog _oCRW80 title 'Transferencia/Controle de Latas' from 010,001 to 400,650 pixel

@ 030,005 Say OemToAnsi("Situa็ใo Atual") PIXEL
@ 030,050 MsGet _cSituaca picture "@!" WHEN .F. SIZE 20,10 OF _oCRW80 PIXEL
@ 045,005 Say OemToAnsi("Transfere p/") PIXEL
@ 045,050 MSCOMBOBOX oStatus VAR _cStatus ITEMS _aStatus VALID VldTran() SIZE 100,50 OF _oCRW80 PIXEL
@ 045,155 Say OemToAnsi("Tipos HFI") PIXEL
@ 045,205 MsGet _cTipoHfi F3 "ZB" picture "@!" WHEN Subs(_cStatus,1,1)=="H" SIZE 20,10 OF _oCRW80 PIXEL
@ 060,005 Say OemToAnsi("Qtde Original:") Size 050,030 OF _oCRW80 PIXEL
@ 060,050 MsGet _nQtdOri Picture "@E 999,999.999" SIZE 70,9 OF _oCRW80 PIXEL
@ 075,005 Say OemToAnsi("Qtde Faltantes:") Size 050,030 OF _oCRW80 PIXEL
@ 075,050 MsGet _nQtdFal Picture "@E 999,999.999" Valid _fCalcula() SIZE 70,9 OF _oCRW80 PIXEL
@ 090,005 Say OemToAnsi("Qtde Amassadas:") Size 050,030 OF _oCRW80 PIXEL
@ 090,050 MsGet _nQtdAma Picture "@E 999,999.999" Valid _fCalcula() SIZE 70,9 OF _oCRW80 PIXEL
@ 105,005 Say OemToAnsi("Qtde QRM......:") Size 050,030 OF _oCRW80 PIXEL
@ 105,050 MsGet _nQtdQRM Picture "@E 999,999.999" Valid _fCalcula() SIZE 70,9 OF _oCRW80 PIXEL
@ 120,005 Say OemToAnsi("Saldo.........:") Size 050,030  OF _oCRW80 PIXEL
@ 120,050 MsGet _nQtdSal Picture "@E 999,999.999" When .F. SIZE 70,9 OF _oCRW80 PIXEL

@ 135,050 BmpButton Type 1   Action fAtuPB5()

Activate Dialog _oCRW80 CENTERED

//Close(_oCRW80)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fAtuaPB5   บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Atualizar a tabela de Etiquetas On site - PB5     บฑฑ
ฑฑบ          ณConforme altera็๕es da Rotina de Conf.de Latas                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fAtuPB5()

//Muda Status da Etiqueta conforme movimento
PB5->(RECLOCK("PB5",.F.))
PB5->PB5_STATUS := SUBS(_cStatus,1,1)
PB5->PB5_QTDFAL := _nQTDFAL
PB5->PB5_QTDAMA := _nQTDAMA
PB5->PB5_QTDQRM := _nQTDQRM
PB5->PB5_SALDO  := _nQtdOri - _nQtdFal - _nQtdAma - _nQtdQrm
PB5->(MsUnLock())

_cCodOns:=PB5->PB5_CODONS
_cCodEti:=PB5->PB5_CODETI
_cCodPro:=PB5->PB5_CODPRO
_nQtdSal:=PB5->PB5_SALDO
_cHistor:=AchaHis(_cStatus)
_cDoc   :=PB5->B5_NFORI
_cTipoMov:="NOT"
//ATUALIZA MOVIMENTO
u_fAtuPB6(_cCodOns,_cCodEti,_cCodPro,_nQtdSal,_cSituaca,_cStatus_cHistor,_cDoc, _cTipoMov)

lRet:=.F.
Close(_oCRW80)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fFecha     บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Fechar tela de Controle de Latas                  บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fFecha()

lRet:=.F.

Close(_oCRW80)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ _fCalcula  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Calcular o saldo atual da tela de Controle        บฑฑ
ฑฑบ          ณde Latas                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fCalcula()

_nQtdSal := _nQtdOri - _nQtdFal - _nQtdAma - _nQtdQRM

_oCRW80:Refresh()

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CrwEFil79  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Filtro da Msselect da Tela de Recebimento de      บฑฑ
ฑฑบ          ณde Cargas                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CrwEFil79()

Local _cFilter1

_aCores := {{'PB5_STATUS = "T"', 'BR_VERDE' },;  //TRANSITO
{'PB5_STATUS = "W"', 'BR_VERMELHO' },;  //WIP
{'PB5_STATUS = "E"', 'BR_AZUL'},;  //ESTOQUE
{'PB5_STATUS = "H"', 'BR_AMARELO'},;  //HFI
{'PB5_STATUS = "S"', 'BR_LARANJA'},;  //SUCATA
{'PB5_STATUS = "F"', 'BR_CINZA'}}//FATURADO

dbSelectArea("PB5")
dbgotop()

If SELECT("ETIQ") <> 0
	ETIQ->(DbCloseArea())
	Ferase(_cArqTrb3+OrdBagExt())      
	_cArqTrb3  := CriaTrab(NIL,.F.)
EndIf

If SELECT("TPB5") <> 0
	TPB5->(DbCloseArea())
EndIf

_cChave  := "PB5_CODONS+PB5_CODETI+PB5_CODPRO"
dbcreate(_cArqTrb3,_acampos)
dbUseArea(.T.,,_cArqTrb3,"ETIQ",.F.,.F.)

IndRegua("ETIQ",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

_fMQueryPB5()

_nTotalUn:=_nTotalEt:=0
_nEtMarca:=0
_nMarcaUn:=0             
_aTotalEti:={}
_aMarcaEti:={}
TPB5->(dbgotop())
while TPB5->(!eof())
	                   
	If TPB5->PB5_STATUS $ "HS"
   	   _nTotalUn:=TPB5->PB5_QTDORI+_nTotalUn	
	Else
	   _nTotalUn:=TPB5->PB5_SALDO+_nTotalUn
	Endif   
	
	If Ascan(_aTotalEti,{|x| Upper(x[1]) == TPB5->PB5_CODETI }) = 0
		AADD(_aTotalEti,{TPB5->PB5_CODETI})
		_nTotalEt++
	Endif
	
	ETIQ->(RecLock("ETIQ",.T.))
	ETIQ->PB5_CODONS 	:= TPB5->PB5_CODONS
	ETIQ->PB5_CODETI 	:= TPB5->PB5_CODETI
	ETIQ->PB5_CODPRO 	:= TPB5->PB5_CODPRO
	ETIQ->PB5_STATUS    := TPB5->PB5_STATUS
	ETIQ->PB5_DESCRI	:= Substr(POSICIONE("SB1",1,xFilial("SB1")+TPB5->PB5_CODPROD,"B1_DESC"),1,25)
	ETIQ->PB5_QTDORI	:= TPB5->PB5_QTDORI
	ETIQ->PB5_SALDO	:= TPB5->PB5_SALDO
	ETIQ->PB5_NFORI  	:= TPB5->PB5_NFORI
	ETIQ->PB5_SERORI 	:= TPB5->PB5_SERORI
	ETIQ->PB5_NFFAT  	:= TPB5->PB5_NFFAT
	ETIQ->PB5_SERFAT	:= TPB5->PB5_SERFAT
	ETIQ->PB5_NFRETS  	:= TPB5->PB5_NFRETS
	ETIQ->PB5_SRRETS	:= TPB5->PB5_SRRETS
	ETIQ->PB5_QTDQRM:= TPB5->PB5_QTDQRM
	ETIQ->PB5_TRANSP 	:= " "
    ETIQ->PB5_MOTHFI  	:= TPB5->PB5_MOTHFI
	ETIQ->PB5_MOTHS  	:= " "    
	If  _lMarkall
		ETIQ->PB5_OK := _cMarca
        If Ascan(_aMarcaEti,{|x| Upper(x[1]) == ETIQ->PB5_CODETI }) = 0
		   AADD(_aMarcaEti,{ETIQ->PB5_CODETI})

	    Endif
	 	_nEtMarca++
        If ETIQ->PB5_STATUS $ "HS"
  	       _nMarcaUn:=ETIQ->PB5_QTDORI+_nMarcaUn
        Else
   	      _nMarcaUn:=ETIQ->PB5_SALDO+_nMarcaUn
   	    Endif  
	Else
		ETIQ->PB5_OK := " "
	EndIf
	ETIQ->(MsUnlock())
	
	TPB5->(dbskip())
	
Enddo

TPB5->(dbCloseArea())

ETIQ->(DBGOTOP())

If _nvez>0
	_oMark:obrowse:Refresh(.t.)
	oDlg:Refresh(.t.)
EndIf

_nVez++                                                       

Return (.t.)

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAf045Displayณ Autor ณ Claudio D. de Souza   ณ Data ณ 16/02/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณAtualiza tela de seleao de registros da baixa autom tica     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   |Af045Display( _cMarca,_linverte,oValor,oQtda )                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ATFA045								                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CRW79Display(_cMarca,_linverte,oValor,oQtda)

If IsMark("PB5_OK",_cMarca,_linverte)
	If Ascan(_aMarcaEti,{|x| Upper(x[1]) == ETIQ->PB5_CODETI }) = 0
		AADD(_aMarcaEti,{ETIQ->PB5_CODETI})
	Endif
	_nEtMarca++
    If ETIQ->PB5_STATUS $ "HS"
       _nMarcaUn:=_nMarcaUn+ETIQ->PB5_QTDORI
    Else   
       _nMarcaUn:=_nMarcaUn+ETIQ->PB5_SALDO
    Endif   

Else
	If Ascan(_aMarcaEti,{|x| Upper(x[1]) == ETIQ->PB5_CODETI }) = 0
		AADD(_aMarcaEti,{ETIQ->PB5_CODETI})
	Endif
	_nEtMarca--
    If ETIQ->PB5_STATUS $ "HS"
       _nMarcaUn:=_nMarcaUn-ETIQ->PB5_QTDORI
    Else   
       _nMarcaUn:=_nMarcaUn-ETIQ->PB5_SALDO
    Endif   
End
If ValType(_oMarcaUn) == "O" 
	_oMarcaUn:Refresh()
	_oMarcaEt:Refresh()
Endif
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFina045Inverte    ณRicardo Farinelli   บ Data ณ  01/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInverte e grava a marcacao na markBrowse                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fina045                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _linverte(_cMarca,_oMark)

Local _nReg := ETIQ->(Recno())

ETIQ->(dbGoTop())
While !ETIQ->(Eof())
	ETIQ->(RecLock("ETIQ",.F.))
	IF ETIQ->(PB5_OK) == _cMarca
		ETIQ->(PB5_OK) := "  "
	Else
		ETIQ->(PB5_OK) := _cMarca
	Endif
	ETIQ->(dbSkip())
Enddo
ETIQ->(dbGoto(_nReg))
_oMark:obrowse:ForceRefresh(.t.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFina045Inverte    ณRicardo Farinelli   บ Data ณ  01/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInverte e grava a marcacao na markBrowse                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fina045                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER Function fAtuPB6(_cCodOns,_cCodEti,_cCodPro,_nQtdOri,_cSituaca,_cStatus,_cHistor,_cDoc,_cTipoMov,_cMotSuc,_cNumPrc,_cCodLin)

If _cTipoMov == Nil
	_cTipoMov := " "
EndIf

//Atualiza a tabela de Movimenta็๕es da Etiqueta On Site
PB6->(RECLOCK("PB6",.T.))
PB6->PB6_FILIAL := xFilial("PB6")
PB6->PB6_CODONS := _cCodOns
PB6->PB6_CODETI := _cCodEti
PB6->PB6_CODPRO := _cCodPro
PB6->PB6_QUANT  := _nQtdOri
PB6->PB6_DATA   := dDatabase
PB6->PB6_HORA   := TIME()
PB6->PB6_ORIGEM := Substr(_cSituaca,1,1)
PB6->PB6_DESTIN := Substr(_cStatus,1,1) 
PB6->PB6_USUARI := SUBST(cUsuario,7,15)
PB6->PB6_HISTOR := _cHistor
PB6->PB6_TIPOMV := _cTipoMov
PB6->PB6_MOTSUC := _cMotSuc
PB6->PB6_DOC    := _cDoc
If _cCodLin<>nil
  PB6->PB6_CODLIN:=_cCodLin
Endif
IF _cNumPrc<> nil
  PB6->PB6_NUMPRC:=_cNumPrc
Endif
PB6->(MsUnLock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fRecNFT   		ณAntonio             บ Data ณ  10/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecebe Todas as etiquetas da Nota Fiscal para o Deposito    บฑฑ
ฑฑบ          ณFechado                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fRecNFT(_cOperacao)

Local _aATUGetArea:=GetArea()
Local _aPB5GetArea:=PB5->(GetArea())
Local _aPB6GetArea:=PB6->(GetArea())
Local _aCB0GetArea:=CB0->(GetArea())
Local _lContinua := .T.
Local _cChave,nQtdRec:=0
Local _cNota  := CriaVar("CB0_NFSAI")
Local _cSerie := CriaVar("CB0_SERIES")
Local _nQtde  := 0
Local _cDeTipo   := "T" // Tipo igual a "T" utilizado para recebimento de Nota
Local _cParaTipo := "E" // Tipo igual a "T" transfere para tipo E-Estoque
Local _cHistor   := "ENTRADA(S) NF P/EST"
Local _cDescOper := "Recebimento"

If Empty(_cCodOns)
	MsgStop("Informe o codigo do Cliente!!!","Aten็ใo")
	Return
EndIf

EtiqueR()
If Empty(_cEtiquetaR)
   _lContinua:=.f.
Else 

   DbSelectArea("PB5")
   DbSetOrder(1)
   If !Dbseek(xFilial("PB5")+ _cCodOns+_cEtiquetaR)
      Alert("Etiqueta "+_cEtiquetaR+" nใo encontrada!")
      _lContinua:=.f.     
   Endif   

   If _cOperacao == "RECEBE" .and. PB5->PB5_STATUS<>"T"
      Alert("Para efetuar o recebimento de Notas Fiscais deve-se digitar uma Etiqueta em Transito")
      _lContinua:=.f.     
   endif

   If _cOperacao == "ESTORNA" .and. PB5->PB5_STATUS<>"E"
      Alert("Para efetuar o estorno de recebimento de Notas Fiscais deve-se digitar uma Etiqueta em Estoque")
      _lContinua:=.f.     
   endif

   //Alberto - 23/03/11 - Recebimento etiquetas do PIA
   If PB5->PB5_ORIGEM ='P' // Etiqueta originaria do PIA
	   DbselectArea("PAH")
	   DbSetOrder(1)
	   If !DbSeek(xFilial("PAH")+_cEtiquetaR) 
    	  Alert("Etiqueta "+_cEtiquetaR+" nใo encontrada na tabela PAH(PIA)!")
	      _lContinua:=.f.
	   Endif
   Else
	   DbselectArea("CB0")
	   DbSetOrder(1)
	   If !DbSeek(xFilial("CB0")+_cEtiquetaR) 
    	  Alert("Etiqueta "+_cEtiquetaR+" nใo encontrada!")
	      _lContinua:=.f.
	   Endif
   Endif


Endif   

If _lContinua
   
   //Alberto - 23/03/11 - Recebimento etiquetas do PIA

   If PB5->PB5_ORIGEM ='P' // Etiqueta originaria do PIA
	   _cNota  := PAH->PAH_A_NFFT
	   _cSerie := PAH->PAH_A_SERF
	   _nQtde:=0
        
	   DbsetOrder(5)
	   Dbseek(xFilial("PAH")+_cNota+_cSerie)

	   _nQtdMin := PAH->PAH_A_QTD

	   While !EOF() .and. xFilial("PAH")=PAH->PAH_FILIAL.AND._cSerie = PAH->PAH_A_SERF .AND. _cNota  = PAH->PAH_A_NFFT
    	  _nQtde:=_nQtde+PAH->PAH_A_QTD
                              
	     if _nQtdMin < PAH->PAH_A_QTD
    	    _nQTdMin := PAH->PAH_A_QTD
	     endif                   
            
    	 Dbskip()
	   End
   Else
	   _cNota  := CB0->CB0_NFSAI
	   _cSerie := CB0->CB0_SERIES
	   _nQtde:=0
        
	   //DbsetOrder(10) //Alex Borges 23/02/2018 - Chamado 362811 
	   dbOrderNickName("CB0NFSAI")
	   Dbseek(xFilial("CB0")+_cNota+_cSerie)

	   _nQtdMin := CB0->CB0_QTDE

	   While !EOF() .and. xFilial("CB0")=CB0->CB0_FILIAL.AND._cSerie = CB0->CB0_SERIES .AND. _cNota  = CB0->CB0_NFSAI
    	  _nQtde:=_nQtde+CB0->CB0_QTDE
                              
	     if _nQtdMin < CB0->CB0_QTDE            
    	    _nQTdMin := CB0->CB0_QTDE
	     endif                   
            
    	 Dbskip()
	   End
   Endif
   
   If _cOperacao == "RECEBE"		
   	  _fContLtNF(_cNota,_cSerie,_nQtde)
   ElseIf _cOperacao == "ESTORNA"		   	  
   	  _fEstNF(_cCodOns,_cNota,_cSerie)   	  
   Endif	  
   	  
   //REMONTA OS REGISTRO DA TELA DO BROWSE DA ROTINA
   U_CrwEFil79()
	
EndIf

RestArea(_aPB5GetArea)
RestArea(_aPB6GetArea)
RestArea(_aCB0GetArea)
RestArea(_aATUGetArea)

Return


User Function fExistPBA(_cCodOns,_cCodUsu)
Local _lRet:=.F.

PBA->(dbSetOrder(2))
If !PBA->(dbSeek(xFilial("PBA")+_cCodUsu+_cCodOns,.F.))
	MsgStop("Codigo On Site "+_cCodOns+" para usuแrio "+_cCodUsu+"-"+Substr(cUsuario,7,15)+" Nใo existe!!!")
	_lRet:=.F.
Else
	_lRet:=.T.
EndIf

Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTRAN   บAutor  ณAntonio Domingos    บ Data ณ  02/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a Transferencia                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function VldSitu()
local _lRet := .T.

If !(Subs(_cSituaca,1,1) $ "OEHSTWFD")
	Msgstop("Situa็ใo invแlida, Digite uma vแlida")
	_lRet := .F.
EndIf

Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fContLtNF  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para executar o controle de Latas conforme inform็๕es  บฑฑ
ฑฑบ          ณdigitadas pelo usuario                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fContLtNF(_cNota1,_cSeries1,_nQtde1)

Private lRet     := .T.
Private	_nQtdFal := CriaVar("PB5_QTDAMA") // Quantidade Faltantes
//Private	_nQtdSUC := CriaVar("PB5_QTDSUC") // Quantidade Sucata
Private	_nQtdQrm := Criavar("PB5_QTDQRM") // Quantidade QRM
Private	_nQtdAma := CriaVar("PB5_QTDAMA") // Quantidade Amassadas
Private _nQtdSal := _nQtde1
Private _nQtdOri := _nQtde1
Private _oCRW80,_cNotaSer
Private _cCadastro := "Controle de Latas"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa variaveis                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_nQtdFal  := _nQtdQrm := _nQtdAma  := 0
_cTipoHfi := " "
_cNotaSer := _cNota1+_cSeries1

While _lRet
	
	define Dialog _oCRW80 title 'Controle de Latas' from 010,001 to 400,650 pixel
	
	@ 045,005 Say OemToAnsi("Nota Fiscal") PIXEL
	@ 045,050 MsGet _cNotaSer picture "@!" WHEN .F. SIZE 35,10 OF _oCRW80 PIXEL
	@ 060,005 Say OemToAnsi("Qtde Original:") Size 050,030 OF _oCRW80 PIXEL
	@ 060,050 MsGet _nQtdOri Picture "@E 999,999.999" WHEN .F. SIZE 70,9 OF _oCRW80 PIXEL
	@ 075,005 Say OemToAnsi("Qtde Faltantes:") Size 050,030 OF _oCRW80 PIXEL
	@ 075,050 MsGet _nQtdFal Picture "@E 999,999.999" Valid _fCalcSal() SIZE 70,9 OF _oCRW80 PIXEL
	@ 090,005 Say OemToAnsi("Qtde Amassadas:") Size 050,030 OF _oCRW80 PIXEL
	@ 090,050 MsGet _nQtdAma Picture "@E 999,999.999" Valid _fCalcSal() SIZE 70,9 OF _oCRW80 PIXEL
	@ 105,005 Say OemToAnsi("Qtde QRM......:") Size 050,030 OF _oCRW80 PIXEL
	@ 105,050 MsGet _nQtdQRM Picture "@E 999,999.999" Valid _fCalcSal() SIZE 70,9 OF _oCRW80 PIXEL
	@ 120,005 Say OemToAnsi("Saldo.........:") Size 050,030  OF _oCRW80 PIXEL
	@ 120,050 MsGet _nQtdSal Picture "@E 999,999.999" When .F. SIZE 70,9 OF _oCRW80 PIXEL
	
	@ 135,050 BmpButton Type 1   Action fAtuCLT(_cCodOns,_cNotaSer)
	
	Activate Dialog _oCRW80 CENTERED
	
	Exit
	
EndDo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ _fCalcula  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Calcular o saldo atual da tela de Controle        บฑฑ
ฑฑบ          ณde Latas                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fCalcSal()

Local _lRet    :=.T.
Local _nQtdInf := 0

_nQtdSal := _nQtdOri - _nQtdFal - _nQtdAma - _nQtdQRM 

If _nQtdSal < 0
	
	MsgStop("Saldo "+Str(_nQtdSal,12,3)+" Nใo pode ser negativo!!!","Aten็ใo!!!","Aten็ใo!!!")
	
	_lRet:=.F.
	
EndIf

_nQtdInf := _nQtdFal + _nQtdAma + _nQtdQRM

If _nQtdInf > _nQtdMin

	MsgStop("Faltantes/Amassadas/Qrm "+Str(_nQtdInf,12,3)+" Nใo pode ser superior ao menor Pallet!!!","Aten็ใo!!!","Aten็ใo!!!")
	
	_lRet:=.F.
	
endif

_oCRW80:Refresh()

Return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fAtuaCLT   บAutor  ณAntonio             บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Atualizar a tabela de Etiquetas On site - PB5     บฑฑ
ฑฑบ          ณConforme altera็๕es da Rotina de Conf.de Latas                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fAtuCLT(_cCodOns,_cNotaSer2)

Local _cChave3:=xFilial("PB5")+_cCodOns+_cNotaSer2
Local _cMens := ""

_cMens := "CONFIRMA RECEBIMENTO NOTA: " + _cNotaSer2 + " ?" + Space(100)
_cMens += "AMASSADAS.: " + Transform(_nQtdAMA,"999.999") + Space(100)
_cMens += "FALTANTES.: " + Transform(_nQtdFAL,"999.999") + Space(100)
_cMens += "QRM.......: " + Transform(_nQtdQRM,"999.999") + Space(100)
_cMens += "SALDO.....: " + Transform(_nQtdSAL,"999.999") + Space(100)

If MsgYesNo(_cMens,"AVISO")
ELSE
   Return
ENDIF


//SOMENTE INCLUI SE NAO EXISTE A ETIQUETA DA NOTA CORRENTE
PB5->(DbSetOrder(2)) //INDICE 2-PB5_CODONS+PB5_NFORI+PB5_SERORI+PB5_CODETI+PB5_CODPRO
_nContador:=0
If PB5->(DbSeek(_cChave3,.T.))
	While !PB5->(Eof()) .And. PB5->(PB5_FILIAL+PB5_CODONS+PB5_NFORI+PB5_SERORI)=_cChave3
             If PB5->PB5_STATUS<>"T"
		        PB5->(Dbskip())
		        Loop
		     Endif
		     IF RecLock("PB5",.F.)
		         PB5->PB5_STATUS:="E"
                 IF _nQtdFal<>0    
                    //TRANFERE QUANTIDADE FALTANTES
			         u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nQtdFal,"E","S","FALTANTES",PB5->PB5_NFORI,"SUC",MV_PAR10)		
                     PB5->PB5_SALDO:=PB5->PB5_SALDO-_nQtdFal
                     PB5->PB5_QTDFAL:=_nQtdFal
         
		         Endif
                 IF  _nQtdAma <> 0
                     //TRANFERE QUANTIDADE AMASSADAS
			         u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nQtdAma,"E","S","AMASSADAS",PB5->PB5_NFORI,"SUC",MV_PAR09)		
                     PB5->PB5_SALDO:=PB5->PB5_SALDO-_nQtdAma
                     PB5->PB5_QTDAMA:=_nQtdAma

                 Endif
                 If _nQtdQrm >0
                    //TRANFERE QUANTIDADE QRM      
		            u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nQtdQrm,"E","S","TRANSF P/QRM",PB5->PB5_NFORI,"SUC",MV_PAR11) 		
                    PB5->PB5_SALDO:=PB5->PB5_SALDO-(_nQtdQrm)
                    PB5->PB5_QTDQRM:=_nQtdQrm

                 Endif
                    PB5->PB5_QTDSUC:=_nQtdQrm+_nQtdAma +_nQtdFal
                    _nQtdQrm:= 0  // Quantidade QRM
                    _nQtdAma := 0  // Quantidade Amassadas
                    _nQtdFal := 0  // Quantidade Faltantes       
		         DbUnlock()
				 u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,PB5->PB5_QTDORI,"T","E","NOTA",PB5->PB5_NFORI,"NOT")
				 _nContador:=_nContador+1
		     Endif		
		     PB5->(Dbskip())
		
	EndDo
EndIf
If _nContador=0
  Alert("Nใo existem itens da nota "+_cNotaSer2+" para receber! ")
Endif
lRet:=.F.
Close(_oCRW80)

Return


/*
Funcao      : ArrayBrowse(cAlias)
Parametros  : cAlias   := Alias do arquivo no SX3
cAliasDad:= (opcional) Alias do browse, de onde vem a informacao
Exemplo: TRB
Retorno     : Array para ser passado para a MSSELECT
Objetivos   : Montar a MSSELECT, com as caracteristicas do SX3
Autor       : Cristiano A. Ferreira
Data/Hora   : 16/07/99 16:37
Revisao     : 28/02/2000 10:43
Obs.        :
*/
Static FUNCTION ArrayBrowse(cAlias,cAliasDad)

Local aOrd := SaveOrd("SX3")

LOCAL aRet := {}
LOCAL aField

Default cAliasDad := cAlias

SX3->(dbSetOrder(1))
SX3->(dbSeek(cAlias))

While ! SX3->(Eof()) .And. SX3->X3_ARQUIVO == cAlias
	
	IF SX3->X3_NIVEL > cNivel .Or. ! X3Uso(SX3->X3_USADO) .Or. SX3->X3_TIPO == "M"
		SX3->(dbSkip())
		Loop
	Endif
	
	IF Upper(SX3->X3_BROWSE) != "S"
		SX3->(dbSkip())
		Loop
	Endif
	
	IF Empty(SX3->X3_PICTURE)
		aField := { &("{|| "+cAliasDad+"->("+SX3->X3_CAMPO+") }"),"", OemToAnsi(X3TITULO()) }
	Else
		aField := { &("{|| Transf("+cAliasDad+"->("+SX3->X3_CAMPO+"),'"+AllTrim(SX3->X3_PICTURE)+"') }"),"", OemToAnsi(X3TITULO()) }
	Endif
	
	IF SX3->X3_CONTEXT == "V"
		aField[1] := NIL
	Endif
	
	IF ! Empty(SX3->X3_INIBRW)
		aField[1] := &("{|| "+cAliasDad+"->("+SX3->X3_INIBRW+") }")
	Endif
	
	IF aField[1] != Nil
		aAdd(aRet,aField)
	Endif
	
	SX3->(dbSkip())
Enddo

RestOrd(aOrd)

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณfTrfMarca ณ Autor ณ Gilson do Nascimento  ณ Data ณ 02/05/95 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de Transferencia dos itens marcados               ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ fTrfMarca()                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Crown                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fTrfMarca(cAlias,nReg,nOpc)

Private _nOpca1	:= 0
Private _aOldArea :=GetArea()
Private nUsado	:= 0
Private aHeader	:= {}
Private aCols
Private aRotina := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5},{"","",0,6},{"","",0,7}}
Private aSize  	:= MsAdvSize(,.F.,400)
Private aObjects:= { { 50, 25, .T., .F. } , { 250, 250, .T., .T. }}
Private aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj := MsObjSize( aInfo, aObjects, .T. )
Private _aButton := {}
Private VISUAL := nOpc == 2
Private INCLUI := nOpc == 3
Private ALTERA := nOpc == 4
Private EXCLUI := nOpc == 5
Private GERASC:= nOpc == 6
Private EFETIVA:= nOpc == 7
//Private _nOpca1:=0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Arquivo de Trabalho                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_fCriaTrb()

ETIQ->(dbGotop())

While !ETIQ->(EOF())
	
	If !Empty(ETIQ->PB5_OK)  .AND. !ETIQ->PB5_STATUS $'DF' .AND.  If(ETIQ->PB5_SALDO>0,.T.,ETIQ->PB5_STATUS='H')
		
		TRB2->(RECLOCK("TRB2",.T.))
		TRB2->PB5_CODONS := ETIQ->PB5_CODONS
		TRB2->PB5_CODETI := ETIQ->PB5_CODETI
		TRB2->PB5_CODPRO := ETIQ->PB5_CODPRO
		TRB2->PB5_SALDO  := If(ETIQ->PB5_STATUS="H",ETIQ->PB5_QTDQRM,ETIQ->PB5_SALDO)
		TRB2->PB5_NFORI  := ETIQ->PB5_NFORI
		TRB2->PB5_SERORI := ETIQ->PB5_SERORI
		TRB2->PB5_STATUS := ETIQ->PB5_STATUS
		TRB2->PB5_TRANSP := ETIQ->PB5_STATUS //If(ETIQ->PB5_STATUS='T',"T", If(ETIQ->PB5_STATUS='H',"E", If(ETIQ->PB5_STATUS='E',"H","E")))
		TRB2->(MsUnLock())
		
	EndIf
	
	ETIQ->(dbSkip())
	
EndDo

 
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando aHeader                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
SX3->(dbSetOrder(1)) // X3_ARQUIVO + X3_ORDEM
SX3->(dbSeek("PB5"))
//                              T                T                    T                    T                   T                   T                T
cCampos:="PB5_CODONS/PB5_CODETI/PB5_CODPRO/PB5_SALDO/PB5_STATUS/PB5_TRANSP/PB5_MOTHS/PB5_NFORI/PB5_SERORI"
While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "PB5")
	IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .and. (alltrim(SX3->X3_CAMPO)$cCampos)
		nUsado++     
		   AADD(aHeader,{ alltrim(SX3->X3_TITULO), SX3->X3_CAMPO, SX3->X3_PICTURE,;
		   SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID,;
  		   SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT} )


		
	Endif
	SX3->(dbSkip())
Enddo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando aCols                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCols:={}
TRB2->(dbGotop())
While TRB2->(!eof())
	AADD(aCols,Array(nUsado+1))
	For _ni:=1 to nUsado
		aCols[Len(aCols),_ni]:=TRB2->(FieldGet(FieldPos(aHeader[_ni,2])))
	Next _ni
	aCols[Len(aCols),nUsado+1] := .T.
	TRB2->(dbSkip())
EndDo


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Tela                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg1 TITLE "Transferencia Estoque - Crown" From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

_oGetDados1 := MSGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4] , iif(VISUAL .or. EXCLUI, 2, 6) , "AllwaysTrue()", "AllwaysTrue()")// VlDlinha, VldTudo
_nOpca1:=0
ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||iif(VldTela2(),(_nOpca1:=1, oDlg1:End()),oDlg1:refresh())},{||(_nOpca1:=0, oDlg1:End())},,_aButton)

If _nOpca1 == 1 // Se confirmado o processamento
	
	_fTransEti()
	
Endif

If SELECT("TRB2")<>0
	TRB2->(dbclosearea())
EndIf
RestArea(_aOldArea)
Return
//*************************************************************************************************************************
Static Function _fCriaTrb
//*************************************************************************************************************************

Local _aCampos:= PB5->(dbStruct())
Local _cChave  := "PB5_CODONS+PB5_CODETI+PB5_CODPRO"

_cArqTrb4  := CriaTrab(NIL,.F.) //"PFIN013"

If SELECT("TRB2") <> 0
	TRB2->(DbCloseArea())
	fErase(_cArqTrb4+OrdbagExt())
EndIf

dbcreate(_cArqTrb4,_acampos)
dbUseArea(.T.,,_cArqTrb4,"TRB2",.F.,.F.)

IndRegua("TRB2",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

Return

User Function f_VldSit()

Local _lRet:=M->PB5_TRANSP

_cTransp:=M->PB5_TRANSP

_cHisSta:=fAchaHis(_cStatus)
_cHisTra:=fAchaHis(_cTransp)

If RTRIM(funname())="ALUFAT17"
	_cStatus  := GdFieldGet("PB5_STATUS",n)
EndIf

If _cTransp $ "EHTWS"
	
	If _cStatus == _cTransp
		
		MsgStop(" Movimento Invแlido!!! Nใo ้ possํvel transferir da Situa็ใo "+_cStatus+"-"+_cHisSta+" para Situa็ใo "+_cTransp+"-"+_cHisTra+"!!!")
		_cTransp := " "
		
	Else
		
		If _cStatus == "T" .And. !(Substr(_cTransp,1,1) $ "EH") //T-TRANSITO SO PARA E-ESTOQUE,H-HFI
			MsgStop(" Movimento Invแlido !!! Nใo ้ possํvel transferir da Situa็ใo "+_cStatus+"-"+_cHisSta+" para Situa็ใo "+_cTransp+"-"+_cHisTra+"!")
			_cTransp := " "
		ElseIf _cStatus == "H" .And. !(Substr(_cTransp,1,1) $ "EST") //H-HFI SO PARA E-ESTOQUE,S-SUCATA E T-TRANSITO
			MsgStop(" Movimento Invแlido !!! Nใo ้ possํvel transferir da Situa็ใo "+_cStatus+"-"+_cHisSta+" para Situa็ใo "+_cTransp+"-"+_cHisTra+"!")
			_cTransp := " "
		ElseIf _cStatus == "E" .And. !(Substr(_cTransp,1,1) $ "HT") //E-ESTOQUE SO PARA H-HFI E T-TRANSITO
			MsgStop(" Movimento Invแlido !!! Nใo ้ possํvel transferir da Situa็ใo "+_cStatus+"-"+_cHisSta+" para Situa็ใo "+_cTransp+"-"+_cHisTra+"!")
			_cTransp := " "
		Endif
		                               	
	EndIf
Else
	MsgStop("Movimento Invแlido!!! Digite um movimento vแlido!!!")
	_cTransp := " "
EndIf

Return(_cTransp)

Static Function fAchaHis(_cStatus)

_cHistorico := " "

If _cStatus == "E"
	_cHistorico := "Estoque"
ElseIf _cStatus == "H"
	_cHistorico := "HFI"
ElseIf _cStatus == "T"
	_cHistorico := "Transito"
ElseIf _cStatus == "W"
	_cHistorico := "WIP"
ElseIf _cStatus == "S"
	_cHistorico := "Sucata"
EndIf

Return(_cHistorico)	

Static Function _fValFil()
               
// Luiz Cesar - 01/12/2009 - mudanca do tratamento do MSAguarde para evitar situacoes de travamentos
MsAguarde({|| U_CrwEFil79()},"Aguarde","Este processamento podera levar alguns minutos...")
	
Return(.T.) 

//***********************************************************************************************************************************************
User Function _fImporta() //CRC010
//***********************************************************************************************************************************************
DbSelectArea("SF2")
//Felipe Geraldo - 31/05/12 Substituicao do SetOrder por OrderNickName
//DbsetOrder(11)
SF2->(dbOrderNickName("SF2DEPF"))
ProcRegua(RecCount())
While DbSeek(xFilial("SF2")+"S")
	//Alex Borges - 15/10/14 - Chamado 307242 - Alterar o campo F2_A_DEPF para que outro usuแrio nao gere registros duplicados
	If Reclock("SF2",.F.)
		SF2->F2_A_DEPF :="X"
		DbUnlock()
	Endif
	
	dbSelectArea("CB0")
	//CB0->(DbSetOrder(10)) //Alex Borges - 23/02/2018 - Chamado 362811
	dbOrderNickName("CB0NFSAI") 
	If CB0->(dbSeek(xFilial("CB0")+SF2->F2_DOC+SF2->F2_SERIE))
		_lTemRet:=.f.
		DbSelectArea("SD2")
		DbsetOrder(3)
		DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
		While !Eof() .and.( xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)=;
			(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
			DbSelectArea("SD1")
			DbSetOrder(4)
			If Dbseek(xFilial("SD1")+SD2->D2_NUMSEQ)
				_lTemRet:=.t. //EXISTE RETORNO ENTAO NAO VAI SER ENVIADO PARA DEP FECHADO
				Exit
			Endif
			DbSelectArea("SD2")
			DbSkip()
		End
		If !_lTemRet
			While !CB0->(Eof()) .And. CB0->(CB0_NFSAI+CB0_SERIES)==SF2->F2_DOC+SF2->F2_SERIE .AND.CB0->(CB0_FILIAL)=xFilial("CB0")
				_cIdentb6:=""
				DbSelectArea("SD2")
				DbsetOrder(3)
				DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
				While !Eof() .and.( xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)=;
					(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
					If SD2->D2_COD=CB0->CB0_CODPRO
						_cIdentb6:=SD2->D2_IDENTB6
						Exit
					Endif
					DbSelectArea("SD2")
					DbSkip()
				End

				//11/07/2011 - Valida se a etiqueta jแ nao existe na PB5 antes de inclui-la
				dbSelectArea("PB5")
				dbSetOrder(1)
				If !dbSeek( xFilial("PB5") + SF2->F2_CLIENTE + SF2->F2_LOJA + CB0->CB0_CODETI )

					//CRIACAO DA ETIQUETA NO DEPOSITO ON SITE
					//PB5->(DbSetOrder(1)) //INDICE 2-PB5_CODONS+PB5_NFORI+PB5_SERORI+PB5_CODETI+PB5_CODPRO
					RecLock("PB5",.T.)
					PB5->PB5_FILIAL  := xFilial("PB5")
					PB5->PB5_CODONS  := SF2->F2_CLIENTE+SF2->F2_LOJA
					PB5->PB5_CODETI  := CB0->CB0_CODETI
					PB5->PB5_CODPRO  := CB0->CB0_CODPRO
					PB5->PB5_HRORI   := SF2->F2_HORA
					PB5->PB5_DTORI	 := SF2->F2_EMISSAO
					PB5->PB5_QTDORI	 := CB0->CB0_QTDE
					PB5->PB5_SALDO	 := CB0->CB0_QTDE
					PB5->PB5_NFORI	    := SF2->F2_DOC
					PB5->PB5_SERORI   := SF2->F2_SERIE
					PB5->PB5_USUARI   := Substr(cUsuario,7,15)
					PB5->PB5_STATUS	 := "T"
					PB5->PB5_IDENTB  :=  _cIdentb6
	                /*------------------------------*
	                *Alberto - 14/10/09                *
	                *Gravar o campo PB5_ORIGEM         *
	                *------------------------------*/
					PB5->PB5_ORIGEM  :=  "I" //I=Deposito interno da Crown  E=Armazem externo
	                //*------------------------------*
					PB5->(MsUnLock())

					//MOVIMENTACAO DA ETIQUETA
					//PB6->(DbSetOrder(2))//INDICE 2-PB6_CODONS+PB6_CODETI+PB6_CODPRO
					//If !(PB6->(DbSeek(xFilial("PB6")+_cNumNf+_cCliRem+_cLjaRem+CB0->CB0_CODETI+_cCodPro)))   //2-PB5_CODONS+PB5_NFORI+PB5_SERORI+PB5_CODETI+PB5_CODPRO
					/*/								nao gravar pb6 para o envio da nota
						RecLock("PB6",.T.)
						PB6->PB6_FILIAL  := xFilial("PB6")
						PB6->PB6_CODONS  := _cCliRem+_cLjaRem
						PB6->PB6_CODETI  := CB0->CB0_CODETI
						PB6->PB6_CODPRO  := _cCodPro
						PB6->PB6_QUANT 	 := CB0->CB0_QTDE
						PB6->PB6_DATA    := dDatabase
						PB6->PB6_HORA    := TIME()
						PB6->PB6_USUARI  := _cUsuar
						PB6->PB6_ORIGEM  := "R"
						PB6->PB6_DESTINO := "T"
						PB6->PB6_DOC  	 := _cNunNf
						PB6->(MsUnLock())
					/*/
					//EndIf
				
				EndIf
				
				CB0->(dbSkip())
				
			EndDo
		Endif
	EndIf
	DbSelectArea("SF2")
	If Reclock("SF2",.F.)
		SF2->F2_A_DEPF :=" "
		DbUnlock()
	Endif
	
	IncProc()
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT17  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Transferencia de Etiqueta	                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function EtiqueR()

Local oDWEtiq,oSBtn1,oSBtn2,oGet3,oSay5
oDWEtiq := MSDIALOG():Create()
oDWEtiq:cName := "oDWEtiq"
oDWEtiq:cCaption := "Etiqueta de Refer๊ncia!"
oDWEtiq:nLeft := 0
oDWEtiq:nTop := 0
oDWEtiq:nWidth := 247
oDWEtiq:nHeight := 231
oDWEtiq:lShowHint := .F.
oDWEtiq:lCentered := .T.

oSay5 := TSAY():Create(oDWEtiq)
oSay5:cName := "oSay5"
oSay5:cCaption := "Digite a etiqueta:"
oSay5:nLeft := 61
oSay5:nTop := 61
oSay5:nWidth := 119
oSay5:nHeight := 17
oSay5:lShowHint := .F.
oSay5:lReadOnly := .F.
oSay5:Align := 0
oSay5:lVisibleControl := .T.
oSay5:lWordWrap := .F.
oSay5:lTransparent := .F.

oGet3 := TGET():Create(oDWEtiq)
oGet3:cName := "oGet3"
oGet3:cCaption := "oGet3"
oGet3:nLeft := 59
oGet3:nTop := 92
oGet3:nWidth := 121
oGet3:nHeight := 21
oGet3:lShowHint := .F.
oGet3:lReadOnly := .F.
oGet3:Align := 0
oGet3:cVariable := "_cEtiquetaR"
oGet3:bSetGet := {|u| If(PCount()>0,_cEtiquetaR:=u,_cEtiquetaR) }
oGet3:lVisibleControl := .T.
oGet3:lPassword := .F.
oGet3:Picture := "@!"
oGet3:lHasButton := .F.
//oGet3:bValid := {||  }


oSBtn1 := SBUTTON():Create(oDWEtiq)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := "OK"
oSBtn1:nLeft := 170
oSBtn1:nTop := 160
oSBtn1:nWidth := 52
oSBtn1:nHeight := 22
oSBtn1:lShowHint := .F.
oSBtn1:lReadOnly := .F.
oSBtn1:Align := 0
oSBtn1:lVisibleControl := .T.
oSBtn1:nType := 1                     
oSBtn1:bAction := {|| oDWEtiq:end()} 

oDWEtiq:Activate()
_lContinua:= !Empty(_cEtiquetaR) 
Return


//******************************************************************************************************************************
User Function _fValid(_nVem)
//******************************************************************************************************************************
_lReturn:=.t.
If Upper(Alltrim(Funname()))='ALUFAT17' .and. _nVem=2
   _cStatus1:=aColS[n,Ascan(aHeader,{|x| Alltrim(x[2])=='PB5_STATUS'})]
   _cStatus2:=M->PB5_TRANSP

   If !(_cStatus1+_cStatus2)$"HE/HS/EH/"
      Alert("Movimenta็ใo invalida!")
      _lReturn:=.f.
   Endif                          
   
   If (_cStatus1+_cStatus2) $ "HE/HS/HT" .and. !Empty(PB5->PB5_NFRETS)
      Alert("HFI ja faturado!")
      _lReturn:=.f.
   Endif                             
   
   If _lReturn
      If _cStatus2="S"
         M_Suc_HFI("Motivos de Sucata","ZD")
      Endif
      If _cStatus2="H"
         M_Suc_HFI("Motivos de HFI","44")
      Endif
      If !_cStatus2$'SH'
        aColS[n,Ascan(aHeader,{|x| Alltrim(x[2])=='PB5_MOTHS'})]:="   "      
      Endif
   Endif
Endif
If Upper(Alltrim(Funname()))='ALUFAT17' .and. _nVem=3

   _cStatus2:=aColS[n,Ascan(aHeader,{|x| Alltrim(x[2])=='PB5_TRANSP'})]
   _cStatus1:=M->PB5_MOTHS

   If !IF(_cStatus2$"HS",!Empty(_cStatus1),.T.)
      Alert("Movimenta็ใo requer um motivo!!")   
      _lReturn:=.f.            
   Endif
Endif                           

If Upper(  Alltrim(  FUNNAME()  )  )=="ALUFAT18" .and. _nVem=4
   DbSelectArea("PBA")
   DbSetOrder(1)
   Private cString := "PB7"
   dbSelectArea(cString)
   dbSetOrder(1)
   IF PB7_FILIAL==xFilial("PB7") .AND. PBA->(DbSeek(xFilial("PBA")+_cCodOns+__cUserID)) .and._cCodOns=PBA->PBA_CODONS
       _lReturn:=.t.
   Endif
Endif    
If Upper(  Alltrim(  FUNNAME()  )  )=="ALUFAT15" .and. _nVem=5
   _lReturn:=.F.
   DbSelectArea("PBA")
   DbSetOrder(1)
   Private cString := "PB4"
   dbSelectArea(cString)
   dbSetOrder(1)
   IF PB4_FILIAL==xFilial("PB4") .AND. PBA->(DbSeek(xFilial("PBA")+M->PB7_CODONS+__cUserID)) .AND.M->PB7_CODONS=PB4->PB4_CODONS

       _lReturn:=.t.
   Endif
Endif   
If  _nVem=6
   _lReturn:=.f.
   DbSelectArea("PBA")
   DbSetOrder(1)          
   DbSelectArea("PB5")
   DbSetOrder(3)
   Private cString := "SB1"
   dbSelectArea(cString)
   dbSetOrder(1)
   IF  PBA->(DbSeek(xFilial("PBA")+M->PB7_CODONS+__cUserID)).and.  PB5->(DbSeek(xFilial("PB5")+M->PB7_CODONS+SB1->B1_COD)) .AND.SB1->B1_COD=PB5->PB5_CODPRO
       _lReturn:=.t.
   Endif
Endif    

Return(_lReturn)   


//******************************************************************************************************************************
Static Function M_Suc_HFI(_cVem1,_cVem2)
//******************************************************************************************************************************
private oRadio1,oSBtn2
Private oDlg, oCombo,_cCombo
oldarea:=GetArea()

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := _cVem1
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 296
oDlg:nHeight := 178
oDlg:lShowHint := .F.
oDlg:lCentered := .t.

aItems := { }
DbSelectArea('SX5')
DbSeek(xFilial('SX5')+_cVem2)
_nQuantos:=1
While !Eof().and.xFilial('SX5')==SX5->X5_FILIAL .AND.SX5->X5_TABELA=_cVem2
  AADD(aItems,ALLTRIM(X5_CHAVE)+' - '+Alltrim(SX5->X5_DESCRI))
  _nQuantos++
  DbSkip()
End  
oDlg:nHeight := 200


@ 030,010 MSCOMBOBOX oCombo VAR _cCombo ITEMS aItems VALID !Empty( _cCombo)  SIZE 130,200 OF oDlg PIXEL
                                                  
oSBtn2 := SBUTTON():Create(oDlg)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "OK"
oSBtn2:nLeft := 5
oSBtn2:nTop := 20
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bLClicked := {|| Close(odlG) }

oDlg:Activate()
aColS[n,Ascan(aHeader,{|x| Alltrim(x[2])=='PB5_MOTHS'})]:=( _cCombo)
RestArea(oldarea)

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
static function VldTela2()
local _lRet := .T.

if empty(_cCodOns)
	Msgstop("Informe o c๓digo On Site.")
	_lRet := .F.
endif

if empty(_cSituaca)
	Msgstop("Informe o Status da Etiqueta.")
	_lRet := .F.
endif

If _lRet
		If MsgYesNo("CONFIRMA ?","AVISO")
		ELSE
        _lRet:=.F.
		ENDIF

Endif

return(_lRet)


//**********************************
Static Function _fEstnf(_cCodOns,_cNota,_cSerie)
//**********************************
Local _cChave3:=xFilial("PB5")+_cCodOns+_cNota+_cSerie

If MsgYesNo("CONFIRMA ESTORNO DA NOTA: " + _cNota + " SERIE: " + _cSerie +  " ?","AVISO")
ELSE
   Return
ENDIF

DbSelectArea("PB5")
DbSetOrder(2)
DbSeek(_cChave3,.T.)
Do While !Eof() .and. PB5->(PB5_FILIAL+PB5_CODONS+PB5_NFORI+PB5_SERORI)=_cChave3
   If PB5->PB5_STATUS<>"E" 
      Alert("Nota com etiqueta ja movimentada. Nao pode ser estornada.")
      Return
   Endif   
   DbSelectArea("PB5")
   DbSkip()
Enddo   

PB5->(DbSetOrder(2)) 
_nContador:=0
If PB5->(DbSeek(_cChave3,.T.))
	While !PB5->(Eof()) .And. PB5->(PB5_FILIAL+PB5_CODONS+PB5_NFORI+PB5_SERORI)=_cChave3
       
       IF PB5->PB5_QTDFAL <> 0 .or. PB5->PB5_QTDAMA <> 0 .or.PB5->PB5_QTDQRM <> 0 
          DbSelectArea("PB6")
          DbSetOrder(1)
          DbSeek(xFilial("PB6") + PB5->PB5_CODONS + PB5->PB5_CODETI)
          Do While !Eof() .and. PB6_FILIAL == XFILIAL("PB6") .AND. PB6->PB6_CODONS == PB5->PB5_CODONS .AND. PB6->PB6_CODETI == PB5->PB5_CODETI 
             If PB6->PB6_TIPOMV == "SUC"
                PB6->(RecLock("PB6",.F.))
                PB6->(DbDelete())
                PB6->(MsUnLock())
             Endif
             DbSelectArea("PB6")
             DbSkip()
          Enddo
       Endif      
       
       RecLock("PB5",.F.)
       PB5->PB5_STATUS := 'T'
       PB5->PB5_QTDFAL := 0  
       PB5->PB5_QTDAMA := 0
       PB5->PB5_QTDQRM := 0
       PB5->PB5_QTDSUC := 0
       PB5->PB5_SALDO  := PB5->PB5_QTDORI
       MsUnlock()

       PB5->(Dbskip())
		
	EndDo

EndIf

Return