#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"  

/*/  
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||ณณ|||||
|| FUNวรO....: ALUFAT27 | AUTOR.: Luiz Cesar                   |DATA.: 08/03/08       ||
||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||ณณ||||||||||||||||
|| DESCRIวรO.: Estorno de Devolucao HFI                                               ||
||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||ณณ||||||||||||||||||||
||                            ูLTIMAS ALTERAวีES                                      ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||ณณ|||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIวรO     v                      ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||ณณ|||||||||||||||||||||||||
||22/09/09||Luiz Cesar  || Correcao retorno de etiquetas                              ||
||||||||||||||||||||||||||||||||||||||||||||||||||||||ณ|||ณ|||||||||||||||||||||||||||||
||31/05/12ณณ Felipe     ณณ Projeto Protheus 11 - Substituicao do SetOrder por NickName||
||13/11/15ณณ Alex Borgesณณ Chamado 335389. Corre็ใo do estorno de mov. interno.       ||
||10/07/17ณณ Alex Borgesณณ Chamado 362811. Ajuste de Layout Protheus 12               ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||ณณ|||||||||||||||||||||||||||||||
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
/*/


User function ALUFAT27()

Local _oDlg
Private _lTemRet:=.f.
Private _lTemSuc:=.f.
Private _lInverte	:= .F.
Private _cArqTrb3  := CriaTrab(NIL,.F.)

Private _cArq  := CriaTrab(NIL,.F.)
Private _nOpca	  := 0
Private _aButton   := {}
Private nUsado	  := 0
Private _cMarca    := Getmark()
Private _nItens:=0
Private _aCores := {{'PB5_STATUS = "D"', 'BR_VERDE' }}
Private _cPerg     := "ALUFAT27PG"

aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

Private _acampos	:= {	 {"PB5_OK"        ,"C",02,0 },;
{"PB5_FILIAL" ,"C",02,0 },;
{"PB5_STATUS" ,"C",01,0 },;
{"PB5_CODONS" ,"C",08,0 },;
{"PB5_CODETI" ,"C",06,0 },;
{"PB5_NFRETS"  ,"C",09,0 },;
{"PB5_SRRETS" ,"C",03,0 }}

Private _acampos2 := {	 {"PB5_OK",,"Ok",""},;
{"PB5_CODONS" ,,"On Site","@X",""},;
{"PB5_NFRETS"  ,,"Nf Ret.Suc.","@X",""},;
{"PB5_SRRETS" ,,"Ser.Ret.Suc.","@X",""}}

VldPerg()

if !pergunte(_cPerg,.T.)
   Return
endif

_cNotai  := MV_PAR01
_cNotaf  := MV_PAR02
_cCodons := MV_PAR03

While .t.
  CrwFFil3()
  define msDialog _oDlg title 'Estorno' from 00,00 to 480,1000 pixel


  _cChave  := "PB5_CODONS+PB5_NFRETS+PB5_SRRETS"
  dbcreate(_cArqTrb3,_aCampos)
  dbUseArea(.T.,,_cArqTrb3,"TFAT",.F.,.F.)

  IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PB5->(dbgotop())
  while PB5->(!eof())
    DbSelectArea("TFAT")
    
    IF !Empty(PB5->PB5_NFRETS) .and. !TFAT->(dbseek(PB5->PB5_CODONS+PB5->PB5_NFRETS+PB5->PB5_SRRETS)) .and. PB5->PB5_STATUS='D'

       IF TFAT->(RecLock("TFAT",.T.))
	      TFAT->PB5_STATUS := PB5->PB5_STATUS
	      TFAT->PB5_CODONS := PB5->PB5_CODONS
	      TFAT->PB5_CODETI := PB5->PB5_CODETI
	      TFAT->PB5_NFRETS := PB5->PB5_NFRETS
	      TFAT->PB5_SRRETS := PB5->PB5_SRRETS

	      TFAT->(MsUnlock())
	   Endif
	
	ENDIF

    DbSelectArea("PB5")
	PB5->(dbskip())
	
  Enddo
  TFAT->(DbGotop())
  _oMark:=MsSelect():New("TFAT","PB5_OK","",_aCampos2,_lInverte,@_cMarca,{035, 005, 200, 498},,,,,_aCores)
  _oMark:bMark:= {|| FECHMark(_cMarca)}
  _oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT", _oMark, _cMarca,"PB5_OK")}
  _oMark:oBrowse:lhasMark = .T.
  _oMark:oBrowse:lCanAllmark := .F.

 _nOpca    := 0

 ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca:=2, _oDlg:End())},,_aButton)

 If _nOpca == 1 // Se confirmado o processamento
   If _nItens<>0  
   U_fAltdBase(.t.)
   Processa({|| _fCRWPROC3()},"Aguarde ...")
   U_fAltdBase(.f.)
   _nItens:=0
   Endif

 EndIf

 If SELECT("TFAT")<>0
	TFAT->(dbclosearea())
 EndIf
 If _nOpca == 2 // Saida
    Exit
 EndIf

