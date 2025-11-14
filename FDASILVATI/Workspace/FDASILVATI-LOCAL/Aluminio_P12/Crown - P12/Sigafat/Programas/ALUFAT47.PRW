#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "topconn.CH"
#include 'Ap5Mail.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณALUFAT47  ณ Autor ณ Luiz Cesar                ณ Data ณ 04/06/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de Geracao de Notas Fiscais                           ณฑฑ
ฑฑณ          ณ                                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ALUFAT47()                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Crown                                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar  ณ24/09/2008ณAjuste Envio EDI, acrescimo de parametros          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar  ณ24/12/2008ณCorrecao envio arquivo                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar  ณ13/01/2009ณCorrecao anexo                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar  ณ13/05/2009ณRevisao NFE                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar  ณ02/06/2009ณGravar volume do faturamento                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ|Ricardo Limaณ29/11/2010ณAdaptacao para o novo layout Chamado: 209249       |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe (MRC)ณ20/09/2011ณ Atualiza a variavel ddatabase com a funcao        ณฑฑ
ฑฑณ			   ณ		  ณ date() para evitar o faturamento com data         ณฑฑ
ฑฑณ			   ณ		  ณ errada se o usuario estiver conectado desde       ณฑฑ
ฑฑณ			   ณ		  ณ o dia anterior								      ณฑฑ   
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCristiane   ณ05/02/2013ณColoquei validacao de mes no pedido(260170)        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe MRC  ณ09/04/2013ณAjuste para envio de e-mails com autenticacao con- ณฑฑ
ฑฑณ            ณ          ณforme chamado 266412 							  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ|Ricardo Limaณ08/05/2015ณ controle de LOG DE ROTINA      Chamado: 321275    |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ|Luiz Cesar  ณ25/07/2016ณ Ajuste Lay out nota venda      Chamado: 346537    |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ|Luiz Cesar  ณ12/08/2016ณ Revisใo envio de email         Chamado: 346537    |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ| William Rodณ11/01/2018ณ Declarado variavel _nHrTabPrc  Chamado: #371491   |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ|Alex Borges ณ05/03/2018ณ Protheus 12.                   Chamado: 362811    |ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ALUFAT47()

Conout( "inicio alufat47" )  // RICARDO LIMA - 08/05/15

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
//Private _nOpca1:=0

Private _cCodArm := space(8)

// Cria Arquivo de Trabalho
_cxCodArm := " "

_cPedido := space(6)
_cTransp := space(6)
_cPlaca  := space(8)

While .t.

   if !DigArmazem()
      Return
   endif    

  If MsgYesNo("Confirma Dados para Faturamento?","AVISO")
     Exit
  endif

end

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando aHeader                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//              X3Titulo            ,X3_CAMPO   , PICTURE	            		,TAMANHO	, DECIMAL	,VALID	,USADO	,TIPO	,X3_F3	,X3_CONTEXT	,X3_CBOX	,X3_RELACAO	,X3_WHEN	,X3_VISUAL	, X3_VLDUSER	 ,X3_PICTVAR 			,X3_OBRIGAT})
Aadd(aHeader, {'Produto'       		,'PAB_A_PROD', '@!'   					, 15    	    , 0      	, '.F.'	, ''   	, 'C'   , ''    , 'V'		,			,""   		,'.F.'      , 'V'       ,                ,          			, })
Aadd(aHeader, {'Quant. Liberada'	,'QTDLIB'	 , "9999"	                , 15		    , 8			, '.T.'	, ''	, 'N'	, ''	, 'V'		,			,""   		,'.T.'      ,           ,                ,                 	    , })
Aadd(aHeader, {'Quant. Estoque'		,'PAB_A_QTD' , "@ 9999"	                , 15		    , 8			, '.F.'	, ''	, 'N'	, ''	, 'V'		,			,""   		,'.F.'      , 'V'       ,                ,                 	    , })
Aadd(aHeader, {'Descr.Produto'      ,'B1_DESC'   , '@!'   					, 40    	    , 0      	, '.F.'	, ''   	, 'C'   , ''    , 'V'		,			,""   		,'.F.'      , 'V'       ,                ,          			, })

aCols := {}

CriaPAB()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Tela                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg1 TITLE "Faturamento Armazem Externo - Crown" From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

@ 015,010 say	"Armazem:"   	size 060,07 of oDlg1 pixel
@ 015,130 say	'Pedido :'  	size 060,07 of oDlg1 pixel
@ 030,130 say	'Transp.:'  	size 060,07 of oDlg1 pixel

//@ 015,050 MSGET _cCodArm  F3 "PAA" VALID U_fExistPAA(_cCodArm) .and. CriaPAB() .and. RefrObj() Picture '@!' SIZE 060,07 PIXEL OF oDlg1 W
@ 015,050 MSGET _cCodArm      Picture '@!' SIZE 060,07 PIXEL OF oDlg1 When .f.
@ 015,160 MSGET _cPedido      Picture '@!' SIZE 060,07 PIXEL OF oDlg1 When .f.
@ 030,160 MSGET _cTransp      Picture '@!' SIZE 060,07 PIXEL OF oDlg1 When .f.

_oGetDados1 := MSGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4] ,  6 , "AllwaysTrue()", "AllwaysTrue()")// VlDlinha, VldTudo
_nOpca1:=0
//ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||iif(VldTela2(),(_nOpca1:=1, oDlg1:End()),oDlg1:refresh())},{||(_nOpca1:=0, oDlg1:End())},,_aButton)
ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{|| _nOpca1:=1, oDlg1:End() }, {||_nOpca1:=0, oDlg1:End()},,_aButton)

If _nOpca1 == 1 // Se confirmado o processamento
   Processa({|| ProcPAB()},"Aguarde, Gerando dados!.")
Endif

If SELECT("TRBX")<>0
	TRBX->(dbclosearea())
EndIf
RestArea(_aOldArea)

Conout( "FIM alufat47" )  // RICARDO LIMA - 08/05/15
Return


Static Function DigArmazem()
            
            
                                                                            
Local _oDLGArm
Local _oArm        
Local _oBotaoOK
Local _oBotaoSair
Local _lok := .f.
Local _bOK := {|| _lok:= .t. , Close(_oDLGARM) ,.t.}
Local _bNOK := {|| _lok:= .f.,Alert("Preencher Dados") , .f.}

Local _bValid := {|| if (VldPed(_cPedido) .and. VldTransp(_cTransp) .and. !Empty(_cPlaca),Eval(_bOk),Eval(_bNOk)) }

Conout( "inicio DIGARMAZEM" )  // RICARDO LIMA - 08/05/15

DEFINE MSDIALOG _oDLGARM FROM 50, 10 TO 63, 57 TITLE OemToAnsi("INFORME DADOS PARA FATURAMENTO")
@ 012,010 SAY    'ARMAZEM EXTERNO ' OF _oDlgARM PIXEL SIZE 120 ,9
@ 027,010 SAY    'PEDIDO DE VENDA ' OF _oDlgARM PIXEL SIZE 120 ,9
@ 042,010 SAY    'TRANSPORTADORA  ' OF _oDlgARM PIXEL SIZE 120 ,9
@ 057,010 SAY    'PLACA'            OF _oDlgARM PIXEL SIZE 120 ,9

