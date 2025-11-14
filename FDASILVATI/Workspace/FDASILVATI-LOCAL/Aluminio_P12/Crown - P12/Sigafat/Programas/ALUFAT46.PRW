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
ฑฑบPrograma  ณALUFAT46  บAutor  ณLuiz Cesar          บ Data ณ  17/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Recebimento de Etiquetas em Armazem Externo      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLuiz Cesarณ10102008ณCriacao de funcoes para descarga no Armazem        บฑฑ
ฑฑบLuiz Cesarณ23092009ณCompatibilizacao campos n.fiscal 9 digitos         บฑฑ
ฑฑบLuiz Cesarณ02032010ณChamada da funcao filpab pelo msaguarde            บฑฑ
ฑฑบ          ณ        ณProblema com travamento.                           บฑฑ
ฑฑฬออออออออออุออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlexBorgesณ03/07/17ณChamado 362811. Ajuste de Layout Protheus 12       บฑฑ
ฑฑศออออออออออฯออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User function ALUFAT46()

Local   _aCpo := {}

Private oDlg,_oFiltro,obrowse,oSituaca
Private _nVez := 0
private _cArqTrb3  := CriaTrab(NIL,.F.) 
private _cArqTrb4
Private _nOpca1	  := 0
Private _cCodArm   := CriaVar("PAB_A_ARM",.F.)
Private _cSituaca  := CriaVar("PAB_A_ST",.F.)
Private _cNfOriDe  := CriaVar("PAB_A_NFOR",.F.)
Private _cNfOriAte := CriaVar("PAB_A_NFOR",.F.)
Private _cSerOriDe := CriaVar("PAB_A_SERO",.F.)
Private _cSerOriAte:= CriaVar("PAB_A_SERO",.F.)
Private _cCodProDe := CriaVar("PAB_A_PROD",.F.)
Private _cCodProAte:= CriaVar("PAB_A_PROD",.F.)
Private _cCodEtiDe := CriaVar("PAB_A_ETIQ",.F.)
Private _cCodEtiAte:= CriaVar("PAB_A_ETIQ",.F.)
Private _nQtdOri,_cStatus
Private _aStatus := {}
Private _aSituaca := {}
Private _nRecProd	:= 0
Private _aButton   := {}
aadd(_aButton , {"BAR", { || _fLegEti()}, "Legenda", "Legenda" } )
Private nUsado	  := 0
Private _nTotalUn := _nTotalEt := _nMarcaUn := _nEtMarca := 0
Private _aTotalEti := {}
Private _aMarcaEti := {}
Private _cAlias:="ETIQ"
Private _cEtiquetaR:="       "
Private _aCores := { {'PAB_A_ST = "T"', 'BR_VERDE' },;    //TRANSITO
{'PAB_A_ST = "E"', 'BR_AZUL'},;      // ESTOQUE
{'PAB_A_ST = "L"', 'BR_CINZA'},;     // LIBERADA PARA FATURAMENTO
{'PAB_A_ST = "F"', 'BR_VERMELHO'},;  // FATURADA
{'PAB_A_ST = "D"', 'BR_AMARELO'},;   // DEVOLUCAO AO ENTREPOSTO
{'PAB_A_ST = "C"', 'BR_LARANJA'}}   // DEVOLUCAO A CROWN
Private _aCampos  := {} // Campos para montar tabela temporaria
Private _aCampos2 := {} // Campos para formatacao do Browse          


// Luiz Cesar - 23/09/2009 - Otimizacao para buscar configuracao no dicionario de dados                                                         
_aCpo := {"PAB_FILIAL","PAB_A_ST","PAB_A_ARM","PAB_A_ETIQ ","PAB_A_PROD" ,"PAB_A_QTD",;
           "PAB_A_NFOR","PAB_A_SERO","PAB_A_NFFT","PAB_A_SERF","PAB_A_NFRT","PAB_A_SRRT","PAB_A_EDIR","PAB_A_EDIV"}
           
For _ni:=1 to Len(_aCpo)
    SX3->(dbsetorder(2))
    IF SX3->(dbseek(_aCpo[_ni]))       
       aadd(_aCampos ,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL}) // Criacao da Tabela temporaria
       if _aCpo[_ni]<>"PAB_FILIAL" .AND. _aCpo[_ni]<>"PAB_A_ST"
          aadd(_aCampos2,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE,""}) // Formatacao Browse
       endif   
       // Nao faz parte da tabela no SX3 criado na sequencia posterior ao codigo do produto
       if _aCpo[_ni] = "PAB_A_PROD"
          aadd(_aCampos  ,{"PAB_DESCRI"  ,"C",25,0 })
          aadd(_aCampos2 ,{"PAB_DESCRI" ,,"Descri็ใo","@X",""})
       endif   
    endif
