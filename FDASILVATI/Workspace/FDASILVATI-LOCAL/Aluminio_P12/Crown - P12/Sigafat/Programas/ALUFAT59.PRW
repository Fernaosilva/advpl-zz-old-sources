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
ฑฑบPrograma  ณALUFAT59  บAutor  ณLuiz Cesar          บ Data ณ  17/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Recebimento de Etiquetas Operador Logistico      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlterado Por ณ Data     | Manutencao Efetuada                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto      ณ08/04/2011| Excluida a opcao "Descarga" e "Estorno Desc" ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto      ณ08/04/2011| Alteracao do status da etiqueta no PIA       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto      ณ30/04/2013| Inclusao dos status de contingencia e        ณฑฑ
ฑฑณ             ณ          | emergencia.chamado 264820                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto      ณ27/05/2013| Chamado 264820-Atualizacao da legenda        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto      ณ27/05/2013| Chamado 264820-Inclusao do campo PAH_A_CONT  ณฑฑ
ฑฑณ             ณ          | no browse.                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ13/03/2014| Chamado 292175-Implementa็ao do Status       ณฑฑ
ฑฑณ             ณ          | DEVOLUCAO.                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ03/07/2017| Chamado: 362811 Ajuste de Layout Protheus 12 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User function ALUFAT59()

Local   _aCpo := {}

Private oDlg,_oFiltro,obrowse,oSituaca
Private _nVez := 0
private _cArqTrb3  := CriaTrab(NIL,.F.) 
private _cArqTrb4
Private _nOpca1	  := 0
Private _ccodoper   := CriaVar("PAH_A_OPER",.F.)
Private _cArm       := CriaVar("PAH_A_ARM",.F.)
Private _cSituaca  := CriaVar("PAH_A_ST",.F.)
Private _cNfOriDe  := CriaVar("PAH_A_NFOR",.F.)
Private _cNfOriAte := CriaVar("PAH_A_NFOR",.F.)
Private _cSerOriDe := CriaVar("PAH_A_SERO",.F.)
Private _cSerOriAte:= CriaVar("PAH_A_SERO",.F.)
Private _cCodProDe := CriaVar("PAH_A_PROD",.F.)
Private _cCodProAte:= CriaVar("PAH_A_PROD",.F.)
Private _cCodEtiDe := CriaVar("PAH_A_ETIQ",.F.)
Private _cCodEtiAte:= CriaVar("PAH_A_ETIQ",.F.)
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
//Alberto - 08/04/11 - Alteracao no status da etiqueta
//Alberto - 30/04/13 - Inclusao status de contingencia e emergencia
Private _aCores := { {'PAH_A_ST = "E"', 'BR_VERDE' },;    //ESTOQUE
                     {'PAH_A_ST = "L"', 'BR_AZUL'},;     // LIBERADA PARA FATURAMENTO
                     {'PAH_A_ST = "M"', 'BR_AMARELO'},;  // Faturada em emergencia
                     {'PAH_A_ST = "C"', 'BR_CINZA'},;    // Contingencia KMC
                     {'PAH_A_ST = "G"', 'BR_LARANJA'},;  // FATURADO EM CONTINGENCIA KMC
                     {'PAH_A_ST = "F"', 'BR_VERMELHO'},;  // FATURADA 
                     {'PAH_A_ST = "D"', 'BR_MARROM'}}  // DEVOLUCAO // Alex Borges Chamado 292175
Private _aCampos  := {} // Campos para montar tabela temporaria
Private _aCampos2 := {} // Campos para formatacao do Browse          

//Alberto - 27/05/13-Inclusao do campo PAH_A_CONT no browse 
_aCpo := {"PAH_FILIAL","PAH_A_ST","PAH_A_OPER","PAH_A_ARM","PAH_A_ETIQ ","PAH_A_PROD" ,"PAH_A_QTD",;
           "PAH_A_NFOR","PAH_A_SERO","PAH_A_NFFT","PAH_A_SERF","PAH_A_NFRT","PAH_A_SRRT","PAH_A_CONT","PAH_A_EDIR","PAH_A_EDIV"}
           
For _ni:=1 to Len(_aCpo)
    SX3->(dbsetorder(2))
    IF SX3->(dbseek(_aCpo[_ni]))       
       aadd(_aCampos ,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL}) // Criacao da Tabela temporaria
       if _aCpo[_ni]<>"PAH_FILIAL" .AND. _aCpo[_ni]<>"PAH_A_ST"
          aadd(_aCampos2,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE,""}) // Formatacao Browse
       endif   
       // Nao faz parte da tabela no SX3 criado na sequencia posterior ao codigo do produto
       if _aCpo[_ni] = "PAH_A_PROD"
          aadd(_aCampos  ,{"PAH_DESCRI"  ,"C",25,0 })
          aadd(_aCampos2 ,{"PAH_DESCRI" ,,"Descri็ใo","@X",""})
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
aAdd(_aSituaca,'E-ESTOQUE EXT')
aAdd(_aSituaca,'L-LIBERADA P/FAT')
aAdd(_aSituaca,'F-FATURADA')
aAdd(_aSituaca,'M-EMERGENCIA')
aAdd(_aSituaca,'C-CONTINGENCIA')
aAdd(_aSituaca,'G-FATURADO CONTINGENCIA')
aAdd(_aSituaca,'D-DEVOLUCAO') // Alex Borges Chamado292175
aAdd(_aSituaca,'O-TODAS')

