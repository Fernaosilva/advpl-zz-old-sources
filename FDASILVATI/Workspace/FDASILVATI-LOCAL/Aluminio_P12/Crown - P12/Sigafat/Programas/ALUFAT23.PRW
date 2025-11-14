#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"  
/*/  
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: ALUFAT23  | AUTOR.: Valdir Faria                |DATA.: 05/03/08  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Estorna Preparacao de Devolucao                                   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||28/02/18||Alex Borges ||Chamado 382611. Protheus 12. Ajuste de Tela            ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

User function ALUFAT23()

Local oDlg
Private _lTemRet:=.f.
Private _lTemSuc:=.f.
Private lInverte	:= .F.
Private cArqTrb3  := CriaTrab(NIL,.F.)


Private cArq  := CriaTrab(NIL,.F.)
Private _nOpca	  := 0
Private _aButton   := {}
Private nUsado	  := 0
Private _cMarca    := Getmark()
Private _nItens:=0
Private aSize  	  := MsAdvSize(,.F.,400)
Private aObjects  := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo     := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj   := MsObjSize( aInfo, aObjects, .T. )
Private _aCores := {{'PBF_TIPOMV = "SUC"', 'BR_AMARELO' }}  
Private cMarca	 := GetMark()

		aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

Private _acampos	:= {	 {"PBF_OK"        ,"C",02,0 },;
{"PBF_FILIAL" ,"C",02,0 },;
{"PBF_TIPOMV" ,"C",03,0 },;
{"PBF_CODONS" ,"C",08,0 },;
{"PBF_PROC" ,"C",6,0 }}

Private _acampos2 := {	 {"PBF_OK",,"Ok",""},;
{"PBF_CODONS" ,,"On Site","@X",""},;
{"PBF_TIPOMV" ,,"Tipo Mov","@X",""},;
{"PBF_PROC"   ,,"Processo","@X",""}}

While .t.
  CrwFFil()
  define msDialog oDlg title 'Estorna Sucata' from 00,00 to 480,980 pixel


  _cChave  := "PBF_CODONS+PBF_PROC+PBF_TIPOMV""
  dbcreate(cArqTrb3,_aCampos)
  dbUseArea(.T.,,cArqTrb3,"TFAT",.F.,.F.)

  IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PBF->(dbsetorder(1))
  PBF->(dbgotop())
  
  while PBF->(!eof())
    DbSelectArea("TFAT")
    
    IF !TFAT->(dbseek(PBF->PBF_CODONS+PBF->PBF_PROC)) .AND. TFAT->(RecLock("TFAT",.T.))

	   TFAT->PBF_CODONS := PBF->PBF_CODONS
	   TFAT->PBF_PROC   := PBF->PBF_PROC
	   TFAT->PBF_TIPOMV := PBF->PBF_TIPOMV
	   TFAT->(MsUnlock())
	Endif
    DbSelectArea("PBF")
	PBF->(dbskip())
	
  Enddo
  TFAT->(DbGotop())
  oMark:=MsSelect():New("TFAT","PBF_OK","",_aCampos2,lInverte,@cMarca,{035, 005, 240, 490},,,,,_aCores)
  oMark:bMark:= {|| FECHMark(_cMarca)}
  oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT", oMark, cMarca,"PBF_OK")}
  oMark:oBrowse:lhasMark = .T.
  oMark:oBrowse:lCanAllmark := .F.

 _nOpca    := 0

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||iif(VldTela(),(_nOpca:=1,oDlg:End()),oDlg:refresh())},{||(_nOpca:=2, oDlg:End())},,_aButton)

 If _nOpca == 1 // Se confirmado o processamento
   If _nItens<>0
      U_fAltdBase(.t.)
      Processa({|| _fCRWPROC()},"Aguarde ...")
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

dbSelectArea("PBF")
RetIndex("PBF")
dbSetOrder(1)
Ferase(cArqTrb3+OrdBagExt())

Return
******************************************************************************************
Static Function _fCRWPROC()
******************************************************************************************
TFAT->(DbGoTop())

_lgrv := .f.

_cNumsuc := ""

Begin Transaction

  While !TFAT->(eof())

      IF !Empty(TFAT->PBF_OK) 
   
         PBF->(dbsetorder(1))
         IF PBF->(dbseek(xfilial("PBF")+TFAT->PBF_CODONS+TFAT->PBF_PROC+"HFI"))
              
            _cNumsuc := TFAT->PBF_PROC
            _lgrv := .f.
            
            PB5->(dbsetorder(1))
            if PB5->(dbseek(xFilial("PB5")+PBF->PBF_CODONS+PBF->PBF_CODETI))                             
                          
               if TFAT->PBF_PROC=PB5->PB5_PRCDEV .AND. PB5->(Reclock("PB5",.F.))
                   PB5->PB5_PRCDEV := " "
                   PB5->(msunlock())
                   _lgrv := .t.
               endif
               
               if Reclock("PBF",.F.)
                  dbdelete()
                  Msunlock()
                  _lGrv:= .t.
               Endif

            Else
               _lgrv := .f.
            Endif          
         ENDIF   
         
      ENDIF
     
      TFAT->(dbskip())
  end

  if _lgrv 
     Alert("Processo de liberacao de Devolucao " + _cNumSuc + " ESTORNADO")
  else
	 DisarmTransaction()
     Alert("Estorno nao efetuada")     
  endif   
     
End Transaction     
                    
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RCrwEFil ³ Autor ³ Antonio Domingos      ³ Data ³ 01/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverter a marca para todos regitros marcados/desmarcados. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ bAllMark:={|| RdMarkAll(cAlias, oMark, cMarca, cCpoMark)}  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ³±±
±±³          ³ oMark  := Objeto RDMarkBrowse.                             ³±±
±±³          ³ cMarca := cMarca ( cMarca:=GetMark() ).                    ³±±
±±³          ³ cCpoMark := Campo de controle ex: E1_OK.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oMark:oBrowse:bAllMark                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CrwFFil()
Local _cFilter1

DbSelectArea("PBA")
DbSetOrder(1)

dbSelectArea("PBF")
_cFilter1 := '!Empty(PBF_PROC) .and. PBF_TIPOMV="HFI" .and. PBF_FILIAL==xFilial("PBF") .AND. '
_cFilter1 := _cFilter1+'PBA->(DbSeek(xFilial("PBA")+PBF->PBF_CODONS+__cUserID)) '

dbSelectarea("PBF")
Retindex("PBF")
_cArq	  := CriaTrab(NIL,.f.)
_cKey     := IndexKey()
_nIndex   :=  RetIndex("PBF")
IndRegua("PBF",_cArq,_cKey,,_cFilter1,"Selecionando Registros...")
_nIndex  := RetIndex("PBF")
DbSetOrder(_nIndex+1)
DbGotop()

DlgRefresh()

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RDMarkAll³ Autor ³ Antonio Domingos      ³ Data ³ 01/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverter a marca para todos regitros marcados/desmarcados. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ bAllMark:={|| RdMarkAll(cAlias,_oMark, _cMarca, cCp_oMark)}³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ³±±
±±³          ³ _oMark  := Objeto RDMarkBrowse.                            ³±±
±±³          ³ _cMarca := _cMarca ( _cMarca:=GetMark() ).                 ³±±
±±³          ³ cCp_oMark := Campo de controle ex: E1_OK.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _oMark:obrowse:bAllMark                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso    ³ RDSelect()					                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RDMarkAll( cAlias, _oMark, _cMarca, cCp_oMark )
Local nRecno    := TFAT->(Recno())

TFAT->(DbGoTop())
Do While TFAT->(!Eof())

	TFAT->(RecLock("TFAT",.F.))
	If Empty(TFAT->PBF_OK)
		TFAT->PBF_OK := _cMarca
        _nItens++
	Else
        _nItens--
		TFAT->PBF_OK := " "
	EndIf
	TFAT->(MsUnlock())

	TFAT->(DbSkip())
EndDo
TFAT->(DbGoTo(nRecno))

_oMark:obrowse:Refresh()

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FECHMark  ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca ou desmarca as FECHuetas de selecao                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FECHMark(cMarca)
    
// Desmarca o registro ja marcado


If !Empty(TFAT->PBF_OK)
   _lMarcart:=.f.
   _nItens++
    IsMark("PBF_OK",cMarca,lInverte)   
Else
   _lMarcart:=.t.
   _nItens--
Endif
Return( .F. )

**********************************************************************************
Static Function _fLegFech()
**********************************************************************************
BrwLegenda("Retorno/Estorno","legenda",{{"BR_AMARELO","HFI"}})   //HFI
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldTela   ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a tela toda na Transferencia de FECHueta            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function VldTela()
local _lRet := .T.

If  _nItens<=0
	MsgStop("Não há itens marcados!!","ATENÇÃO!!!")
	_lRet:=.f.
EndIf
If _lRet
		If MsgYesNo("CONFIRMA ?","AVISO")
		ELSE
        _lRet:=.F.
		ENDIF

Endif
return(_lRet)