End

dbSelectArea("PB5")
RetIndex("PB5")
dbSetOrder(1)
Ferase(_cArqTrb3+OrdBagExt())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fCRWPROC3บAutor  ณAntonio Domingos    บ Data ณ  08/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento de Criacao de tabela de trabalho             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fCRWPROC3()

// Alex Borges - 13/11/15 -  Chamado 335389
// Organiza็ใo de tabula็ใo

TFAT->(DbGotop())
While TFAT->(!Eof())
	If !Empty(TFAT->PB5_OK)

    	Begin transaction          

        	// Luiz Cesar - 30/09/08 - Revisao busca Nota fiscal verifica tamanho campos
          	//eNEDepf(TFAT->PB5_NFRETS,TFAT->PB5_SRRETS,Substr(TFAT->PB5_CODONS,1,6),SubStr(TFAT->PB5_CODONS,7,2)) // Alex Borges - 13/11/15 -  Chamado 335389
          	If eNEDepf(TFAT->PB5_NFRETS,TFAT->PB5_SRRETS,Substr(TFAT->PB5_CODONS,1,6),SubStr(TFAT->PB5_CODONS,7,2))

				// Luiz Cesar - 22/09/09 - Correcao retorno etiquetas
	        	//MQUERYPB5() // Alex Borges - 13/11/15 -  Chamado 335389
        		MsAguarde({|| MQUERYPB5() },"Aguarde","Selecionando registros...")  
	             
	          	While !TALFAT27->(eof())
	
	            	PB5->(dbsetorder(1))
	             	PB5->(dbseek(xFilial("PB5")+TALFAT27->PB5_CODONS+TALFAT27->PB5_CODETI))
	                   
	             	if PB5->(Reclock("PB5",.F.))
	                	PB5->PB5_NFRETS := " "
	                	PB5->PB5_SRRETS := " "
	                	PB5->PB5_STATUS := "H"
	                	PB5->(MsUnlock())
	             	Endif  
	             
	             	if PBF->(Reclock("PBF",.T.))
	                	PBF->PBF_FILIAL := PB5->PB5_FILIAL
	                	PBF->PBF_CODONS := PB5->PB5_CODONS
	                	PBF->PBF_CODETI := PB5->PB5_CODETI
	                	PBF->PBF_CODPRO := PB5->PB5_CODPRO
	                	PBF->PBF_QUANT  := PB5->PB5_QTDHFI
	                	PBF->PBF_TIPOMV := "HFI"
	                	PBF->PBF_PROC   := PB5->PB5_PRCDEV
	                	PBF->PBF_NFORI  := PB5->PB5_NFORI
	                	PBF->PBF_SERORI := PB5->PB5_SERORI
	                	PBF->PBF_IDENTB := PB5->PB5_IDENTB
	                	PBF->PBF_QTDHFI := PB5->PB5_QTDHFI
	                	PBF->(MsUnlock())
	             	endif                 
	             	TALFAT27->(dbskip())
	          	End                                           
	             
			Else
            	DisarmTransaction()
			EndIf
		
		End transaction

    Endif 
    TFAT->(DbSkip())

  End

Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ RCrwEFil ณ Autor ณ Antonio Domingos      ณ Data ณ 01/07/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Inverter a marca para todos regitros marcados/desmarcados. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ bAllMark:={|| RdMarkAll(cAlias, oMark, cMarca, cCpoMark)}  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ณฑฑ
ฑฑณ          ณ oMark  := Objeto RDMarkBrowse.                             ณฑฑ
ฑฑณ          ณ cMarca := cMarca ( cMarca:=GetMark() ).                    ณฑฑ
ฑฑณ          ณ cCpoMark := Campo de controle ex: E1_OK.                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ oMark:oBrowse:bAllMark                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Crown                                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CrwFFil3()
Local _cFilter1
DbSelectArea("PBA")
DbSetOrder(1)
dbSelectArea("PB5")
_cFilter1 := ' !Empty(PB5_NFRETS)  .and. PB5_FILIAL==xFilial("PB5") .and. '
_cFilter1 += 'PB5_NFRETS >="'+_cNotai+'" .and. PB5_NFRETS <="'+_cNotaf+'" .AND. '
_cFilter1 += 'PB5_CODONS="' + _ccodons+'" '


dbSelectarea("PB5")
Retindex("PB5")
_cArq	  := CriaTrab(NIL,.f.)
_cKey     := IndexKey()
_nIndex   :=  RetIndex("PB5")
IndRegua("PB5",_cArq,_cKey,,_cFilter1,"Selecionando Registros...")
_nIndex  := RetIndex("PB5")
DbSetOrder(_nIndex+1)
DbGotop()
DlgRefresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFECHMark  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca ou desmarca as FECHuetas de selecao                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FECHMark(_cMarca)
    