@ 012,130 MSGET _cCodArm VALID U_fExistPAA(_cCodArm) Picture "@!" F3 "PAA" PIXEL SIZE 40,9 OF _oDlgARM 
@ 027,130 MSGET _cPedido  Valid VldPed(_cPedido)     Picture '@!' F3 "P03" SIZE 040,09 PIXEL OF _oDlgARM 
@ 042,130 MSGET _cTransp  Valid VldTransp(_cTransp)  Picture '@!' F3 "SA4" SIZE 040,09 PIXEL OF _oDlgARM 
@ 057,130 MSGET _cPlaca Valid Eval({|| _cPlaca:=upper(_cPlaca),.t.}) Picture "@N NNN-NNNN" SIZE 040,09 PIXEL OF _oDlgARM  

@ 077,080 BUTTON _oBotaoOk   prompt "Ok"      size 40,11 font _oDlgARM:oFont ACTION Eval(_bValid)   of _oDlgARM PIXEL
@ 077,128 BUTTON _oBotaoSair prompt "Cancela" size 40,11 font _oDlgARM:oFont ACTION Close(_oDlgARM) of _oDlgARM PIXEL

ACTIVATE MSDIALOG _oDLGARM Centered ON INIT {||_oDLGARM:End()}  


Conout( "FIM DIGARMAZEM" )  // RICARDO LIMA - 08/05/15
return (_lOk)


Static Function VldPed(_cPed)

Conout( "inicio VLDPED" )  // RICARDO LIMA - 08/05/15    

If Empty(_cPed)
		Alert("Informar Pedido")
		return .f.
EndIf
SC5->(dbSetOrder(1))
If ! sc5->(DbSeek(xFilial()+_cPed))
	Alert("Pedido nao existe.")
	Return .F.
EndIf
If !(Empty(SC5->C5_LIBEROK).And. Empty(SC5->C5_NOTA))
	Alert("Pedido encerrado")
	Return .F.
EndIf
//----------------------------------------
// Alterado por Cristiane  - 05/02/13
//----------------------------------------

If ( str(MONTH(SC5->C5_EMISSAO)) < str(MONTH(dDatabase)) )
    MsgInfo("Pedido gerado em meses anteriores do mes corrente, solicitar outro pedido para comercial.", "Informacao")
    Return .F.
Endif

//----------------------------------------

Conout( "FIM VLDPED" )  // RICARDO LIMA - 08/05/15
Return .t.


Static Function VldTransp(_cTrp)

Conout( "inicio VLDTRANSP" )  // RICARDO LIMA - 08/05/15

If Empty(_cTrp)
	Alert("Informar Transportadora")
	Return .F.
EndIf
SA4->(dbsetOrder(1))
If !SA4->(DbSeek(xFilial()+_cTrp))	
	Alert("Transportadora nao cadastrada")
	Return .F.
EndIf

Conout( "FIM VLDTRANSP" )  // RICARDO LIMA - 08/05/15

Return .t.




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaPAB   บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta arquivo de trabalho e efetua faturamento             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaPab()

Conout( "inicio CRIAPAB" )  // RICARDO LIMA - 08/05/15

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Arquivo de Trabalho                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//IF _cCodArm<>_cxCodarm


   _cQuery := " SELECT  PAB_A_PROD,SUBSTR(B1_DESC,1,40) B1_DESC,Count(*) PAB_A_QTD,0 QTDLIB  "
   _cQuery += " FROM "+RETSQLNAME('PAB')+" PAB, " + RETSQLNAME('SB1')+" B1 , " + RETSQLNAME('SC6')+" C6 "
   _cQuery += "  WHERE  PAB_FILIAL='"+xFilial("PAB")+"' "
   _cQuery += "    AND  PAB.PAB_A_ARM   =  '"+_cCodArm+"' "
   _cQuery += "    AND  PAB_A_ST='E' "
   _cQuery += "    AND  PAB.D_E_L_E_T_<>'*' "
   _cQuery += "    AND  PAB_FILIAL=B1_FILIAL " 
   _cQuery += "    AND  B1_COD=PAB_A_PROD "
   _cQuery += "    AND  B1.D_E_L_E_T_<>'*' "                                                           
   _cQuery += "    AND  C6.C6_FILIAL='"+xFilial("SC6")+ "' "  
   _cQuery += "    AND  C6.C6_PRODUTO=PAB.PAB_A_PROD"
   _cQuery += "    AND  C6.C6_NUM   =  '"+_cPedido+"' "
   _cQuery += " GROUP BY PAB_A_PROD,B1_DESC "

   memowrite("criapab.SQL",_cQuery)

   _cQuery  := ChangeQuery(_cQuery)

   If ( Select ( "TRBX" ) <> 0 )
      dbSelectArea ("TRBX")
 	  dbCloseArea ()
   Endif
   DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBX", .F.)                  
   dbSelectArea ("TRBX")
   dbgotop()                  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando aCols                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   aCols:={}
   TRBX->(dbGotop())
   While TRBX->(!eof())
	
	  aadd(aCols,{TRBX->PAB_A_PROD,QTDLIB,TRBX->PAB_A_QTD,TRBX->B1_DESC,.F.})
	
	  TRBX->(dbSkip())
   EndDo
   
//Endif   

Conout( "FIM CRIAPAB" )  // RICARDO LIMA - 08/05/15
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPROCPAB   บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta arquivo de trabalho e efetua faturamento             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcPAB()

//Felipe - 20/09/2011 - Parametro que permite ou nao faturamento com data retroativa
Local _cCRWDFAT := GetMV("MV_CRWDFAT")

Conout( "inicio PROCPAB" )  // RICARDO LIMA - 08/05/15

_nPosQtd    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="QTDLIB"})
_nPosProd   := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="PAB_A_PROD"})

_aEtiq := {}

_cCondPg := ""

//Felipe - 20/09/2011 - Atualiza a variavel ddatabase para nao permitir faturamento com data incorreta
If _cCRWDFAT == "N"
	DDATABASE := Date()
Endif

For _nx:=1 to Len(aCols)    
    _nProd    :=  aCols[_nx, _nPosProd]
    _nQtd     :=  aCols[_nx, _nPosQTD]
    if _nQtd<>0
       aadd(_aEtiq,{_nProd,_nQtd})
    endif                 
Next   
      
_cxProd := ""