next             

Private _lRet      := .T.
_cNfOriAte := "ZZZZZZZZZ"
_cSerOriAte:= "ZZZ"
_cCodProAte:= "ZZZZZZZZZZZZZZZ"
_cCodEtiAte:= "ZZZZZZZZZZ"
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Tela                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_lInverte :=.F.
aAdd(_aSituaca,'T-TRANSITO')
aAdd(_aSituaca,'E-ESTOQUE')
aAdd(_aSituaca,'F-FATURADA')
aAdd(_aSituaca,'D-DEV.AO ARMAZEM')
aAdd(_aSituaca,'C-DEV. A CROWN')
aAdd(_aSituaca,'O-TODAS')

_cSituaca:="T-TRANSITO"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Filtro                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If _nVez < 1
   // Luiz Cesar - 02/03/2010 - Chamada de funcao pelo msAguarde para evitar travamento
   MsAguarde({|| U_FILPAB()},"Aguarde ","Este processamento podera levar alguns minutos...")
EndIf

While _lRet
	
	define Dialog oDlg title 'Consulta de Cargas' from 000,000 to 680,1024 pixel
	
	@ 040,010 say	'Armazem:'   	size 060,07 of oDlg pixel
	@ 055,010 say	'Status  :' 	size 060,07 of oDlg pixel
	@ 040,130 say	'Nota De :' 	size 060,07 of oDlg pixel
	@ 040,250 say	'Nota Ate:' 	size 060,07 of oDlg pixel
	@ 055,130 say	'Serie De :' 	size 060,07 of oDlg pixel
	@ 055,250 say	'Serie Ate:' 	size 060,07 of oDlg pixel
	@ 070,130 say	'Produto De :'	size 060,07 of oDlg pixel
	@ 070,250 say	'Produto Ate:'	size 060,07 of oDlg pixel
	@ 085,130 say	'Etiqueta De :' size 060,07 of oDlg pixel
	@ 085,250 say	'Etiqueta Ate:' size 060,07 of oDlg pixel
	
	@ 040,050 MSGET _cCodArm  F3 "PAA" VALID U_fExistPAA(_cCodArm).AND._fValFil() Picture '@!' SIZE 060,07 PIXEL OF oDlg
	@ 055,050 MSCOMBOBOX oSituaca VAR _cSituaca ITEMS _aSituaca VALID VldSitu().AND._fValFil()  SIZE 60,50 OF oDlg PIXEL
	@ 040,160 MSGET _cNfOriDe   Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 040,290 MSGET _cNfOriAte  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 055,160 MSGET _cSerOriDe  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 055,290 MSGET _cSerOriAte Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 070,160 MSGET _cCodProDe  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 070,290 MSGET _cCodProAte Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 085,160 MSGET _cCodEtiDe  Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	@ 085,290 MSGET _cCodEtiAte Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
	
	@225,011 TO 255,400 LABEL '' OF oDlg  PIXEL
	
	@ 235,040 say 'Total Unidades:'  size 060,07 of oDlg pixel
	@ 235,090 Say _nTotalUn Picture '@E 999,999,999,999.999' SIZE 060,07 PIXEL OF oDlg
	@ 235,200 say 'Total Etiquetas:' size 060,07 of oDlg pixel
	@ 235,240 Say  _nTotalEt Picture '@E 999,999,999,999' SIZE 060,07 PIXEL OF oDlg	

// Luiz Cesar - 10/10/2008 - Habilita funcao de Descarga de Etiquetas	   
	@ 230,405 BUTTON _oRecebe  PROMPT "Descarga  "   SIZE 040,12 ACTION fDescarga("DESCARGA") OF oDlg PIXEL
    @ 230,450 BUTTON _oEstNf   PROMPT "Estorna Desc"   SIZE 040,12 ACTION fDescarga("ESTORNA") OF oDlg PIXEL
	
	altera:=.T.
	
	_oMark:=MsSelect():New(_calias,,,_acampos2,.f.,'X',{100, 005, 200, 498},,,,,_aCores)

	_nOpca1    := 0
	_nRecProd := 0
	_nReg     := (Alias())->(Recno())
	
	ACTIVATE DIALOG oDlg ON INIT EnchoiceBar(oDlg,{||iif(VldTela(),(_nOpca1:=1,oDlg:End()),oDlg:refresh())},{||(_nOpca1:=2, oDlg:End())},,_aButton)
	
		
	If _nOpca1 == 2 //Se abandonado o processamento
		
		_lRet:=.F.
		
	Else
		
		Exit
		
	Endif
	