// Desmarca o registro ja marcado

If !Empty(TFAT->PB5_OK)
   _lMarcart:=.f.
   _nItens++
    IsMark("PB5_OK",_cMarca,_lInverte)   
Else
   _lMarcart:=.t.
   _nItens--
Endif
Return( .F. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fLegFech บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legendas do Processo                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fLegFech()

BrwLegenda("Estorno","legenda",{{"BR_VERDE","SUCATA"}})
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTela   บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a tela toda na Transferencia de FECHueta            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function VldTela()
local _lRet := .T.


If  _nItens<=0
	MsgStop("Nใo hแ itens marcados!!","ATENวรO!!!")
	_lRet:=.f.
EndIf
If _lRet
		If MsgYesNo("CONFIRMA ?","AVISO")
		ELSE
        _lRet:=.F.
		ENDIF

Endif
return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณENEDEPF   บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Nota de Entrada                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function eNEDepf(_cNota,_cSerie,_cFornec,_cLoja)

// Nota de entrada
Local _aCab  :={}
Local _aItens:={}
lMsErroAuto := .f.
lMsHelpAuto := .t.
lRet        := .T. // Alex Borges - 13/11/15 -  Chamado 335389

DbSelectArea("SF1")
DbSetOrder(1)
If DbSeek(xFilial("SF1")+_cNota+_cSerie+_cFornec+_cLoja)

/* Luiz Cesar - 14/08/2008 - Geracao de movimentos no SD3 e SDB
*/

	//Estor_Internos() // Alex Borges - 13/11/15 -  Chamado 335389
 	
 	//Corre็ใo de tabula็ใo // Alex Borges - 13/11/15 -  Chamado 335389

	If Estor_Internos()

		_aCab := {	{"F1_TIPO"		,SF1->F1_TIPO			,NIL},;
	 				{"F1_FORMUL"	,SF1->F1_FORMUL		 	,NIL},;
					{"F1_DOC"		,SF1->F1_DOC 			,NIL},;
					{"F1_SERIE"		,SF1->F1_SERIE			,NIL},;
					{"F1_FORNECE"	,SF1->F1_FORNECE   		,NIL},;
					{"F1_LOJA"	    ,SF1->F1_LOJA     		,NIL}}
		DbSelectArea("SD1")
	 	DbSetOrder(1)
	   	If DbSeek(xFilial("SD1")+_cNota+_cSerie+_cFornec+_cLoja)
	    	While !Eof() .and. SD1->D1_FILIAL = xFilial("SD1") .and. ;
	     			SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA=SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
					
					_aItens :={{ {"D1_COD"	    ,SD1->D1_COD	 ,NIL},;
			 					 {"D1_PEDIDO"   ,SD1->D1_PEDIDO	 ,NIL},;
								 {"D1_ITEMPC"   ,SD1->D1_ITEMPC	 ,NIL},;
					        	 {"D1_LOCAL"	,SD1->D1_LOCAL	 ,NIL},;
								 {"D1_UM"		,SD1->D1_UM      ,NIL},;
					   			 {"D1_QUANT"	,SD1->D1_QUANT 	 ,NIL},;
					   			 {"D1_VUNIT"	,SD1->D1_VUNIT 	 ,NIL},;
					   			 {"D1_TOTAL"	,SD1->D1_TOTAL	 ,NIL}}}
					//DbSkip() // Alex Borges - 13/11/15 -  Chamado 335389
					SD1->(DbSkip())
			End			
	   	Endif
	   	lMsErroAuto := .f.
	   	MSExecAuto({|x,y,z| MATA103(x,y,z)},_aCab,_aItens,5,,) 
	   	If lMsErroAuto
	   		lRet := .F. // Alex Borges - 13/11/15 -  Chamado 335389
	    	MostraErro()
		  	DisarmTransaction()
		  	BREAK
		  	//Return // Alex Borges - 13/11/15 -  Chamado 335389
		  	Return lRet
	   	Endif
	EndIf
Else
	Alert("Nota inexistente!!"+_cNota+_cSerie)
	lRet := .F. // Alex Borges - 13/11/15 -  Chamado 335389
	DisarmTransaction()
	BREAK
	Return lRet
Endif		

Return lRet    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณVldPerg    ณ Autor ณLuiz Cesar             ณ Data ณ 12/01/2007 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณInclui Perguntas no SX1                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNenhum                                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ.T.                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ                                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VldPerg()

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)