if !Empty(_aEtiq)
   For _nx:=1 to Len(_aEtiq)                                   
       if _cxProd<>""
          _cxProd +=","
       ENDIF                                                               
       _cxProd += "'"+_aEtiq[_nx,1] +"'"  
   Next	     
	
   _cQuery := " SELECT * FROM "+RETSQLNAME('PAB')
   _cQuery += "  WHERE  PAB_FILIAL='"+xFilial("PAB")+"' "
   _cQuery += "    AND  PAB_A_ARM   =  '"+_cCodArm+"' "
   _cQuery += "    AND  PAB_A_PROD IN("+_cxProd+")"
   _cQuery += "    AND  PAB_A_ST='E' "
   _cQuery += "    AND  D_E_L_E_T_<>'*' "
   _cQuery += " ORDER BY PAB_A_PROD,PAB_A_ETIQ "

   memowrite("\SYSTEM\QUERY\TABPAB.SQL",_cQuery)

   If ( Select ( "TFAT2" ) <> 0 )
      dbSelectArea ("TFAT2")
      dbCloseArea ()
   Endif
                         
   _aStru := PAB->(dbstruct())
   _cArqTrab := Criatrab(_aStru,.T.) 
    
   dbUseArea(.T.,__LocalDriver,_cArqTrab,"TFAT2",.T.,.F.)
   Processa({||SqlToTrb(_cQuery, _aStru, "TFAT2")}) // Cria arquivo temporario

   TFAT2->(dbgotop())

   SA1->(DbSetOrder(1))
   SA1->(DbSeek(xFilial()+SC5->C5_CLIENTE+SC5->C5_LOJACLI))

   // VALIDACAO DA TABELA DE PRECO

   If SELECT( "TRBNUM")<>0
      TRBNUM->(DbCloseArea())
   EndIf                                                   

   _cQueryN  := "SELECT MAX(ZR_CODTAB) ZR_CODTAB FROM " + RetSqlName("SZR") 
   _cQueryN  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
   _cQueryN  += " AND   D_E_L_E_T_ = ' '"
   _cQueryN  += " AND   ZR_CLIENTE = '" + SA1->A1_COD + "'"
   _cQueryN  += " AND   ZR_LOJACLI = '" + SA1->A1_LOJA + "'"
   //_cQueryN  += " AND    SubStr(ZR_DATADE,1,6) = '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'" 	// #371491.o - William Rodrigues
   _cQueryN  += " AND    ZR_DATADE <= '" + DTOS(dDatabase)+ "' AND ZR_DATAATE >= '" + DTOS(dDatabase)+ "' " 		// #371491.n - William Rodrigues
    DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
   _cTabPre  :=       Alltrim(TRBNUM->ZR_CODTAB)

    memowrite("\SYSTEM\QUERY\TABZR.SQL",_cQueryN)

   If Empty(_cTabPre)
      Alert("Tabela de preco nao encontrada!!!")
      U_fAltdBase(.f.)
      Return
   Endif

   If !TabPrc(_cTabPre)
      return
   Endif

   // CALCULA PROXIMO NUMERO PROCESSO DE FATURAMENTO
   If SELECT("TRBPR")<>0
      TRBXNUM->(dbclosearea())
   EndIf

   _cQuery := "SELECT MAX(PAB_A_PRFT) PAB_A_PRFT FROM " + RetSqlName("PAB")
   _cQuery += " WHERE PAB_FILIAL = '" + xFilial("PAB") + "'"
   _cQuery += " AND   PAB_A_ARM   =  '"+_cCodArm+"' "
   _cQuery += " AND   D_E_L_E_T_ <> '*' "
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBPR", .F., .F. )

   TRBPR->(dbgotop())

   _cPRFT := strzero(val(TRBPR->PAB_A_PRFT)+1,6)
   
   CRIANOT() 

   // Luiz Cesar - Verifica volumes - 02/06/2009
   
   _nVol := 0

   While !TFAT2->(eof())

      _cxProd := TFAT2->PAB_A_PROD                      

      _nPosProd := aScan(_aEtiq,{|x| AllTrim(x[1])==Alltrim(_cxProd)})
      _nxQtd    := _aEtiq[_nPosProd,2]                                     
      _cALMOX   := POSICIONE("PAA",1,xFilial("PAA")+TFAT2->PAB_A_ARM,"PAA_A_LOCP")
      _cLOCALIZ := Space(15)
      _cPLACA   := Space(8)
                  
      dbselectArea("TFAT2")
      While  !TFAT2->(eof()) .and. TFAT2->PAB_A_PROD=_cxProd               
                                                                     
         if _nxQtd>0
            // Carrega tabela de preco por produto    
            _lPrc:=AtuPrc(TFAT2->PAB_A_PROD)
            If !_lPrc[1]
               Return
            Endif
            AtuCab(Space(2),TFAT2->PAB_A_PROD,_cPRFT,TFAT2->PAB_A_QTD*_lPrc[2],TFAT2->PAB_A_QTD)
            AtuItem(_cPRFT,Space(6),Space(20),TFAT2->PAB_A_PROD,TFAT2->PAB_A_QTD,_cLOCALIZ,_cALMOX,_cPLACA,_lPrc[2])                               
            if TFAT2->(Reclock("TFAT2",.F.)) 
               TFAT2->PAB_A_ST := "F"
               TFAT2->(msunlock())
            endif                                
            _nxQtd := _nxQtd - 1                 
            
            // Luiz Cesar - Conta volumes - 02/06/2009            
            _nVol := _nVol + 1
            
         endif   
                         
         TFAT2->(dbskip())      
      End                                                                   
           
   end                      

   _cSerie:=""

   _xcCF:=NIL          
      
   _cxTES := GetMv("CE_TESVARM")                               
      
   SF4->(DbSetOrder(1))
   If SF4->(DbSeek(xFilial("SF4")+_cxTES))
      _xcCF:=SF4->F4_CF
   Endif
      
   // DEFINE NUMERO DA NOTA FISCAL A SER GERADA
   _aItens := {}
      
   If Empty(_cSerie)  // VERIFICAR SERIE
      _cSerie:=SD2->D2_SERIE
   Endif                                       
     
   Begin transaction

      cCliente:= SA1->A1_COD  
      
      _cPedido:=SC5->C5_NUM
       fTrocaP(_cPRFT,_cPedido,Space(2),Space(20))
      
       _aFatu:=GerFat(_cPedido)
                    
      SF2->(dbsetorder(1))
      if SF2->(dbseek(xfilial("SF2")+_aFatu[1]+_aFatu[2]))

         if SF2->(Reclock("SF2",.F.))
            SF2->F2_A_PLACA  := _cPlaca
            SF2->F2_TRANSP   := _cTransp
            SF2->F2_VOLUME1  := _nVol
            SF2->(MsUnlock())
         endif
      
         TFAT2->(dbgotop())
         While !TFAT2->(EOF())         
            IF TFAT2->PAB_A_ST = "F"
            	
               PAB->(dbsetorder(1))
               if PAB->(dbseek(xFilial("PAB")+TFAT2->PAB_A_ARM+TFAT2->PAB_A_ETIQ))
                  If Reclock("PAB",.F.)
                     PAB->PAB_A_DTFT  := dDataBase
                     PAB->PAB_A_NFFT  := _aFatu[1]
                     PAB->PAB_A_SERF  := _aFatu[2]
                     PAB->PAB_A_ST    :="F"                                                       
                     PAB->PAB_A_PRFT  := _cPRFT
                     PAB->(MsUnlock())
                  Endif   
               Endif
            Endif    
            TFAT2->(dbskip())
         End         
         // Luiz Cesar - 13/05/2009 - Retirada impressao automatica de notas fiscais
         
      Endif   
           
   End transaction 

    GERVND() // GERA EDI 

   U_fAltdBase(.f.)

Endif   

Conout( "FIM PROCPAB" )  // RICARDO LIMA - 08/05/15

Return
     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaNOT   บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Criacao de tabela auxiliar                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

***********************
Static Function CRIANOT()
***********************

Local _cChave4
Local _cChave3
Local _aStru
Local _cArqM := CriaTrab(NIL,.F.)
Local _cArq  := CriaTrab(NIL,.F.)

Conout( "inicio CRIANOT" )  // RICARDO LIMA - 08/05/15

