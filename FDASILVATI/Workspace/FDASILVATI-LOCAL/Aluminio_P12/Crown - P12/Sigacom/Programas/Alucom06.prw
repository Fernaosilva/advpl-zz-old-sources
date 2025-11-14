#include "rwmake.ch"
#include  "protheus.ch"                              

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNCAO....:              || AUTOR.:Katia Cilene Cruz Bugov (JMJ) ||DATA.: 05/05   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRICAO.:  Este programa efetua a leitura do EDI -  para a inclusao             ||
||da pre-nota de entrada.                                                            ||
||                                                                                   ||
||                                                                                   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                             ULTIMAS ALTERACOES                                    ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR    ||                MOTIVO/DESCRICAO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||13/12/05|| Katia Bugov    || Item de Origem da Nf Origem (Entrada 04 caracteres)   ||
||05/01/06|| Katia Bugov    || Seek da nota antes de executar MsExecAuto             ||
||23/01/06|| Katia Bugov    || Item de Origem da Nf Origem (Saida 04 caracteres)     ||
||30/01/06|| Katia Bugov    || Filtro para exibir arquivos das filiais respectivas   ||
||02/02/06|| Katia Bugov    || Serie das notas de Aracaju                            ||
||20/10/06|| Katia Bugov    || Ajuste para recebimento Cromos                        || 
||29/11/06|| Katia Bugov    || tratamento dos itens com 04 carateres para Cromos     || 
||20/08/07|| Alberto        || Tratamento para nova empresa CEMA.                    || 
||20/08/07|| Alberto        || alteracao tratamento varial _nfor                     || 
||13/11/07|| Ronaldo Almeida|| Ajuste para recebimento Novelis para Filial Manaus    || 
||17/09/08|| Alberto        || Posicionar no pedido de compras, pois a partir do     || 
||        ||                || protheus 10 se mais de uma nf no arquivo de edi da    || 
||        ||                || novelis, o sistema incluia apenas a primeira nf e dava|| 
||        ||                || erro na inclusao das demais nfs,mencionando que o     || 
||        ||                || pedido de compras era invalido.                       || 
||18/09/08|| Alberto        || Alteracao da variavel _cdoc para 9 digitos em funcao  || 
||        ||                || da atualizacao para o protheus 10.                    || 
||19/09/08|| Alberto        || Preencher o numero da nota com zeros para totalizar   || 
||        ||                || os 9 digitos.                                         || 
||13/11/08|| Luiz Cesar     || Acrescentada chave Filial+Pedido no Array _ait1 para  || 
||        ||                || validar o pedido, a correcao do conteudo e feita      || 
||        ||                || posteriormente no ponto de entrada MT140LOK.          || 
||26/11/08|| Luiz Cesar     || Desconsiderar busca quando nao houver pedido          || 
||01/12/08|| Luiz Cesar     || Ajuste para buscar o pedido corretamente              || 
||12/01/09|| Marion         || Projeto Aruma                                         ||                                
||21/05/09|| Luiz Cesar     || Parametro para especie da nota                        ||
||05/08/09|| Andreia        || Ajuste para buscar o pedido corretamente              ||         
||06/07/16|| Ricardo Lima   || Inclusao das novas filiais Cema Estancia e Teresina   ||
||        ||                || Chamado: 350681                                       ||   
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/


/* Funcao utilizada principal para a leitura do EDI */

User Function alucom06()

Local _aSave		:= GetArea()
Local _oDlg			:=	""
Local _cTitulo		:=	""
Local _cText1		:=	""
Local _cText2		:=	""
Local _aSays		:=	{}
Local _aButtons		:=	{}
Local _cCadastro	:=	" Processa Arq. EDI "
Local _oOk       := LoadBitmap( GetResources(), "LBTIK" ) // Inicializa bitmap
Local _oNo       := LoadBitmap( GetResources(), "LBNO" )
Local _nOpc      := 0 // Inicializa opcao do msdialog
Local _bOk, _bCancel

Private _oRadio, nIndex
Private _cPerg		:=	"EDIALC"
Private _lEnd		:= .f.
Private _lAbortPrint:= .f.
Private _nHandle 	:= 0
Private _cLog   	:= ""
Private _aProduto 	:= {}
Private _aDif     	:= {}
Private _lRegOk   	:= .t.
Private _lDiverg   	:= .f.
Private _nOpc       := 0
Private lMsErroAuto := .F.     
Private _nFor       := 0
Public  _dRecb      := dDataBase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Janela Principal                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