EndDo

If SELECT("ETIQ")<>0
	ETIQ->(dbclosearea())
EndIf
If SELECT("TPAB")<>0
	TPAB->(dbclosearea())
EndIf

Return

************************************************************************************************************
Static Function _fLegEti()
************************************************************************************************************

BrwLegenda("Etiqueta","legenda",{{"BR_VERDE","TRANSITO"},;  // TRANSITO
{"BR_AZUL","ESTOQUE"},;              // ESTOQUE
{"BR_CINZA","LIBERADA PARA FATURAMENTO"},;         // LIBERADA PARA FATURAMENTO
{"BR_VERMELHO","FATURADA"},;         // FATURADA
{"BR_AMARELO","DEVOLVIDA AO ARMAZEM"},;               // DEVOLVIDA AO ARMAZEM
{'BR_LARANJA',"DEVOLVIDA A CROWN"}}) // DEVOLVIDA A CROWN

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

if empty(_cCodArm)
	Msgstop("Informe o c๓digo do Armazem.")
	_lRet := .F.
endif

if empty(_cSituaca)
	Msgstop("Informe o Status da Etiqueta.")
	_lRet := .F.
endif

return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FILPAB     บAutor  ณLuiz Cesar          บ Data ณ  17/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Filtro da Msselect da Tela de Recebimento de      บฑฑ
ฑฑบ          ณde Cargas                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FILPAB()

Local _cFilter1
Local _cQuery := " "

dbSelectArea("PAB")

If SELECT("ETIQ") <> 0
	ETIQ->(DbCloseArea())
	Ferase(_cArqTrb3+OrdBagExt())
EndIf

If SELECT("TPAB") <> 0
	TPAB->(DbCloseArea())
EndIf

_cChave  := "PAB_A_ARM+PAB_A_ETIQ+PAB_A_PROD""
dbcreate(_cArqTrb3,_acampos)
dbUseArea(.T.,,_cArqTrb3,"ETIQ",.F.,.F.)