// Luiz Cesar - troca NOT por NOTA - Alex Borges - 05/03/2018 - Protheus 12
_aStru :={{"NOTA"   ,"C",02,00},; 
		{"PEDIDO"  ,"C",06,00},;
		{"PRODUTO" ,"C",15,00},;
		{"VALOR"   ,"N",15,05},;		
		{"QTDE"    ,"N",15,03}}

If SELECT("CABNOT")<>0
	CABNOT->(DbCloseArea())
EndIf
DbCreate( _cArqm, _aStru)
dbUseArea(.T.,,_cArqM,'CABNOT',.t.,.F.) // COMPARTILHADO
_cChave4 := 'NOTA+PEDIDO+PRODUTO' 
IndRegua("CABNOT",CriaTrab(NIL,.F.),_cChave4,,,"Indexando Cabecalho de itens")
_aStru :={{"PEDIDO"  ,"C",06,00},;
    	  {"TRANSP"  ,"C",06,00},;
		  {"IDETIQ"  ,"C",20,00},;
		  {"PRODUTO" ,"C",15,00},;
		  {"QTDE"    ,"N",15,03},;
		  {"LOCALIZ" ,"C",15,00},;
		  {"ALMOX"   ,"C",02,00},;
		  {"ALMO2"   ,"C",02,00},;		
		  {"PLACA"   ,"C",08,00},;
		  {"PRECO"   ,"N",14,05}}
If SELECT("NOT")<>0
	NOT->(DbCloseArea())
EndIf
DBCreate( _cArq, _aStru)
dbUseArea(.T.,,_cArq,'NOT',.t.,.F.) 
_cChave3:= 'IDETIQ+PRODUTO+PEDIDO+LOCALIZ+ALMOX' 
IndRegua("NOT",CriaTrab(NIL,.F.),_cChave3,,,"Indexando Itens")

Conout( "FIM CRIANOT" )  // RICARDO LIMA - 08/05/15

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATUPRC    บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida Tabela de Preco                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

*****************************
Static Function AtuPrc(_cCodPro)
*****************************

Local _aAliasAnt := GetArea()
Local _cPrecVen := 0

Conout( "inicio AtuPrc" )  // RICARDO LIMA - 08/05/15

DbSelectArea("DA0")
DbSetOrder(1)
DbSeek(xFilial("DA0")+_cTabPre)
dbSelectArea("DA1")
dbSetorder(1)
If dbSeek(xFilial("DA1")+DA0->DA0_CODTAB+_cCodPro)
   _cPrecVen := DA1->DA1_PRCVEN
Else
   Alert("Tabela de precos nao localizada.Do Produto:"+_cCodPro)
   Return {.f.,0}
Endif
RestArea(_aAliasAnt)

Conout( "FIM AtuPrc" )  // RICARDO LIMA - 08/05/15

Return {.t.,_cPrecVen}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTABPRC    บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida e busca dados da tabela de preco                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
*****************************
Static Function TabPrc(_cTabPre)
*****************************

Local _aAliasAnt := GetArea()
Local _lReturn:= .f.
Local _nFusoH 		:= GetMv("MV_CRWHORA")					// #371491.n - William Rodrigues
Local _cHrTabPrc 	:= Transform(Time(),"99:99:99")		// #371491.n - William Rodrigues
Local _nHrTabPrc 	:= Val(Left(_cHrTabPrc,2)) + _nFusoH	// #371491.n - William Rodrigues


Conout( "inicio TabPrc" )  // RICARDO LIMA - 08/05/15



cDatHoje:=dDataBase
DbSelectArea("DA0")
DbSetOrder(1)
IF DbSeek(xFilial()+_cTabPre)
	If DA0_DATATE >= cDatHoje
		_cCondPg := DA0_CONDPG
		_lReturn:= .T.
	ELSE
		IF cDatHoje - DA0_DATATE = 1 .AND. _nHrTabPrc < 6
			_cCondPg := DA0_CONDPG
			_lReturn:= .T.
		ELSE
			_cTabCliVen := SA1->A1_TABELA
			_dDtVenCli  := DA0->DA0_DATATE

			If SA1->A1_TABELA <> _cTabCliVen
				DbSelectArea("DA0")
				DbSetOrder(1)
				If DbSeek(xFilial("DA0")+SA1->A1_TABELA)
					If DA0->DA0_DATATE > _dDtVenCli .AND. DA0->DA0_DATATE >= cDatHoje

							_cTabPre := SA1->A1_TABELA
							_cCondPg := DA0->DA0_CONDPG
							_lReturn:= .T.

					Else

						Alert("Tabela de Preco cadastrada no cliente esta vencida")
						RestArea (_aAliasAnt)
						Return
					EndIf
				EndIf	
			Else
				Alert("Tabela de Preco cadastrada no cliente esta vencida")
				RestArea (_aAliasAnt)
				Return
			EndIf
			RestArea (_aAliasAnt)
		ENDIF
	ENDIF
Else
   Alert("Tabela de pre็o nใo cadastrada!")
Endif
RestArea (_aAliasAnt)

Conout( "FIM TabPrc" )  // RICARDO LIMA - 08/05/15