u_FtpSample()

If _nFor = 0

While ( .T. )

   _nOpc := 0

   DEFINE MSDIALOG _oDlgFil TITLE OemToAnsi(" Selecione o Fornecedor para o EDI ") FROM	153,5 TO 250,361 PIXEL 
   
   @ 20, 15 Radio _oRadio    VAR _nFor ITEMS "Cromos","Novelis"  SIZE 70,10 OF _oDlgFil PIXEL    

   _bOk     := {|| _nOpc:=1,_oDlgFil:End() }
   _bCancel := {|| _nOpc:=0,_oDlgFil:End() }
 
   ACTIVATE MSDIALOG _oDlgFil CENTERED ON INIT EnchoiceBar(_oDlgFil,_bOk,_bCancel)

   If ( _nOpc == 1 ) 
   
       	_cTitulo :=	"Processa Arq. EDI "
	   	_cText1	 :=	"Esta rotina vai processar o arquivo EDI , e atualizar o arquivo de"
	   	_cText2	 :=	"Notas de Entrada, gravando os dados como pre-nota.                     "

		While .T.

			Aadd(_aSays,OemToAnsi( _cText1 ) )
			Aadd(_aSays,OemToAnsi( _cText2 ) )
			Aadd(_aButtons, { 1,.T.,{|o| _nOpc:= 1,o:oWnd:End()}} )
			Aadd(_aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
			FormBatch( _cCadastro, _aSays, _aButtons )

			Do Case
				Case _nOpc==1
         			OkProc()
				Case _nOpc==3
					Pergunte(_cPerg,.t.)
					Loop
			EndCase
			Exit
	
		End
       
        Exit
        
   EndIf

   Exit
   
EndDo

//Forn. selecionado na tela inicial - Ronaldo - 14/11/07
Else

   	_cTitulo :=	"Processa Arq. EDI "
   	_cText1	 :=	"Esta rotina vai processar o arquivo EDI , e atualizar o arquivo de"
   	_cText2	 :=	"Notas de Entrada, gravando os dados como pre-nota.                     "

	While .T.

		Aadd(_aSays,OemToAnsi( _cText1 ) )
		Aadd(_aSays,OemToAnsi( _cText2 ) )
		Aadd(_aButtons, { 1,.T.,{|o| _nOpc:= 1,o:oWnd:End()}} )
		Aadd(_aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
		FormBatch( _cCadastro, _aSays, _aButtons )

		Do Case
			Case _nOpc==1
         			OkProc()
			Case _nOpc==3
				Pergunte(_cPerg,.t.)
				Loop
		EndCase

		Exit
	End

Endif
/*
_cTitulo :=	"Processa Arq. EDI "
_cText1	 :=	"Esta rotina vai processar o arquivo EDI , e atualizar o arquivo de"
_cText2	 :=	"Notas de Entrada, gravando os dados como pre-nota.                     "

While .T.

	Aadd(_aSays,OemToAnsi( _cText1 ) )
	Aadd(_aSays,OemToAnsi( _cText2 ) )
	Aadd(_aButtons, { 1,.T.,{|o| _nOpc:= 1,o:oWnd:End()}} )
	Aadd(_aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
	FormBatch( _cCadastro, _aSays, _aButtons )

	Do Case
	Case _nOpc==1
         OkProc()
	Case _nOpc==3
		Pergunte(_cPerg,.t.)
		Loop
	EndCase
	Exit
	
End
*/
If !Empty(_clog)
 memowrit("c:\ErroSerie.txt",_clog)
 commit
 winexec("notepad.exe c:\ErroSerie.txt")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura area                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Restarea(_aSave)

Return

***********************************************************
Static Function OkProc()
***********************************************************

Local _cAlias    := Alias()
Local _oOk       := LoadBitmap( GetResources(), "LBTIK" )
Local _oNo       := LoadBitmap( GetResources(), "LBNO" )
Local _nOpc      := 0
Local _bOk, _bCancel

Private _cArq      := ""
Private _cDir      := ""
Private _cSufixo   := ""
Private _aArquivos := {}
Private _aFiles    := {}
                                                             
// Luiz Cesar - 21/05/2009 - Parametro para especie da Nota integrada
Private _cEspEDI := getmv("CE_EDIESP") // SPED

If _nfor = 1
   _cDir      := getmv("CE_EDICROM")  
Else   
   _cDir      := getmv("MV_DIREDI")
Endif   
                      
_cSufixo   := _cDir+"*.TXT"
_aArquivos := Directory(_cSufixo)

If len(_aArquivos)=0
  Alert("Nao existem arquivos a serem processados!!!")
  DeleteObject(_oOk)
  DeleteObject(_oNo)
  Return
EndIf

For _nI:=1 to Len(_aArquivos)

  
  // Ronald0 - 13/11/07 - removido tratamento de filais feito pelo LABERTO

  //------------------------------------------------
  // Alterado por Marion em 12/01/09 - Projeto Aruma
  //------------------------------------------------
  If ( SM0->M0_CODIGO+SM0->M0_CODFIL == '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL == '0105' ) .and. Substr(_aArquivos[_nI][1],9,2) = '03' // Ricardo Lima - 06/07/16
     Aadd(_aFiles,{.T.,_aArquivos[_nI][1]})
  //------------------------------------------------
  ElseIf Substr(_aArquivos[_nI][1],9,2) = Substr(cNumEmp,3,2) // Katia (JMJ) 30/01/2006
     Aadd(_aFiles,{.T.,_aArquivos[_nI][1]})
  Endif

Next _nI

If len(_aFiles) = 0
  Alert("Nao existem arquivos da filial a serem processados!!!")
  DeleteObject(_oOk)
  DeleteObject(_oNo)
  Return
Endif

While (.T.)

  _nOpc := 0

  DEFINE MSDIALOG _oDlgFil TITLE OemToAnsi("Arquivos a serem processados") FROM	153,5 TO 340,361 PIXEL

  @ 15, 5 LISTBOX _oUso FIELDS HEADER "","Arquivos" SIZE 170,75 ON DBLCLICK;
  (_aFiles[_oUso:nAt,1] := !_aFiles[_oUso:nAt,1],_oUso:Refresh(.f.)) OF _oDlgFil PIXEL

  _oUso:SetArray(_aFiles)
  _oUso:bLine := { || {if(_aFiles[_oUso:nAt,1],_oOk,_oNo),_aFiles[_oUso:nAt,2] }}

  _bOk     := {|| _nOpc:=1,_oDlgFil:End() }
  _bCancel := {|| _nOpc:=0,_oDlgFil:End() }
 
  ACTIVATE MSDIALOG _oDlgFil CENTERED ON INIT EnchoiceBar(_oDlgFil,_bOk,_bCancel)

  If ( _nOpc == 1 ) 
      MsAguarde( { || ProcArq() }, "Processa Arq. EDI ", "Iniciando processamento...", .T. )
      Exit
  EndIf

  Exit
   
EndDo

DeleteObject(_oOk)
DeleteObject(_oNo)

_aFiles := {}

Return

/* Funcao para ler o arquivo */

Static Function ProcArq()

Local _cBuffer   := ""
Local _nNumDoc   := 0
Local _nDocs     := ""
Local _cTipo     := "N"
Local _cUsaForm  := "N"
Local _cDoc      := ""
Local _cSerie    := ""
Local _cFornece  := ""
Local _cLoja     := ""
Local _nPos      := 0
Local _dEmissao  := ctod("")
Local _cItem     := ''
Local _cProduto  := ''
Local _nQuant    := ''
Local _nVunit    := ''
Local _nTotal    := ''
Local _nPesolq   := ''
Local _nPesoBr   := ''
Local _nVolume   := ''
Local _nSeguro   := ''
Local _nDespesa  := ''
Local _nValFre   := ''
Local _nValdesc  := ''
Local _cFil      := ''
Local _cCond     := ''
Local _dRecb     := dDatabase
Private _aErValid  := {}
Private _cTpOP     := ''
Private _aCb1      := {}
Private _aIt1      := {}
Private _aItAux    := {}

For _nA:=1 to Len(_aFiles)        

   If _aFiles[_nA,1] 
 
      _cArq    := _cDir+_aFiles[_nA,2]
      _cBuffer := ""

      MsProcTxt( "Lendo Arq. - "+_aFiles[_nA,2])
  
      If _nHandle >= 0
	     FClose(_nHandle)
      EndIf
      
      Ft_fuse( _cArq ) // Abre o arquivo
 
      If File( _cArq )
 
         While ! ft_feof() // Enquanto nao for final do arquivo

            _cBuffer := ft_freadln() // Efetua a leitura da linha
       
            If substr(_cBuffer,1,1) = '0'        // Cabecalho do arquivo
              
              _nDoc  := Substr(_cBuffer,001,01)
              ft_fskip()
              Loop
          
            ElseIf substr(_cBuffer,1,1) = '1'    // Cabecalho da Nota
       
              *-----------------*
              *Alberto - 19/09/08 * 
              *-----------------*
//              _cDoc     := Substr(_cBuffer,002,06)
              _cDoc     := "000"+substr(_cBuffer,002,06)
              *-----------------*
              _cSerie   := upper(Substr(_cBuffer,008,03))
              _cFornece := Substr(_cBuffer,011,06)
              _cLoja    := Substr(_cBuffer,017,02)
              _dEmissao := ctod(Substr(_cBuffer,019,02)+'/'+Substr(_cBuffer,021,02)+'/'+Substr(_cBuffer,023,04))
              
              //------------------------------------------------
              // Alterado por Marion em 12/01/09 - Projeto Aruma
              //------------------------------------------------
              If SM0->M0_CODIGO+SM0->M0_CODFIL == '0301'              
                 _cFil := '01'
              elseif SM0->M0_CODIGO+SM0->M0_CODFIL == '0105' // Rciardo Lima - 06/07/16
                 _cFil := '05'   
              Else
              //------------------------------------------------
                 _cFil     := Substr(_aFiles[_nA,2],9,02)   // Ronald0 - 13/11/07 - removido tratamento de filais feito pelo LABERTO
              Endif


              // Luiz Cesar - 21/05/2009 - Parametro para especie da Nota integrada

              Aadd(_aCb1, {'F1_FILIAL ', _cFil         , Nil})
	          Aadd(_aCb1, {'F1_FORMUL ', _cUsaForm     , Nil})
		      Aadd(_aCb1, {'F1_DOC    ', _cDoc         , Nil})
		      Aadd(_aCb1, {'F1_SERIE  ', _cSerie       , Nil})
		      Aadd(_aCb1, {'F1_EMISSAO', _dEmissao     , Nil})
              Aadd(_aCb1, {'F1_FORNECE', _cFornece     , Nil})
		      Aadd(_aCb1, {'F1_LOJA   ', _cLoja        , Nil})
   		      Aadd(_aCb1, {'F1_ESPECIE', _cEspEDI      , Nil}) 				         		            
			  Aadd(_aCb1, {"F1_CRWREC" , _dRecb        , Nil})

              _nNumDoc+=1
              ft_fskip()
              loop

            ElseIf substr(_cBuffer,1,1) = '2'

              While Substr(_cBuffer,1,1) = '2'  // Itens da Nota Fiscal
        
                 _cTpOP    := Substr(_cBuffer,002,02)
                 _cItem    := Substr(_cBuffer,004,04)
                 _cProduto := Substr(_cBuffer,008,15)
                 _cUM      := Substr(_cBuffer,023,02)
                 _cPedido  := Substr(_cBuffer,025,06) 
                 _cItpc    := Substr(_cBuffer,031,04)
                 _nQuant   := val(Substr(_cBuffer,035,13))
                 _nVunit   := val(Substr(_cBuffer,048,16))
                 _nTotal   := val(Substr(_cBuffer,064,14))
                 _nValICM  := val(Substr(_cBuffer,078,14))
                 _nValIPI  := val(Substr(_cBuffer,092,14))
                 _nBasICM  := val(Substr(_cBuffer,106,14))
                 _nBasIPI  := val(Substr(_cBuffer,120,14))
                 _nPesolq  := val(Substr(_cBuffer,134,11))
                 _nPesoBr  := val(Substr(_cBuffer,145,06))
                 _nVolume  := val(Substr(_cBuffer,151,08))
	              *-----------------*
    	          *Alberto - 19/09/08 * 
        	      *-----------------*
                 _nfOrigem := Substr(_cBuffer,159,06)
                 If !empty(_nfOrigem)
	                 _nfOrigem := "000"+Substr(_cBuffer,159,06)
                 Endif   
        	      *-----------------*
                 _SerOrig  := Substr(_cBuffer,165,03)
                 _ItemOrig := Substr(_cBuffer,168,04)
                 _cBobina   := Substr(_cBuffer,172,12)
                 _nSeguro  := val(Substr(_cBuffer,184,16))
                 _nDespesa := val(Substr(_cBuffer,200,16))
                 _nValFre  := val(Substr(_cBuffer,216,14))
                 _nValdesc := val(Substr(_cBuffer,230,12))
  
                 DbSelectArea("SFM")
                 DbSetOrder(1)
                 If DbSeek(xFilial("SFM")+_cTpOP)
                 
                   
                    If      SFM->FM_FORNECE+FM_LOJAFOR <> _cFornece+_cLoja
                            aadd(_aErValid, 'Fornecedor '+_cFornece+_cLoja+' não cadastrado no tipo de operação (Tes Inteligente - SFM)'+chr(13)+chr(10))
                    ElseIf  SFM->FM_PRODUTO <> _cProduto  .and. _nFor = 2
                            aadd(_aErValid, 'Produto '+_cProduto+' não cadastrado no tipo de operação (Tes Inteligente - SFM)'+chr(13)+chr(10))                  
                    Endif    
                    
                    If _nFor = 2
                    
                       If SFM->FM_CPGTO <> '00 '   
    
                          aadd(_aCb1, {'F1_COND   ',SFM->FM_CPGTO         , Nil}) 
                          aadd(_aCb1, {'F1_TIPO   ',SFM->FM_TPNF          , Nil})
                       Endif                        
                       
                     Endif   
                    
                 Endif   
          
                 DbSelectArea("SB1")
                 DbSetOrder(1)    
                 If Dbseek(xFilial("SB1")+_cProduto)
                  
                    If SB1->B1_UM <> _cUM
                       aadd(_aErValid, 'Unidade de Medida '+_cUM+' não é a mesma do padrao do produto (SB1)'+chr(13)+chr(10))                                    
                    Endif
                     
                 Endif
             
                 aadd(_aIt1, {})        
         		 aadd(_aIt1[len(_aIt1)],  {'D1_FILIAL' , _cFil         , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_DOC'    , _cDoc         , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_SERIE'  , _cSerie       , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_FORNECE', _cFornece     , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_LOJA'   , _cLoja        , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_UM'     , _cUM          , NIL})
   			     aadd(_aIt1[len(_aIt1)],  {'D1_ITEM'   , _cItem        , NIL})				              
                 aadd(_aIt1[len(_aIt1)],  {'D1_LOCAL'    ,SB1->B1_LOCPAD  , NIL})   			     
                 aadd(_aIt1[len(_aIt1)],  {'D1_COD'    , _cProduto     , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_CDESCRI', SB1->B1_DESC  , NIL})
                 
                 If SFM->FM_TPNF <> 'C'
                    aadd(_aIt1[len(_aIt1)],  {'D1_QUANT'  , _nQuant       , NIL})
                 Endif   
                 
                 aadd(_aIt1[len(_aIt1)],  {'D1_VUNIT'  , _nVUnit       , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_TOTAL'  , _nTotal       , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_ORIGLAN', 'AR'          , NIL})

/* Luiz Cesar  - 13/11/08  -  Acrescentada chave Filial + Pedido no Array _aIt1 para validar o pedido,    
            a correcao do conteudo e' feita posteriormente no ponto de entrada MT140LOK.      */

                 //------------------------------------------------
                 // Alterado por Marion em 12/01/09 - Projeto Aruma
                 //------------------------------------------------
                 If SM0->M0_CODIGO+SM0->M0_CODFIL == '0301' .OR. SM0->M0_CODIGO+SM0->M0_CODFIL == '0105' // Ricardo Lima - 06/07/16              
                    aadd(_aIt1[len(_aIt1)],  {'D1_PEDIDO' , SPACE(06) ,NIL})
                    aadd(_aIt1[len(_aIt1)],  {'D1_ITEMPC' , SPACE(04) ,NIL})
  	             Else
                 //------------------------------------------------
                    if !empty(_cpedido)                                                                
                //       aadd(_aIt1[len(_aIt1)],  {'D1_PEDIDO' , xfilial("SD1")+_cPedido       ,NIL})
                //       aadd(_aIt1[len(_aIt1)],  {'D1_ITEMPC' , xfilial("SD1")+_cPedido+_cItPC,NIL})
                       aadd(_aIt1[len(_aIt1)],  {'D1_PEDIDO' , xfilial("SC7")+_cPedido       ,NIL})  //Alterado andreia 05/09/2009
                       aadd(_aIt1[len(_aIt1)],  {'D1_ITEMPC' , xfilial("SC7")+_cPedido+_cItPC,NIL}) //Alterado andreia 05/09/2009
  	                else
 // Luiz Cesar - 26/11/08 - pedido em branco nao efetua pesquisa
		               aadd(_aIt1[len(_aIt1)],  {'D1_PEDIDO' , _cPedido   ,NIL})
		               aadd(_aIt1[len(_aIt1)],  {'D1_ITEMPC' , _cItPC     ,NIL})
		            endif                                                  
                 Endif                

//		         aadd(_aIt1[len(_aIt1)],  {'D1_BOBINA' , _cBobina      , NIL})
		         aadd(_aIt1[len(_aIt1)],  {'D1_VALDESC', _nValDesc     , NIL}) 
		         aadd(_aIt1[len(_aIt1)],  {'D1_SEGURO',  _nSeguro      , NIL})
        		 aadd(_aIt1[len(_aIt1)],  {'D1_VALFRE',  _nValFre      , NIL})
		         aadd(_aIt1[len(_aIt1)],  {'D1_DESPESA', _nDespesa     , NIL})
		         aadd(_aIt1[len(_aIt1)],  {'D1_EMISSAO', _dEmissao     , Nil}) 
		         aadd(_aIt1[len(_aIt1)],  {'D1_DTDIGIT', _dEmissao     , Nil}) 		         
                 aadd(_aIt1[len(_aIt1)],  {'D1_TIPO'    , 'N'          , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_OPER2'   ,_cTpop       , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_EDIBICM'   ,_nBasICM   , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_EDIVIPI'   ,_nBasIPI   , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_EDIVICM'   ,_nVALICM   , NIL})
                 aadd(_aIt1[len(_aIt1)],  {'D1_EDIBIPI'   ,_nVALICM   , NIL})                                                   
                 aadd(_aIt1[len(_aIt1)],  {'D1_CRWRESP'   ,_cPedido+_cItPC  , NIL})                                                   
                 
    		     
                 If ! Empty(_nfOrigem+_SerOrig+_ItemOrig)
                 
                  *--------------------------------------------------------------------------------------------*
				  * Autor : Katia (JMJ) Tratamento 04 caracteres para os itens da nota fical original - Cromos 29/11/2006 *
                  *--------------------------------------------------------------------------------------------*
                 
                  *--------------------------
                  * Alberto - 20/08/07
                  *--------------------------
//                  If SFM->FM_TPNF = 'N' .and. _nFor = '2'
                    If SFM->FM_TPNF = 'N' .and. _nFor = 2
                  *--------------------------

                       DbSelectArea("SD2")
                       DbSetOrder(3)
                       If ! DbSeek(_cFil+_nfOrigem+_SerOrig+_cFornece+_cLoja+_cProduto+Substr(_ItemOrig,3,2)) // Katia 01/2006
						   *-----------------------------------------------------------------------------------*
						   * Alberto - 19/09/08                                                                          * 
						   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
						   *-----------------------------------------------------------------------------------*
	                       If ! DbSeek(_cFil+SUBSTR(_nfOrigem,4,6)+space(3)+_SerOrig+_cFornece+_cLoja+_cProduto+Substr(_ItemOrig,3,2)) 

	                          DbSelectArea("SD1")
    	                      DbSetOrder(1)
        	                  If ! DbSeek(_cFil+_nfOrigem+_SerOrig+_cFornece+_cLoja) // Katia 12/2005
								   *-----------------------------------------------------------------------------------*
								   * Alberto - 19/09/08                                                                          * 
								   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
								   *-----------------------------------------------------------------------------------*
	        	                  If ! DbSeek(_cFil+substr(_nfOrigem,4,6)+space(3)+_SerOrig+_cFornece+_cLoja) 
    	        	                 aadd(_aErValid, 'Nota Fiscal de Origem '+_nfOrigem+_SerOrig+_ItemOrig+' inexistente, ou item incorreto, por favor verificar ! '+chr(13)+chr(10))                       
                                  Endif
                	          Endif   
                           Else
                              //Se encontrou a nf original com 6 digitos
                              _nfOrigem:=SUBSTR(_nfOrigem,4,6)+space(3) 
                           Endif
                       Endif
                       
                    *--------------------------
	                * Alberto - 20/08/07
                    *--------------------------
//                    ElseIf SFM->FM_TPNF = 'C' .or. (SFM->FM_TPNF = 'N' .AND. _nfor = '1')
                    ElseIf SFM->FM_TPNF = 'C' .or. (SFM->FM_TPNF = 'N' .AND. _nfor = 1)
                    *--------------------------
                    
                       DbSelectArea("SD1")
                       DbSetOrder(1)
                       If ! DbSeek(_cFil+_nfOrigem+_SerOrig+_cFornece+_cLoja+_cProduto+_ItemOrig) // Katia 12/2005
						   *-----------------------------------------------------------------------------------*
						   * Alberto - 19/09/08                                                                          * 
						   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
						   *-----------------------------------------------------------------------------------*
	                       If ! DbSeek(_cFil+substr(_nfOrigem,4,6)+space(3)+_SerOrig+_cFornece+_cLoja+_cProduto+_ItemOrig) // Katia 12/2005
    	                      aadd(_aErValid, 'Nota Fiscal de Origem Complemento de Precos'+_nfOrigem+_SerOrig+_ItemOrig+' inexistente, ou item incorreto, por favor verificar ! '+chr(13)+chr(10))                       
                           Else
                              //Se encontrou a nf original com 6 digitos
                              _nfOrigem:=SUBSTR(_nfOrigem,4,6)+space(3) 
                           Endif 
                       Endif
                       
                    Endif      
                  *----------------------------------------------------------------------------------*
                    
                    aadd(_aItAux, {})        
                    aadd(_aItAux[len(_aItAux)],  {'D1_FILIAL' , _cFil         , NIL})
                    aadd(_aItAux[len(_aItAux)],  {'D1_DOC'    , _cDoc         , NIL})
                    aadd(_aItAux[len(_aItAux)],  {'D1_SERIE'  , _cSerie       , NIL})
                    aadd(_aItAux[len(_aItAux)],  {'D1_FORNECE', _cFornece     , NIL})
                    aadd(_aItAux[len(_aItAux)],  {'D1_LOJA'   , _cLoja        , NIL})
                    aadd(_aItAux[len(_aItAux)],  {'D1_COD'    , _cProduto     , NIL})
                    aadd(_aItAux[len(_aItAux)],  {'D1_NFORI',   _nfOrigem     , NIL})
                    aadd(_aItAux[len(_aItAux)],  {'D1_SERIORI', _SerOrig      , NIL}) 
                    aadd(_aItAux[len(_aItAux)],  {'D1_ITEMORI', _ItemOrig     , NIL})   
                    aadd(_aItAux[len(_aItAux)],  {'D1_ITEM'    , _cItem       , NIL})                    
                    
                 Endif   
     	          
                 aadd(_aIt1[len(_aIt1)],  {"AUTDELETA" , "N"           , NIL})   
    	         
    	         _nNumDoc+=1
                              
	              ft_fskip()        
                  _cBuffer := ft_freadln()
                  
               Enddo
              
              If ! Empty( _aErValid )
              
 	            _aCb1 := {}
				_aIt1 := {}

              Else
   
                u_gPreNota()                   
   
              EndIf
            
            Else    
         
               Exit
            
            EndIf
	           
          EndDo
    
          ft_fuse()
          
      Else   
      
         MsgBox('Erro na abertura do arquivo texto ('+_cArq+')')
         
      EndIf

   EndIf 

Next 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo texto                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If _nHandle >= 0
	FClose(_nHandle)
EndIf

If ! Empty ( _aErValid )

    If _nFor = 1                                                           
       	_cArq := 'C:\CROMOERROS\'+"CROMOS"+StrTran(Time(), ":", "" ) + ".LOG"
    Else   	
     	_cArq := 'C:\NOVELERROS\'+"NOVELIS"+StrTran(Time(), ":", "" ) + ".LOG"
    Endif 	
    
  	_nHdl := fCreate(_cArq)
             	
	If _nHdl < 0
       MsgInfo("Não foi possível criar o arquivo de log de Erros "+_cArq+". Erro: " + AllTrim(Str(fError())) )
   	Else
       For nI := 1 to Len( _aErValid )
    	   fWrite(_nHdl, _aErValid[nI], Len(_aErValid[ni]))
       Next nI
       fClose(_nHdl)
       MsgInfo("Ocorreram alguns erros no processamento do EDI. Veja o arquivo de LOG " + _cArq + ". ")
    EndIf

Endif

If lMsErroAuto
   MostraErro()
   Return .F.
Endif		

//Renomeia os arquivos que foram processados

For nA:=1 to Len(_aFiles)
   If _aFiles[nA,1]      
     _cArqRem := (Substr(_aFiles[nA,2],1,at(".",_aFiles[nA,2]))+"PRC")  
     If File(_cDir+_aFiles[nA,2])
	   If File(_cDir+_cArqRem)
		 Delete File (_cDir+_cArqRem)
	   Endif	 
		 TtsRename(Alltrim(_cDir)+Alltrim(_aFiles[nA,2]),Alltrim(_cDir)+Alltrim(_cArqRem))

     EndIf
   EndIf
Next nA

Return

/* Funcao para gravar a Pre-nota */

User Function GPreNota()

// LUIZ CESAR - 01/12/2008 - Desconsiderar estas variaveis
//PRIVATE _CXPEDIDO := _cPedido 
//PRIVATE _CXITPED  := _cITPC

lMsErroAuto := .F.

*------------------*
* Alberto - 17/09/08 *
*------------------*
SC7->(DbSetOrder(14))   
SC7->(Dbseek(xfilial("SC7")+_cPedido+_cITPC))
*------------------*

DbSelectArea("SF1")
DbSetOrder(1)   
DbGotop()
If ! DbSeek(xFilial("SF1")+_aCb1[3,2]+_aCb1[4,2]+_aCb1[6,2]+_aCb1[7,2]) // Katia (JMJ)- 05/01/2006
  
   *-----------------------------------------------------------------------------------*
   * Alberto - 19/09/08                                                                          * 
   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
   *-----------------------------------------------------------------------------------*
   If ! DbSeek(xFilial("SF1")+SUBSTR(_aCb1[3,2],4,6)+space(3)+_aCb1[4,2]+_aCb1[6,2]+_aCb1[7,2]) 
	   MSExecAuto({|x,y,z| Mata140(x,y)},Tirazer(_aCb1), Tirazer(_aIt1,.t.)) //Inclusao
   Else
	   aadd(_aErValid, 'Nota Fiscal de Saida'+_aCb1[3,2]+_aCb1[4,2]+' já esta digitada, por favor verificar ! '+chr(13)+chr(10))                          
   Endif   
Else
   aadd(_aErValid, 'Nota Fiscal de Saida'+_aCb1[3,2]+_aCb1[4,2]+' já esta digitada, por favor verificar ! '+chr(13)+chr(10))                          
Endif

// Necessário efetuar grava~ção dos campos pois a MsExecAuto() nao efetuou a gravacao de campos de usuario.

DbSelectArea("SF1")
DbSetOrder(1)   
DbGotop()
If DbSeek(xFilial("SF1")+_aCb1[3,2]+_aCb1[4,2]+_aCb1[6,2]+_aCb1[7,2])

   If _nFor = 2
   
      If Reclock("SF1",.f.)
         F1_COND    := _aCb1[10,2]
         F1_CRWREC  := _aCb1[9,2]
         MsUnlock()
      Endif 
      
   Endif   
      
Endif

If len(_aItAux) > 0

   For _aIt:=1 to len(_aItAux)
      DbSelectArea("SD1")
      DbSetOrder(1)
      If DbSeek(_aItAux[_aIt,1,2]+_aItAux[_aIt,2,2]+_aItAux[_aIt,3,2]+_aItAux[_aIt,4,2]+_aItAux[_aIt,5,2]+_aItAux[_aIt,6,2]+_aItAux[_aIt,10,2])
         If RecLock("SD1",.f.)
            D1_NFORI   :=  _aItAux[_aIt,7,2]
            D1_SERIORI :=  _aItAux[_aIt,8,2]
            D1_ITEMORI :=  _aItAux[_aIt,9,2]
            MsUnlock()
         Endif
      Endif   
   Next
   
Endif

_aCb1 := {}
_aIt1 := {}

Return .T.

/* Funcao utilizada, para retirar do array, os campos com preenchimento igual a zero,
 ou branco, necessaria para a MsExecAuto */

Static Function TiraZer(_aVetor,_lItem)

Local x := 0

Local _aVetor2 := {}

If empty(_lItem)

   For  x := 1 to len(_aVetor)

        if !Empty(_avetor[x,2]) .and. !("_FILIAL"$_avetor[x,1])
            aadd(_aVetor2,_aVetor[x])
        end

   Next

else

   For  x := 1 to len(_aVetor)

       aadd(_aVetor2,TiraZer(_aVetor[x]))

    Next

endif

return _aVetor2

 