//Alberto - 08/04/11 - Alteracao no status da etiqueta
_cSituaca:="E-ESTOQUE EXT"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Filtro                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If _nVez < 1
   MsAguarde({|| U_FILPAH()},"Aguarde ","Este processamento podera levar alguns minutos...")
EndIf

While _lRet
	
	define Dialog oDlg title 'Consulta de Cargas' from 000,000 to 680,1024 pixel
// Alex Borges - 03/07/17	
	@ 040,010 say	'Operador:'   	size 060,07 of oDlg pixel
	@ 055,010 say	'Armazem :' 	size 060,07 of oDlg pixel
	@ 070,010 say	'Status  :' 	size 060,07 of oDlg pixel
	@ 040,130 say	'Nota De :' 	size 060,07 of oDlg pixel
	@ 040,250 say	'Nota Ate:' 	size 060,07 of oDlg pixel
	@ 055,130 say	'Serie De :' 	size 060,07 of oDlg pixel
	@ 055,250 say	'Serie Ate:' 	size 060,07 of oDlg pixel
	@ 070,130 say	'Produto De :'	size 060,07 of oDlg pixel
	@ 070,250 say	'Produto Ate:'	size 060,07 of oDlg pixel
	@ 085,130 say	'Etiqueta De :' size 060,07 of oDlg pixel
	@ 085,250 say	'Etiqueta Ate:' size 060,07 of oDlg pixel
	
	@ 040,050 MSGET _ccodoper   Picture '@!' F3 "PAG" VALID U_verOper(_ccodoper).AND._fValFil() SIZE 060,07 PIXEL OF oDlg
    @ 055,050 MSGET _cArm       Picture '@!' VALID _fValFil() SIZE 060,07 PIXEL OF oDlg
    
	@ 070,050 MSCOMBOBOX oSituaca VAR _cSituaca ITEMS _aSituaca VALID VldSitu().AND._fValFil()  SIZE 60,50 OF oDlg PIXEL
	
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
If SELECT("TPAH")<>0
	TPAH->(dbclosearea())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  _fLegEti   บAutor  ณLuiz Cesar          บ Data ณ  17/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legenda                                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fLegEti()

//Alberto - 27/05/13-Atualizacao da legenda
BrwLegenda("Etiqueta","legenda",{{"BR_VERDE","ESTOQUE"},;                   // ESTOQUE
                                 {"BR_AZUL","LIBERADA PARA FATURAMENTO"},;  // LIBERADA PARA FATURAMENTO
                                 {"BR_VERMELHO","FATURADA"},;                // FATURADA
                                 {"BR_AMARELO","EMERGENCIA"},;                // EMERGENCIA
                                 {"BR_CINZA","CONTINGENCIA"},;               // CONTINGENCIA KMC
                                 {"BR_LARANJA","FATURADO CONTINGENCIA"},;    // FATURADO EM CONTINGENCIA
                                 {"BR_MARROM","DEVOLUCAO"}})                 // DEVOLUCAO

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTela   บAutor  ณAntonio Domingos    บ Data ณ  17/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a tela toda na Transferencia de Etiqueta            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function VldTela()
local _lRet := .T.

if empty(_ccodoper)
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
ฑฑบPrograma  ณ FILPAH     บAutor  ณLuiz Cesar          บ Data ณ  17/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Filtro da Msselect da Tela de Recebimento de      บฑฑ
ฑฑบ          ณde Cargas                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FILPAH()

Local _cFilter1
Local _cQuery := " "

dbSelectArea("PAH")

If SELECT("ETIQ") <> 0
	ETIQ->(DbCloseArea())
	Ferase(_cArqTrb3+OrdBagExt())
EndIf

If SELECT("TPAH") <> 0
	TPAH->(DbCloseArea())
EndIf

_cChave  := "PAH_A_OPER+PAH_A_ETIQ+PAH_A_PROD""
dbcreate(_cArqTrb3,_acampos)
dbUseArea(.T.,,_cArqTrb3,"ETIQ",.F.,.F.)