Return(_lReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGERFAT    บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Nota Fiscal                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
************************************************************************************
Static Function GerFat(cPedido)
********************************************************************************

Conout( "inicio GerFat" )  // RICARDO LIMA - 08/05/15

// VARIAVEIS SAO DEFINIDAS COMO PRIVATE, POIS SAO UTILIZADAS INTERNAMENTE NA FUNCAO MaPvlNfs

Private nValor   := 0
Private nQtde    := 0  //quantidade atual
Private aPvlNfs:={}
Private cNota
Private lMSErroAuto := .F.
Private SERIE:=GetMv("CE_SERVARM") // SERIE ESPECIFICA PARA VENDA EM RESENDE
Padr(Serie,3)
Private lCredOK := .f.

If GetMV("MV_CRWCRED") # "S" .OR. SF4->F4_DUPLIC # "S"
	lCredOK:= .t.
Endif

If ! lCredOK

	If ! Credito(cPedido)  
	   	MostraErro()
		DisarmTransaction()
		Break
		Return .F.
	Endif
Endif    

IF Empty(SERIE)
   SERIE := GetMv("CE_SERVARM")
Endif
Libera(_cpedido) // liberando pedido e empenhando
cNota := MaPvlNfs(aPvlNfs,SERIE, .F., .F., .F., .T., .F., 0, 0, .T., .F.)

// LUIZ CESAR - Correcao Retorno da funcao - 13/05/2009

Conout( "FIM GerFat" )  // RICARDO LIMA - 08/05/15

RETURN({cNota,SERIE})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCredito   บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Avalia Credito                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
************************************************************************************
Static Function Credito(cPedido)
************************************************************************************

Local cBlqCred:= " "
Local lCredito:= .f.

Conout( "inicio Credito" )  // RICARDO LIMA - 08/05/15

nValor:= ValorNOT(cPedido)

SC5->(dbSetOrder(1))
If SC5->(DbSeek(xFilial("SC5")+cPedido))
		lCredito := MaAvalCred(SC5->C5_CLIENTE,SC5->C5_LOJACLI,nValor,SC5->C5_MOEDA,.T.,@cBlqCred)
EndIf

If ! lCredito
	If cBlqCred == "04"
		Alert("Cliente com limite de credito vencido.")
	Else
		Alert("Excedeu o limite de credito do cliente.")
	Endif
	Return .f.
Endif

Conout( "FIM Credito" )  // RICARDO LIMA - 08/05/15

Return(lCredito)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLibera    บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Liberacao                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

********************************************************************************
Static Function Libera(_cNumped)
********************************************************************************

Local _aProduto:={}
Local _aEmp:={}
Local _nX
Local _cAlmox

Conout( "inicio Libera" )  // RICARDO LIMA - 08/05/15

NOT->(DbGotop())
_cAlmox  := NOT->ALMOX

aPvlNfs  :={}                

SC5->(dbSetOrder(1))
SC5->(DbSeek(xFilial("SC5")+_cNumPed))
_aProduto := aClone(ProdNOT())

For _nX:=1 to Len(_aProduto)
	_aEmp     := aClone(CarregaEmpenho(_aProduto[_nx,1]))
	LibPed(_cNumPed,_aProduto[_nx,1],_aEmp[1],_aEmp[2])
	aadd(aPvlNfs , Prepara(_cNumped,_aProduto[_nx,1],_cAlmox) )
Next                              

Conout( "FIM Libera" )  // RICARDO LIMA - 08/05/15

Return    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLibPed    บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Libera Pedido no SC6                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
********************************************************************************
Static Function LibPed(_cNumPed,_cProd,_nQtde,_aEmp)
********************************************************************************

Conout( "inicio LibPed" )  // RICARDO LIMA - 08/05/15

SC6->(DBSetOrder(2))
SC6->(DbSeek(xFilial("SC6")+_cProd+_cNumPed))
SC6->(DBSetOrder(1))
MaLibDoFat(SC6->(Recno()),;
    _nQTDE,;
    .T.,;
    .T.,;
    .F.,;
    .F.,;
    .F.,;
    .F.,;
    NIL,;
    NIL,;
    _aEmp)

Conout( "FIM LibPed" )  // RICARDO LIMA - 08/05/15    
    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregaEmpenho บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega Empenho                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
********************************************************************************
Static Function CarregaEmpenho(cProduto)
********************************************************************************

Local aEmp:={}
Local nPos:= 0
Local nTQtde:=0

Conout( "inicio CarregaEmpenho" )  // RICARDO LIMA - 08/05/15

NOT->(dbGotop())
While ! NOT->(Eof())
	If NOT->Produto == cProduto
		nPos :=ascan(aEmp,{|x| x[3] == NOT->LOCALIZ})
		If  nPos ==0
			aadd(aEmp,{"","",NOT->LOCALIZ,"",NOT->QTDE,0,ctod(""),"","","",NOT->ALMOX,CRIAVAR("C9_POTENCI")})
		Else
			aEmp[nPos,5] +=NOT->QTDE
		EndIF
		nTQtde +=NOT->QTDE
	Endif
	NOT->(DbSkip())
End

Conout( "FIM CarregaEmpenho" )  // RICARDO LIMA - 08/05/15

Return {nTQtde,aEmp}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Prepara       บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Prepara                                                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
********************************************************************************
Static Function Prepara(cNumped,cProd,cLocal)
********************************************************************************

Conout( "inicio Prepara" )  // RICARDO LIMA - 08/05/15

//posiciona cabecalho
SC5->(DbSetOrder(1))
SC5->(DbSeek(xFilial("SC5")+cNumPed) )                         //FILIAL+NUMERO
//posiciona item
SC6->(DBSetOrder(2))
SC6->(DbSeek(xFilial()+cProd+cNumPed))
SC6->(DBSetOrder(1))
//posiciona itens liberados
SC9->(DbSetOrder(1))
SC9->(DbSeek(xFilial("SC9")+cNumPed+SC6->C6_ITEM) )                    //FILIAL+NUMERO+ITEM
While ! SC9->(Eof()) .and.  SC9->C9_FILIAL==xFilial("SC9") .and.;
	SC9->C9_PEDIDO==cNumPed .and. SC9->C9_ITEM == SC6->C6_ITEM
	If Empty(SC9->C9_NFISCAL)
		EXIT
	EndIf
	SC9->(DbSkip())
EndDo
SE4->(DbSetOrder(1))
SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG))
SB1->(DbSetOrder(1))
SB1->(DbSeek(xFilial("SB1")+cProd ))               //FILIAL+PRODUTO
SB2->(DbSetOrder(1))
SB2->(DbSeek(xFilial("SB2")+cProd+cLocal) )          //FILIAL+PRODUTO+LOCAL
SF4->(DbSetOrder(1))
SF4->(DbSeek(xFilial("SF4")+SC6->C6_TES) )                            //FILIAL+CODIGO
Return { SC9->C9_PEDIDO,;
SC9->C9_ITEM,;
SC9->C9_SEQUEN,;
SC9->C9_QTDLIB,;
SC9->C9_PRCVEN,;
SC9->C9_PRODUTO,;
(SF4->F4_ISS=="S"),;
SC9->(RecNo()),;
SC5->(RecNo()),;
SC6->(RecNo()),;
SE4->(RecNo()),;
SB1->(RecNo()),;
SB2->(RecNo()),;
SF4->(RecNo())}

Conout( "FIM Prepara" )  // RICARDO LIMA - 08/05/15

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ProdNOT       บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
************************************************************************************
Static function ProdNOT()
************************************************************************************

Local aProduto:={}
Local aQtd:={}
Local nPos:=0

Conout( "inicio ProdNOT" )  // RICARDO LIMA - 08/05/15

NOT->(DBGoTop())
While ! NOT->(Eof())
	nPos:= ascan(aProduto,{|x| x[1]==NOT->PRODUTO})
	If  nPos==0
		AADD(aProduto,{NOT->PRODUTO,NOT->QTDE})
	Else
		aProduto[nPos,2]+=NOT->QTDE
	EndIf
	NOT->(DbSkip())
End

Conout( "FIM ProdNOT" )  // RICARDO LIMA - 08/05/15

Return aProduto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValorNOT      บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
********************************************************************************
Static Function ValorNOT(cPedido)
********************************************************************************

Local nValor:= 0

Conout( "inicio ValorNOT" )  // RICARDO LIMA - 08/05/15

DbSelectArea("NOT")
NOT->(DBGOTOP())
	While ! NOT->(Eof()) 
	    If  NOT->PEDIDO==cPedido
		   SC6->(dbSetOrder(2))
		   If SC6->(DbSeek(xFilial("SC6")+NOT->PRODUTO+NOT->PEDIDO))
			  nValor:= nValor+(NOT->QTDE*SC6->C6_PRCVEN)
		   Endif
	    Endif
		NOT->(DbSkip())
	Enddo
	
Conout( "FIM ValorNOT" )  // RICARDO LIMA - 08/05/15
	
Return(nValor)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ATUCAB        บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
***************************************************
Static Function AtuCab(cNot,cProduto,cPedido,nValor,nQTD)
***************************************************

Conout( "inicio AtuCab" )  // RICARDO LIMA - 08/05/15

DbSelectArea("CABNOT")
If RecLock("CABNOT",!DbSeek(cNOT+cPEDIDO))
   CABNOT->NOTA   := cNot
   CABNOT->PEDIDO := cPedido
   CABNOT->PRODUTO:= cProduto
   CABNOT->VALOR  := CABNOT->VALOR+nValor
   CABNOT->QTDE   := CABNOT->QTDE+nQTD
   MsUnlock()