_aRegs := {}
//
AADD(_aRegs,{_cPerg,"01","Nota de"             ,"","","mv_ch1","C",09,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"02","Nota ate"            ,"","","mv_ch2","C",09,0,0,"G","","mv_par02",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"03","Codigo Onsite"       ,"","","mv_ch3","C",08,0,0,"G","","mv_par03",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg+_aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEstor_Internos  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Estorno de Movimentos Internos                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function Estor_Internos()

Local _aMata := {}
Local _cOrigem := ""                                     
Local _nTam :=0
Local _nTam1:=0
Local _nDif :=0
Local _cLocDFec := ""

SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+TFAT->PB5_CODONS))
   
// Luiz Cesar - 21/09/2009 - Carrega local padrao
_cLocDFec :=  SA1->A1_DEPFECH

SD1->(dbsetorder(3))
SD1->(dbseek(xfilial("SD1")+dtos(SF1->F1_EMISSAO)+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))

While !SD1->(eof())  .and. SD1->D1_DOC=SF1->F1_DOC .and. SD1->D1_SERIE=SF1->F1_SERIE ;
                      .and. SD1->D1_FORNECE=SF1->F1_FORNECE .and. SD1->D1_LOJA=SF1->F1_LOJA ;
                      .and. SD1->D1_EMISSAO=SF1->F1_EMISSAO

	SB1->(dbsetorder(1))
    SB1->(DbSeek(xFilial("SB1")+SD1->D1_COD))
                  
	IF SB1->B1_LOCALIZ == "S"
       
    	_nTam    := Len(SD3->D3_ORIGEM)       
        _cOrigem := XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM  
                                    
        _nTam1 := len(Alltrim(_cOrigem))
        _nDif  := _nTam - _nTam1
                 
		//Luiz Cesar - 21/09/2009 - Carrega local padrao
		
 		//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
        //SD3->(dbsetorder(15))
		SD3->(dbOrderNickName("D3ORIGEM"))         
        //SD3->(dbseek(xfilial("SD3")+_cOrigem+space(_nDif)+SD1->D1_COD+_cLocDFec+DTOS(SD1->D1_EMISSAO) )) // Alex Borges - 13/11/15 -  Chamado 335389
        If SD3->(dbseek(xfilial("SD3")+_cOrigem+space(_nDif)+SD1->D1_COD+_cLocDFec+DTOS(SD1->D1_EMISSAO) ))
	        If SD3->D3_ESTORNO <> "S"
	        	
	        	/*_aMata  :={{"D3_FILIAL"  ,xFilial("SD3"),NIL},;
		                   {"D3_DOC"     ,SD3->D3_DOC , NIL},;
		                   {"D3_COD"     ,SD3->D3_COD , NIL},;
		                   {"INDEX",2,NIL}}*/ // Alex Borges - 13/11/15 -  Chamado 335389
		                   
	        	_aMata  :={{"D3_FILIAL"  ,xFilial("SD3") ,NIL},;
		                   {"D3_DOC"     ,SD3->D3_DOC    , NIL},;
		                   {"D3_COD"     ,SD3->D3_COD    , NIL},;
		                   {"D3_NUMSEQ"  ,SD3->D3_NUMSEQ , NIL},;
		                   {"INDEX",2,NIL}}		       
		
		        lMsErroAuto := .F.
		        lMSHelpAuto := .T.
			
		        MSExecAuto({|x,y|MATA240(x,y)},_aMata, 5)
		
		        If lMsErroAuto
		   	    	MostraErro()
			        DisarmTransaction() // Alex Borges - 13/11/15 -  Chamado 335389
			        Return .F.
		        EndIf
		
		        /*If lMSErroAuto
			    	Return (.F.)
		      	EndIf*/// Alex Borges - 13/11/15 -  Chamado 335389
			
	 		EndIf      
	 	Else
	 		MsAlert("Nใo localizou o movimento interno na tabela SD3 com a origem '"+_cOrigem+"'.") // Alex Borges - 13/11/15 -  Chamado 335389
	 		DisarmTransaction() 
	        Return .F.
	 	EndIf
    EndIf
    SD1->(dbskip())         
End
                 
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑออฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณMQueryPB5 บAutor  ณLuiz Cesar          บ Data ณ  22/09/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta query do Arquivo PB5                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MQueryPB5()

Local _cQuery := " "

If SELECT("TALFAT27") <> 0
	TALFAT27->(dbCloseArea())
EndIf
                                                                                                              
_cQuery := " SELECT * FROM " + RETSQLNAME("PB5")
_cQuery += " WHERE PB5_FILIAL='"+xFilial("PB5")+ "' "
_cQuery += " AND PB5_NFRETS='"+TFAT->PB5_NFRETS+"' "
_cQuery += " AND PB5_SRRETS='"+TFAT->PB5_SRRETS+"' "
_cQuery += " AND D_E_L_E_T_<>'*' "

memowrite("ALUFAT27.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TALFAT27", .F.)                  

Return