IndRegua("ETIQ",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

If SELECT("TPAH") <> 0
	TPAH->(dbCloseArea())
EndIf

_CQUERY := " SELECT PAH.* FROM "+RETSQLNAME('PAH')+" PAH "
_CQUERY += " WHERE PAH.PAH_FILIAL =  '"+xFilial('PAH')+"' "
_CQUERY += " AND PAH.PAH_A_OPER   =  '"+_ccodoper+"' "
if !empty(Alltrim(_carm))
    _CQUERY += " AND PAH.PAH_A_ARM    =  '"+_carm +"' "
endif   
If !Empty(_cSituaca) .AND. Subs(_cSituaca,1,1) <> "O"
	_CQUERY += " AND PAH.PAH_A_ST   =  '"+Subs(_cSituaca,1,1)+"' "
EndIf
_CQUERY += " AND PAH.PAH_A_NFOR BETWEEN '"+_cNfOriDe+"' AND '"+_cNfOriAte+"' "
_CQUERY += " AND PAH.PAH_A_SERO BETWEEN '"+_cSerOriDe+"' AND '"+_cSerOriAte+"' "
_CQUERY += " AND PAH.PAH_A_ETIQ BETWEEN '"+_cCodEtiDe+"' AND '"+_cCodEtiAte+"' "
_CQUERY += " AND PAH.PAH_A_PROD BETWEEN '"+_cCodProDe+"' AND '"+_cCodProAte+"' "
_CQUERY += " AND PAH.D_E_L_E_T_   <> '*' "
_CQUERY += " ORDER BY PAH.PAH_FILIAL,PAH.PAH_A_OPER,PAH.PAH_A_ETIQ,PAH.PAH_A_PROD "

_cQuery := CHANGEQUERY(_cQuery)

TcQuery _cQuery ALIAS TPAH NEW

TcSetField("TPAH","PAH_A_NFOR" ,"C",09,0)

_nTotalUn:=_nTotalEt:=0
_nEtMarca:=0
_nMarcaUn:=0
_aTotalEti:={}
_aMarcaEti:={}
TPAH->(dbgotop())
while TPAH->(!eof())
	
	_nTotalUn:=TPAH->PAH_A_QTD+_nTotalUn
	
	If Ascan(_aTotalEti,{|x| Upper(x[1]) == TPAH->PAH_A_ETIQ }) = 0
		AADD(_aTotalEti,{TPAH->PAH_A_ETIQ})
		_nTotalEt++
	Endif
	
	ETIQ->(RecLock("ETIQ",.T.))
	ETIQ->PAH_A_OPER 	:= TPAH->PAH_A_OPER
	ETIQ->PAH_A_ARM  	:= TPAH->PAH_A_ARM 
	ETIQ->PAH_A_ETIQ 	:= TPAH->PAH_A_ETIQ
	ETIQ->PAH_A_PROD 	:= TPAH->PAH_A_PROD
	ETIQ->PAH_A_ST      := TPAH->PAH_A_ST
	ETIQ->PAH_DESCRI	:= Substr(POSICIONE("SB1",1,xFilial("SB1")+TPAH->PAH_A_PROD,"B1_DESC"),1,25)
	ETIQ->PAH_A_QTD  	:= TPAH->PAH_A_QTD
	ETIQ->PAH_A_NFOR  	:= TPAH->PAH_A_NFOR
	ETIQ->PAH_A_SERO 	:= TPAH->PAH_A_SERO
	ETIQ->PAH_A_NFFT  	:= TPAH->PAH_A_NFFT
	ETIQ->PAH_A_SERF	:= TPAH->PAH_A_SERF
	ETIQ->PAH_A_NFRT  	:= TPAH->PAH_A_NFRT
	ETIQ->PAH_A_SRRT	:= TPAH->PAH_A_SRRT
	ETIQ->PAH_A_CONT	:= TPAH->PAH_A_CONT //Alberto - 27/05/13-Inclusao do campo PAH_A_CONT no browse
	ETIQ->(MsUnlock())
	
	TPAH->(dbskip())
	
Enddo

TPAH->(dbCloseArea())

ETIQ->(DBGOTOP())

If _nvez>0
	_oMark:obrowse:Refresh(.t.)
	oDlg:Refresh(.t.)
EndIf

_nVez++

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ verOper     บAutor  ณLuiz Cesar         บ Data ณ  17/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Valida Operador Logistico                                   บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function verOper(_ccodoper)
Local _lRet:=.F.

PAG->(dbSetOrder(1))
If !PAG->(dbSeek(xFilial("PAG")+_ccodoper))
	MsgStop("Codigo Armazem "+_ccodoper+" inexistente!!!")
	_lRet:=.F.
Else
	_lRet:=.T.
EndIf

Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTRAN   บAutor  ณAntonio Domingos    บ Data ณ  17/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a Transferencia                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function VldSitu()
local _lRet := .T.

//Alberto-30/04/13-Inclusao do status de contingencia e emergencia
//If !(Subs(_cSituaca,1,1) $ "ELFOMCG") //Alberto - 08/04/11 - Alteracao nas opcoes de status
If !(Subs(_cSituaca,1,1) $ "ELFOMCGD") //Alex Borges Chamado 292175 - 26/02/14 - Alteracao nas opcoes de status
	Msgstop("Situa็ใo invแlida, Digite uma vแlida")
	_lRet := .F.
EndIf

Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fValFil  บAutor  ณLuiz Cesar          บ Data ณ  17/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao para chamar filtro de Arquivos                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fValFil()
   MsAguarde({|| U_FILPAH()},"Aguarde ","Este processamento podera levar alguns minutos...")
Return(.T.) 