Endif

Conout( "FIM AtuCab" )  // RICARDO LIMA - 08/05/15

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuITEM       บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
************************************************************************************
Static Function AtuItem(cPEDIDO,_cTransp,cIDETIQ,cPRODUTO,nQTDE,cLOCALIZ,cALMOX,cPLACA,nPRECO)
************************************************************************************

Conout( "inicio AtuItem" )  // RICARDO LIMA - 08/05/15

DbSelectArea("NOT")
If RecLock("NOT",!DbSeek(cIDETIQ+cPRODUTO+cPEDIDO+cLOCALIZ+cALMOX ))
   NOT->PEDIDO  := cPEDIDO
   NOT->TRANSP  := _cTransp
   NOT->IDETIQ  := cIDETIQ
   NOT->PRODUTO := cPRODUTO
   NOT->QTDE    := NOT->QTDE+nQTDE
   NOT->LOCALIZ := cLOCALIZ
   NOT->ALMOX   := cALMOX
   NOT->PLACA   := cPLACA
   NOT->PRECO   := nPRECO
   MsUnlock()
Endif

Conout( "FIM AtuItem" )  // RICARDO LIMA - 08/05/15

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fTrocaP       บAutor  ณLuiz Cesar          บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
************************************************************************************
Static Function fTrocaP(cNumProc,cPedido,cNot,cIDETIQ)
************************************************************************************

Conout( "inicio fTrocaP" )  // RICARDO LIMA - 08/05/15

//CABNOT
//_cChave4 := 'NOT+PEDIDO+PRODUTO' 
DbSelectArea("CABNOT")
While Dbseek(cNot+cNumProc)     
   If RecLock("CABNOT",.f.)
      CABNOT->PEDIDO := cPedido
      MsUnlock()
   Endif
   DbSelectArea("CABNOT")
End
//"NOT"
//_cChave3:= 'IDETIQ+PRODUTO+PEDIDO+LOCALIZ+ALMOX'
DbSelectArea("NOT")
DbGotop()      
While !Eof()
   If      NOT->PEDIDO=cNumProc
         If RecLock("NOT",.f.)      
            NOT->PEDIDO:=cPedido
            MsUnlock()
         Endif
   Endif
   Dbskip()
End

Conout( "FIM fTrocaP" )  // RICARDO LIMA - 08/05/15

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณ  GERAVND  ณ Autor ณ Luiz Cesar           ณ Data ณ 12-06-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณProcessa a geracao da venda                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso                                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION GERVND()

Local _cQuery := ""

Local _aHd0 := {}  // Header Arquivo   0 EDI
Local _aHd1 := {}  // Header Documento 1 EDI  
Local _aDet := {}  // Detalhe EDI
Local _aTr1 := {}  // Trailler EDI
                   
// Luiz Cesar - 24/09/2008 - Acrescimo de parametros especificos

Local _cNATOPER := ALLTRIM(GETMV("CE_NATRES"))

Local _cUnid  := ALLTRIM(GETMV("CE_UNDRES"))

Local _cOrigMerc := ALLTRIM(GETMV("CE_ORIGRES"))

Local _cEndereco := ""
Local _nPos := ""
Local _cNum := ""

Conout( "inicio GERVND" )  // RICARDO LIMA - 08/05/15

// BUSCA TRANSPORTADORA
SA4->(dbsetorder(1))
SA4->(dbseek(xfilial("SA4")+_cTransp))

// VERIFICAR INDICADOR CNPJ
                                              
SA1->(dbsetorder(1))
SA1->(dbseek(xfilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA))

_cxData  := substr(dtos(SF2->F2_EMISSAO),3,6)
_cCliSF2 := SF2->F2_CLIENTE+SF2->F2_LOJA

// GERA NOME DO ARQUIVO EDI
_cNomeEDI := U_CalcNomeEDI(".VEN",_cCodArm,_cxData)

// GERA ARRAY CABECALHO ARQUIVO EDI      

aadd(_aHd0,{"0",;                     // Tipo de Registro - tam. 1
           STRZERO(VAL(SM0->M0_CGC),15),;            // CNPJ de Origem   - tam. 15
           "009392347000100",;       // CNPJ do Destino  - tam. 15
           SPACE(20),;             // Inscricao Estadual ORIGEM - TAM .20
           "03"})                  // Identificacao do tipo de Lay-out - 03 Prev. Carga Venda

//           SM0->M0_INSC+SPACE(20-LEN(SM0->M0_INSC)),;           // Inscricao Estadual - tam. 20

*--------------------------------------------*
* Alterado por Ricardo Lima - 29/11/2010          *
*--------------------------------------------*
// CODIGO DO PAIS
CCH->(dbsetorder(1))
CCH->(dbseek(xfilial("CCH")+SA1->A1_CODPAIS))
*--------------------------------------------*

                                                   
*--------------------------------------------*
* Alterado por Ricardo Lima - 29/11/2010          *
*--------------------------------------------*
// GERA ARRAY CABECALHO DOCUMENTO