IndRegua("ETIQ",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

If SELECT("TPAB") <> 0
	TPAB->(dbCloseArea())
EndIf

_CQUERY := " SELECT PAB.* FROM "+RETSQLNAME('PAB')+" PAB "
_CQUERY += " WHERE PAB.PAB_FILIAL =  '"+xFilial('PAB')+"' "
_CQUERY += " AND PAB.PAB_A_ARM   =  '"+_cCodArm+"' "
If !Empty(_cSituaca) .AND. Subs(_cSituaca,1,1) <> "O"
	_CQUERY += " AND PAB.PAB_A_ST   =  '"+Subs(_cSituaca,1,1)+"' "
EndIf
_CQUERY += " AND PAB.PAB_A_NFOR BETWEEN '"+_cNfOriDe+"' AND '"+_cNfOriAte+"' "
_CQUERY += " AND PAB.PAB_A_SERO BETWEEN '"+_cSerOriDe+"' AND '"+_cSerOriAte+"' "
_CQUERY += " AND PAB.PAB_A_ETIQ BETWEEN '"+_cCodEtiDe+"' AND '"+_cCodEtiAte+"' "
_CQUERY += " AND PAB.PAB_A_PROD BETWEEN '"+_cCodProDe+"' AND '"+_cCodProAte+"' "
_CQUERY += " AND PAB.D_E_L_E_T_   <> '*' "
_CQUERY += " ORDER BY PAB.PAB_FILIAL,PAB.PAB_A_ARM,PAB.PAB_A_ETIQ,PAB.PAB_A_PROD "

_cQuery := CHANGEQUERY(_cQuery)

TcQuery _cQuery ALIAS TPAB NEW

// Luiz Cesar - 10/10/2008 - Correcao de Query
TcSetField("TPAB","PAB_A_NFOR" ,"C",09,0)

_nTotalUn:=_nTotalEt:=0
_nEtMarca:=0
_nMarcaUn:=0
_aTotalEti:={}
_aMarcaEti:={}
TPAB->(dbgotop())
while TPAB->(!eof())
	
	_nTotalUn:=TPAB->PAB_A_QTD+_nTotalUn
	
	If Ascan(_aTotalEti,{|x| Upper(x[1]) == TPAB->PAB_A_ETIQ }) = 0
		AADD(_aTotalEti,{TPAB->PAB_A_ETIQ})
		_nTotalEt++
	Endif
	
	ETIQ->(RecLock("ETIQ",.T.))
	ETIQ->PAB_A_ARM 	:= TPAB->PAB_A_ARM
	ETIQ->PAB_A_ETIQ 	:= TPAB->PAB_A_ETIQ
	ETIQ->PAB_A_PROD 	:= TPAB->PAB_A_PROD
	ETIQ->PAB_A_ST      := TPAB->PAB_A_ST
	ETIQ->PAB_DESCRI	:= Substr(POSICIONE("SB1",1,xFilial("SB1")+TPAB->PAB_A_PROD,"B1_DESC"),1,25)
	ETIQ->PAB_A_QTD  	:= TPAB->PAB_A_QTD
	ETIQ->PAB_A_NFOR  	:= TPAB->PAB_A_NFOR
	ETIQ->PAB_A_SERO 	:= TPAB->PAB_A_SERO
	ETIQ->PAB_A_NFFT  	:= TPAB->PAB_A_NFFT
	ETIQ->PAB_A_SERF	:= TPAB->PAB_A_SERF
	ETIQ->PAB_A_NFRT  	:= TPAB->PAB_A_NFRT
	ETIQ->PAB_A_SRRT	:= TPAB->PAB_A_SRRT
	ETIQ->PAB_A_EDIR  	:= TPAB->PAB_A_EDIR
	ETIQ->PAB_A_EDIV	:= TPAB->PAB_A_EDIV
	ETIQ->(MsUnlock())
	
	TPAB->(dbskip())
	
Enddo

TPAB->(dbCloseArea())

ETIQ->(DBGOTOP())

If _nvez>0
	_oMark:obrowse:Refresh(.t.)
	oDlg:Refresh(.t.)
EndIf

_nVez++

Return


User Function fExistPAA(_cCodArm)
Local _lRet:=.F.

PAA->(dbSetOrder(1))
If !PAA->(dbSeek(xFilial("PAA")+_cCodArm))
	MsgStop("Codigo Armazem "+_cCodArm+" inexistente!!!")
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

If !(Subs(_cSituaca,1,1) $ "TEFDCO")
	Msgstop("Situa็ใo invแlida, Digite uma vแlida")
	_lRet := .F.
EndIf

Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fValFil  บAutor  ณLuiz Cesar          บ Data ณ  09/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao para chamar filtro de Arquivos                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fValFil()
   // Luiz Cesar - 02/03/2010 - Chamada de funcao pelo msAguarde para evitar travamento
   MsAguarde({|| U_FILPAB()},"Aguarde ","Este processamento podera levar alguns minutos...")
Return(.T.) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFDescarga บAutor  ณLuiz Cesar          บ Data ณ  09/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua descarga de etiquetas em transito                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FDESCARGA(_cRotina)
                                                                            
Local _oDLGArm
Local _oArm        
Local _oBotaoOK
Local _oBotaoSair
Local _lok := .f.      
Local _bOK := {|| _lok:= .t. , Close(_oDLGARM) ,.t.}
Local _bNOK := {|| _lok:= .f.,Alert("Preencher Dados") , .f.}

Local _bValid := {|| Transf_Estoque(_cNF1,_cRotina),Close(_oDlgARM)}
Local _bVldNF := {|| IF(!VerifSF2(_cNF1,_cRotina),Close(_oDlgARM),.T.)}

// LUIZ CESAR - 23/09/2009 - Compatibilizar tamanho do campo
Private _cNf1 := CriaVar("PAB_A_NFOR")

DEFINE MSDIALOG _oDLGARM FROM 50, 10 TO 63, 57 TITLE OemToAnsi("INFORME NUMERO DA NOTA FISCAL EM TRANSITO")
@ 012,010 SAY    'NOTA FISCAL NR. ' OF _oDlgARM PIXEL SIZE 120 ,9

@ 012,130 MSGET _cNF1 VALID Eval(_bVldNF) Picture "@!" F3 "SF2" PIXEL SIZE 40,9 OF _oDlgARM 

@ 077,080 BUTTON _oBotaoOk   prompt "Ok"      size 40,11 font _oDlgARM:oFont ACTION Eval(_bValid)   of _oDlgARM PIXEL
@ 077,128 BUTTON _oBotaoSair prompt "Cancela" size 40,11 font _oDlgARM:oFont ACTION Close(_oDlgARM) of _oDlgARM PIXEL

ACTIVATE MSDIALOG _oDLGARM Centered ON INIT {||_oDLGARM:End()}  

return (_lOk)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerifSF2  บAutor  ณLuiz Cesar          บ Data ณ  09/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se etiquetas estao em transito/estoque            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VerifSF2(_cNF,_cRotina)

local _lRet := .f.
local _cSerie := alltrim(GETMV("CE_SERARM"))+"  " 

Local _cCliArm := _cCodArm
      
// CESAR
_cNF := ALLTRIM(_cNF)

SF2->(dbsetorder(1))
if SF2->( dbseek(xFilial("SF2")+_cNF+_cSerie+_cCLIARM) )
   PAB->(dbsetorder(3))
   if !PAB->(dbseek(xfilial("PAB")+_cCLIARM+_cSerie+_cNF)) .and. _cRotina="ESTORNA"
       // GERA PAB
      U_ALUFAT43(SF2->F2_DOC,SF2->F2_SERIE)
      _lRet := .T.
   elseif !PAB->PAB_A_ST $"TE"
      Alert("NOTA FISCAL DEVE ESTAR TOTALMENTE EM TRANSITO OU ESTOQUE!!!")
      _lRet := .F. 
   else
      _lRet := .T.   
   endif

else
    alert("Nota Fiscal Invalida !!!!!")   
endif

Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTransf_EstoqueบAutor  ณLuiz Cesar          บ Data ณ  09/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se etiquetas estao em transito/estoque                บฑฑ
ฑฑบ          ณ                                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Transf_Estoque(_cNF,_cRotina)

local _cSerie := alltrim(GETMV("CE_SERARM"))+"  " 
Local _cCliArm := _cCodArm

_cNF := ALLTRIM(_cNF) + "   "

// VERIFICA SE EXISTE ETIQUETA JA UTILIZADA
If SELECT("TRBDF")<>0
   TRBDF->(dbclosearea())
EndIf

_cQuery := "SELECT * FROM "+RetSqlName("PAB")+" "
_cQuery += "WHERE PAB_FILIAL = '"+xFilial("PAB") + "' "
_cQuery += "   AND PAB_A_NFOR='"+_cNF+"'"
_cQuery += "   AND PAB_A_SERO='"+_cSerie+"'"
_cQuery += "   AND PAB_A_ST NOT IN('E','T')"
_cQuery += "   AND D_E_L_E_T_<>'*'"

_cQuery := ChangeQuery(_cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), 'TRBDF', .F., .T.)