_cEndereco := SA1->A1_END
_nPos := ( AT(",",_cEndereco) + 1 )
_cNum := Substr(_cEndereco,_nPos,Len(_cEndereco))

          // Luiz Cesar - Corre็ใo campos descri็ใo acr้scimo fun็ใo ALLTRIM - Chamado 346537
           
           aadd(_aHd1,{"1",;                              // Tipo de Registro - tam. 1
           "4",;                               // Tipo de Solicitacao 4 - Indicador Nota Fiscal - tam. 1
           SF2->F2_SERIE,;                     // Serie do Documento - tam. 3
           SUBSTR(SF2->F2_DOC,4,6),;                       // Documento          - tam. 6       
           _cNatoper,;                         // Natureza da Operacao - tam. 4
           Gravadata(SF2->F2_EMISSAO,.f.,5),;  // Emissao            - tam. 8
           alltrim(SA1->A1_NOME)+SPACE(50-LEN(alltrim(SA1->A1_NOME))),;          // Nome do destinatario - tam. 50
           alltrim(SA1->A1_END)+SPACE(50-LEN(alltrim(SA1->A1_END))),;           // Endereco - tam 50
           alltrim(SA1->A1_MUN)+SPACE(50-LEN(alltrim(SA1->A1_MUN))),;                       // Municipio - tam 50
           SA1->A1_EST,;                       // Unidade da Federacao - tam. 2
           STRZERO(VAL(SA1->A1_CGC),15),;                       // CNPJ - tam 15
           "1"        ,;                                         // Indicador CNPJ/CPF                 - Tam 1
           alltrim(SA1->A1_INSCR)+SPACE(20-LEN(alltrim(SA1->A1_INSCR))),;          // Inscricao Estadual do Destinatario - Tam 20
           "1"        ,;            // Indicador CNPJ/CPF transportadora  - Tam 1
           STRZERO(VAL(SA4->A4_CGC),15),;      // CNPJ Transportadora - Columbia/ZFM - Tam 15
           "I"        ,;            // Objetivo - I Inclusao - Tam 1        
           SA1->A1_CEP,;            // Cep - Destinatario - Tam 8
           "0"        ,;            // Indicador de Pedido Urgente - Tam 1 - 0 Normal / 1 Urgente 
           space(15),;              // Canal de Venda
           space(13),;              // Valor do Frete
           space(15),;              // CNPJ do Re-Despachante
           space(50),;              // Nome do Re-Despachante
           space(50),;              // Endereco do Re-Despachante
           space(50),;              // Municipio do Re-Despachante
           space(02),;              // UF do Re-Despachante
           space(08),;              // CEP do Re-Despachante  
           space(20),;              // Numero do pedido
           space(12),;              // Data Inicio do Agendamento
           space(12),;              // Data Termino do Agendamento
           " "      ,;              // Aceita ou nao pedido parcial - 0 Nao aceita / 1 Aceita
           STRZERO(SF2->F2_PBRUTO*10000,9),;  // PESO BRUTO - TAM 9
           STRZERO(SF2->F2_PLIQUI*10000,9),;  // PESO LIQUIDO - TAM 9
           STRZERO(SF2->F2_VOLUME1,5),;       // QUANTIDADE DE VOLUMES            
           SPACE(30),;                        // Inscricao. 30
           STRZERO(SF2->F2_BASEICM,15),;   // Valor do ICMS - Tam. 15
           STRZERO(SF2->F2_VALICM,15),;   // Valor do ICMS ST - Tam. 15           
           SPACE(50-LEN(alltrim(SA1->A1_BAIRRO)))+alltrim(SA1->A1_BAIRRO),;   // BAIRRO TAM. 50
           "00000000000000000000",;              // Codigo da Origem de Carga - Tam. 20           
           SPACE(3)+SUBSTR(SF2->F2_DOC,4,6),;            // Codigo da nf eletronica - Tam. 20           
           STRZERO(VAL(SF2->F2_CHVNFE),45),;         // CHAVE DA NOTA FISCAL ELETRONICA - Tam. 45
           STRZERO(val(SA1->A1_COD_MUN),15),;   // CODIGO DO MUNICIPIO NO IBGE - tam. 15           
           SPACE(15-Len(ALLTRIM(_cNum)))+ALLTRIM(_cNum),;   // NUMERO DO ENDEREวO DESTINATARIO  - tam. 15
           SPACE(15-LEN(alltrim(SA1->A1_CODPAIS)))+alltrim(SA1->A1_CODPAIS),;   // CODIGO DO PAIS DESTINATARIO - tam. 15                               
           SUBSTR(CCH->CCH_PAIS,1,30),;         // NOME DO PAIS DESTINATARIO - tam. 30
           STRZERO(val(SA1->A1_TEL),10),;       // CODIGO DO PAIS DESTINATARIO - tam. 10                                            
           SUBSTR(SA1->A1_EMAIL,1,50),;                       // E-MAIL DO DESTINATARIO TAM. 50
           SUBSTR(SA1->A1_SUFRAMA,1,10),;                     // CODIGO SUFRAMA - TAM. 10
           space(50),;
           space(50),;
           space(10),;
           space(50),;
           space(2),; 
           space(15),;
           space(1),;
           space(20),;
           space(50),;
           SPACE(15);       // QUANTIDADE DE VOLUMES            
           })

*--------------------------------------------*

// PROCURA ETIQUETAS LIBERADAS PARA FATURAMENTO

If SELECT("TRETQ")<>0
   TRETQ->(dbclosearea())
EndIf

_cQuery := "SELECT * FROM "+RetSqlName("PAB")+" " 
_cQuery += "WHERE PAB_FILIAL = '"+xFilial("PAB") + "' "
_cQuery += "  AND PAB_A_NFFT = '"+SF2->F2_DOC+"' "
_cQuery += "  AND PAB_A_SERF = '"+SF2->F2_SERIE+"' "
_cQuery += "  AND D_E_L_E_T_ <> '*'  "
_cQuery += "  ORDER BY PAB_FILIAL,PAB_A_ETIQ,PAB_A_PROD "

memowrite("TETIQ.SQL",_cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), 'TRETQ', .F., .F.)

TRETQ->(Dbgotop())     

_nSeq := 0       

//_cxProd := TRETQ->PAB_A_PROD 
_cxProd := " "

While !TRETQ->(eof())

   _nseq := _nseq + 1

   if _cxProd <> TRETQ->PAB_A_PROD 
        
      _cxProd := TRETQ->PAB_A_PROD                             
      SD2->(dbsetorder(3))   
      SD2->(dbseek(xfilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+TRETQ->PAB_A_PROD))  
   
   endif   

   // GERA DETALHE POR DOCUMENTO

   aadd(_adet,{"2",;                          // TIPO DE REGISTRO 2 DETALHE - TAM 1
              ALLTRIM(TRETQ->PAB_A_PROD)+SPACE(25-LEN(ALLTRIM(TRETQ->PAB_A_PROD))),;        // CODIGO DO PRODUTO - TAM 25
              STRZERO(TRETQ->PAB_A_QTD*10000,19),;                // QUANTIDADE - TAM 12
              _cUnid,;                        // UNIDADE DE MEDIDA - TAM 04
              STRZERO(SD2->D2_PRCVEN*10000,19),;                // PRECO UNITARIO - TAM 19    
              STRZERO((TRETQ->PAB_A_QTD*SD2->D2_PRCVEN)*10000,19),; // PRECO TOTAL - TAM 19          
              "00000",;                       // PERCENTUAL ICMS - TAM 5 - PREENCHER COM ZERO
              "00000",;                       // PERCENTUAL IPI - TAM 5 - PREENCHER COM ZERO
              strzero(0,19,0),;               // VALOR DO IPI - TAM 19 - PREENCHER COM ZERO  
              ALLTRIM(TRETQ->PAB_A_ETIQ)+SPACE(20-LEN(ALLTRIM(TRETQ->PAB_A_ETIQ))),;       // NUMERO DO LOTE DO CLIENTE - TAM 20 
              space(8),;                      // DATA DE VALIDADE - TAM 8    
              space(6),;                      // NUMERO DO DOCUMENTO DE ARMAZENAGEM
              space(3),;                      // SERIE DO DOCUMENTO DE ARMAZENAGEM
              space(20),;                     // CODIGO DE IDENTIFICACAO DO CLIENTE
              _cNatoper+space(8),;            // CLASSIFICACAO FISCAL - TAM 12
              _cOrigMerc,;                    // ORIGEM DA MERCADORIA - TAM 2
              " ",;                           // INDICADOR DE ATENDIMENTO DE ITEM PARCIAL 
              "000000",;                      // SEQUENCIA
              space(30),;                     // CODIGO DO ESTOQUE DO CLIENTE
              space(8),;                      // DATA DE VALIDADE INICIAL
              space(8)})                      // DATA DE VALIDADE FINAL
   TRETQ->(dbskip())
end   
   
// GERA TRAILLER DO DOCUMENTO
aadd(_atr1,{"9",;                                   // TIPO DE REGISTRO 9 RODAPE - TAM 1
           if(_nseq<99,strzero(_nseq,2,0),"99"),;  // NUMERO DE ITENS DO DOCUMENTO  - TAM 2
           STRZERO(SF2->F2_VALBRUT*10000,19),;     // TOTAL DO DOCUMENTO - TAM 19
           STRZERO(SF2->F2_VALMERC*10000,19),;     // TOTAL DAS MERCADORIAS - TAM 19
           strzero(0,19,0),;                       // VALOR BASE DO ICMS - TAM 19
           strzero(0,19,0),;                       // VALOR DO ICMS - TAM 19
           space(255)})                            // INSTRUCAO ADICIONAL

// GRAVA EDI

U_GRVARQ(_aHd0,_aHd1,_aDet,_aTr1,_cNomeEDI)

// GRAVA NO ARQUIVO EDI NO PAB
TFAT2->(dbgotop())

_larq := .F.

While !TFAT2->(EOF())
         
    IF TFAT2->PAB_A_ST = "F"
       PAB->(dbsetorder(1))
       if PAB->(dbseek(xFilial("PAB")+TFAT2->PAB_A_ARM+TFAT2->PAB_A_ETIQ))
          If PAB->(Reclock("PAB",.F.))
             PAB->PAB_A_EDIV := Alltrim(_cNomeEDI)
             PAB->(MsUnlock())
             _larq := .T.
          Endif   
       Endif
    Endif
    
    TFAT2->(dbskip())
End         

// Luiz Cesar - 24/09/2008 - Mensagem de Aviso
IF _larq
   Alert("Arquivo " + alltrim(_cNomeEDI) + " gerado")
endif   


// Luiz Cesar - 24/12/2008 - envia arquivo por email
EnviaTxt(Alltrim(_cNomeEDI)) 

Conout( "FIM GERVND" )  // RICARDO LIMA - 08/05/15

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPROGRAMA: ณ EnviaTxt ณ Autor ณ Luiz Cesar Silva      ณ Data ณ 01/12/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRI€O:ณ Funcao para Enviar Arquivo Texto                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSINTAXE:  ณ Chamada padro para programas em RDMake. 		          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUSADO EM: ณ ACD / Crown CBV                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ				  ณ		   ณ                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function EnviaTxt(_cArqTxt)

Local _cServer   := GETMV("MV_RELSERV")
Local _cAccount  := GETMV("MV_RELACNT")
Local _cEnvia    := GETMV("CE_ENVRES")  // 'informatica@crowncork.com.br'
Local _cRecebe   := GETMV("CE_RECRES")  // "salmeida@crowncork.com.br;jpizarro@mclaneco.com.br"   
Local _cPassword := GETMV("MV_RELPSW")
Local _cLocArq   := GETMV("CE_LOCARQ")

//Felipe - 09/04/2013 - envio de e-mails com autenticacao - Chamado 266412 ----------
Local _lAuth     := GetMV( 'MV_RELAUTH',, .F. ) // Tem Autenticacao ?
Local _lConectou := .T.                         // Informa se conectou servidor SMTP
Local _lRet2     := .T.                         // Controle da autenticacao
//-----------------------------------------------------------------------------------
    
// Luiz Cesar - 13/01/2009 - Substitui array pela string _cfiles
// Local _aFiles    := {}
Local _nI        := 1
Local _cMensagem := ''
Local _cTos
Local _cRet := .f.            

// Luiz Cesar - 13/01/2009 - Correcao Anexo
Local _cFiles := ''

Conout( "inicio EnviaTxt" )  // RICARDO LIMA - 08/05/15

_cMensagem := 'Em anexo EDI da  Nota Fiscal '+ SF2->F2_DOC + ' Serie ' + SF2->F2_SERIE

CONNECT SMTP SERVER _cServer ACCOUNT _cAccount PASSWORD _cPassword Result _lConectou

If _lConectou

	//Felipe - 09/04/2013 - envio de e-mails com autenticacao - Chamado 266412
	If _lAuth
		// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
		If ! ( _lRet2 := MailAuth( _cAccount, _cPassword )	 )
			// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
			// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
			If !_lRet2
				nA := At( '@', _cAccount )
				_cAccount := If( nA > 0, SubStr( _cAccount, 1, nA - 1 ), _cAccount )
				If !( _lRet2  := MailAuth( _cAccount, _cPassword ) )
					ApMsgAlert( 'Nใo conseguiu autenticar conta ( ' + _cAccount + ' ) ')
					DISCONNECT SMTP SERVER
					Return  .F.
				EndIf			
			EndIf
		EndIf
	EndIf
	//------------------------------------------------------------------------------------

	//Luiz Cesar - 13/01/2009 - Correcao do Anexo
	//_aFiles :=  {_cLocArq+_cArqTxt }
	_cFiles :=  _cLocArq+_cArqTxt 
	
	SEND MAIL FROM _cEnvia;
	TO _cRecebe;
	SUBJECT 'EDI NF '+ SF2->F2_DOC + ' Serie ' + SF2->F2_SERIE ;
	BODY _cMensagem ;
	ATTACHMENT _cFiles;
	RESULT _lEnviado
   	
	DISCONNECT SMTP SERVER Result _lDisConectou
	
Endif

Conout( "FIM EnviaTxt" )  // RICARDO LIMA - 08/05/15

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณ    GRVDES ณ Autor ณ Luiz Cesar           ณ Data ณ 12-06-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณProcessa a gravacao do texto                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso                                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

//Local cArquivo := CriaTrab(,.F.)

*/
Static Function GRXARQ(_aHd0,_aHd1,_aDet,_aTr1,_cNomeEDI)

LOCAL cDirDocs   := MsDocPath()
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX
Local _aCont
Local _nCabec

Conout( "inicio GRXARQ" )  // RICARDO LIMA - 08/05/15

//ProcRegua(Len(_aDET)+2)     

//nHandle := MsfCreate(cDirDocs+"\"+_cNomeEDI,0)

nHandle := MsfCreate(_cNomeEDI,0)


If nHandle > 0
	
	// Grava o cabecalho do arquivo
//	IncProc("Aguarde! Gerando arquivo de integra็ใo EDI...") //

    // GRAVANDO CABECALHO DO ARQUIVO EDI
    _aLinha := _aHd0[1]
    FOR _nlinha := 1 to Len(_aLinha)                                
        fWrite(nHandle, _aHd0[1,_nlinha] )
    Next
  	fWrite(nHandle, cCrLf ) // Pula linha    

    // GRAVANDO CABECALHO DO DOCUMENTO
    _aLinha := _aHd1[1]    
    FOR _nlinha := 1 to Len(_aLinha)                                
        fWrite(nHandle, _aHd1[1,_nlinha] )
    Next
  	fWrite(nHandle, cCrLf ) // Pula linha    
	
    // GRAVANDO LINHAS DE DETALHE
    _aLinha := _aDet[1]   
    For _nx := 1 to Len(_aDet)   
        FOR _nlinha := 1 to Len(_aLinha)                                
            fWrite(nHandle, _aDet[_nx,_nlinha] )
        Next
  	    fWrite(nHandle, cCrLf ) // Pula linha    
  	Next

    // GRAVANDO TRAILLER DO DOCUMENTO
    _aLinha := _aTr1[1]    
    FOR _nl := 1 to Len(_aLinha)                                
        fWrite(nHandle, _aTr1[1,_nl] )
    Next
  	fWrite(nHandle, cCrLf ) // Pula linha    

	fClose(nHandle)
	
Else
	MsgAlert( "Falha na cria็ใo do arquivo" ) //
Endif

Conout( "FIM GRXARQ" )  // RICARDO LIMA - 08/05/15

Return