TRBDF->(Dbgotop())            

if !TRBDF->(eof())
   Alert("ESTA NOTA POSSUI ETIQUETAS UTILIZADAS!!!")
   Return(.t.)
endif

PAB->(dbsetorder(3))
if PAB->(dbseek(xfilial("PAB")+_cCLIARM+_cSerie+_cNF))

   While !PAB->(eof()) .AND. _cCliARM = PAB->PAB_A_ARM ;
                     .AND. _cSerie  = PAB->PAB_A_SERO ;
                     .AND. _cNF     = PAB->PAB_A_NFOR

      if PAB->(Reclock("PAB",.F.))                           
         if _cRotina="DESCARGA" .and. PAB->PAB_A_ST="T"
            PAB->PAB_A_ST := "E"
            PAB->(Msunlock())
         Elseif _cRotina="ESTORNA" .and. PAB->PAB_A_ST="E"
            PAB->PAB_A_ST := "T"
            PAB->(Msunlock())
         endif  
      endif
      PAB->(dbskip())
   end
else
   Alert("NAO FOI POSSIVEL EFETUAR A DESCARGA !!!")
endif

   // Luiz Cesar - 02/03/2010 - Chamada de funcao pelo msAguarde para evitar travamento
MsAguarde({|| U_FILPAB()},"Aguarde ","Este processamento podera levar alguns minutos...")

Return(.t.)