#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"  
/*/  
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: ALUFAT22| AUTOR.: Valdir Faria                 |DATA.: 05/03/08  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Prepara Nota de Devolução HFI                                     ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||28/02/18||Alex Borges ||Chamado 382611. Protheus 12. Ajuste de Tela            ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

User function ALUFAT22()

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
Private _aCores := {{'PB5_STATUS = "2"', 'BR_VERDE' },;  
{'PB5_STATUS = "F"', 'BR_VERMELHO' },; 
{'PB5_STATUS = "H"', 'BR_AMARELO'},;     
{'PB5_STATUS = "S"', 'BR_AZUL'}}    
Private cMarca	 := GetMark()

		aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

Private _acampos	:= {	 {"PB5_OK"        ,"C",02,0 },;
{"PB5_FILIAL" ,"C",02,0 },;
{"PB5_STATUS" ,"C",01,0 },;
{"PB5_CODONS" ,"C",08,0 },;
{"PB5_CODETI ","C",07,0 },;
{"PB5_CODPRO" ,"C",15,0 },;
{"PB5_DESCRI" ,"C",25,0 },;
{"PB5_QTDORI" ,"N",17,3 },;
{"PB5_QTDHFI" ,"N",17,3 },;
{"PB5_QTDSUC" ,"N",17,3 },;
{"PB5_SALDO"  ,"N",17,3 },;
{"PB5_QTDQRM" ,"N",17,3 },;
{"PB5_NFORI"  ,"C",06,0 },;
{"PB5_SERORI ","C",03,0 },;
{"PB5_IDENTB","C",06,0 },;
{"PB5_REC"  ,"N",10,0 },;
{"PB5_NFRET"  ,"C",06,0 },;
{"PB5_SERRET" ,"C",03,0 }}

Private _acampos2 := {	 {"PB5_OK",,"Ok",""},;
{"PB5_CODONS" ,,"On Site","@X",""},;
{"PB5_CODETI" ,,"Etiqueta","@X",""},;
{"PB5_CODPRO" ,,"Produto","@X",""},;
{"PB5_DESCRI" ,,"Descrição","@X",""},;
{"PB5_QTDSUC"  ,,"Sucata","@E 9,999,999,999.999",""},;
{"PB5_QTDHFI"  ,,"HFI","@E 9,999,999,999.999",""},;
{"PB5_NFORI"  ,,"Nf Ori","@X",""},;
{"PB5_SERORI" ,,"Serie Ori","@X",""},;
{"PB5_NFRET"  ,,"Nf Ret.","@X",""},;
{"PB5_SERRET" ,,"Serie Ret.","@X",""}}

While .t.
  CrwFFil()
  define msDialog oDlg title 'Retorno' from 00,00 to 480,980 pixel


  _cChave  := "PB5_CODONS+PB5_CODPRO+PB5_CODETI""
  dbcreate(cArqTrb3,_aCampos)
  dbUseArea(.T.,,cArqTrb3,"TFAT",.F.,.F.)

  IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PB5->(dbgotop())
  while PB5->(!eof())
    DbSelectArea("TFAT")
    
    IF TFAT->(RecLock("TFAT",.T.))
       If !Empty(PB5->PB5_NFRET)
	      TFAT->PB5_STATUS := "F"
	   Elseif PB5->PB5_QTDHFI>0.and.PB5->PB5_QTDSUC>0
	      TFAT->PB5_STATUS := "2"	   
	   Elseif   PB5->PB5_QTDHFI>0.and.PB5->PB5_QTDSUC=0
	      TFAT->PB5_STATUS := "H"	   	   
	   Elseif   PB5->PB5_QTDHFI=0.and.PB5->PB5_QTDSUC>0
	      TFAT->PB5_STATUS := "S"	   	   
	   Endif

	   TFAT->PB5_CODONS := PB5->PB5_CODONS
	   TFAT->PB5_CODETI := PB5->PB5_CODETI
	   TFAT->PB5_CODPRO := PB5->PB5_CODPRO
	   TFAT->PB5_DESCRI := POSICIONE("SB1",1,xFilial("SB1")+PB5->PB5_CODPROD,"B1_DESC")
	   TFAT->PB5_SALDO  := PB5->PB5_SALDO
	   TFAT->PB5_NFORI  := PB5->PB5_NFORI
	   TFAT->PB5_SERORI := PB5->PB5_SERORI
	   TFAT->PB5_NFRET  := PB5->PB5_NFRET
	   TFAT->PB5_SERRET := PB5->PB5_SERRET
   	   TFAT->PB5_QTDORI := PB5->PB5_QTDORI
   	   TFAT->PB5_QTDHFI := PB5->PB5_QTDHFI
   	   TFAT->PB5_QTDSUC := PB5->PB5_QTDSUC
   	   TFAT->PB5_IDENTB := PB5->PB5_IDENTB
       TFAT->PB5_REC     := PB5->(RECNO())
	   TFAT->(MsUnlock())
	Endif
    DbSelectArea("PB5")
	PB5->(dbskip())
	
  Enddo
  TFAT->(DbGotop())
  oMark:=MsSelect():New("TFAT","PB5_OK","",_aCampos2,lInverte,@cMarca,{035, 000, 240, 490},,,,,_aCores)
  oMark:bMark:= {|| FECHMark(_cMarca)}
  oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT", oMark, cMarca,"PB5_OK")}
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

dbSelectArea("PB5")
RetIndex("PB5")
dbSetOrder(1)
Ferase(cArqTrb3+OrdBagExt())

Return
******************************************************************************************
Static Function _fCRWPROC()
******************************************************************************************
TFAT->(DbGoTop())

If SELECT( "TRBNX")<>0
   	 TRBNUM->(DbCloseArea())
EndIf 

_cQueryN  := "SELECT MAX(PB5_PRCDEV) PROXNUM FROM " + RetSqlName("PB5") 
_cQueryN  += " WHERE PB5_FILIAL = '" + xFilial("PB5") + "'"
_cQueryN  += " AND   D_E_L_E_T_ = ' '"
_cQueryN  := ChangeQuery(_cQueryN)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNX", .F., .F. )
_cNumsuc  := Strzero(Val(TRBNX->PROXNUM)+1,6)
  
TRBNX->(dbCloseArea())

_lgrv := .f.

Begin Transaction

  While !TFAT->(eof())

      IF !Empty(TFAT->PB5_OK) 
         if PBF->(Reclock("PBF",.t.))
            PBF->PBF_FILIAL := xFilial("PBF")
            PBF->PBF_TIPOMV := "HFI"
            PBF->PBF_CODETI := TFAT->PB5_CODETI
            PBF->PBF_CODONS := TFAT->PB5_CODONS
            PBF->PBF_CODPRO := TFAT->PB5_CODPRO
            PBF->PBF_QTDHFI := TFAT->PB5_QTDHFI
            PBF->PBF_PROC   := _cNumsuc        
            PBF->PBF_QTDORI := TFAT->PB5_QTDORI
            PBF->PBF_NFORI  := TFAT->PB5_NFORI
            PBF->PBF_SERORI := TFAT->PB5_SERORI
            PBF->PBF_IDENTB := TFAT->PB5_IDENTB
            PBF->(MsUnlock())
            _lGrv := .t.
   
            PB5->(dbsetorder(1))
            if PB5->(dbseek(xFilial("PB5")+TFAT->PB5_CODONS+TFAT->PB5_CODETI))                             
               if PB5->(Reclock("PB5",.F.))
                  PB5->PB5_PRCDEV := _cNumsuc
                  PB5->(MsUnlock())
                  _lGrv := .t.
               endif                
            Else
               _lgrv := .f.
            Endif          
            
         else
            _lGrv := .f.   
         endif   
         
      ENDIF
     
      TFAT->(dbskip())
  end

  if _lgrv 
     Alert("Processo de liberacao de Devolucao " + _cNumSuc + " gerado")
  else
	 DisarmTransaction()
     Alert("Liberacao nao efetuada")     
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

dbSelectArea("PB5")
_cFilter1 :=''
_cFilter1 := _cFilter1+' Empty(PB5_NFRET).and.PB5_QTDHFI>0 .and. Empty(PB5_PRCDEV) .and. PB5_FILIAL==xFilial("PB5") .AND. '
_cFilter1 := _cFilter1+'PBA->(DbSeek(xFilial("PBA")+PB5->PB5_CODONS+__cUserID)) '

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
	If Empty(TFAT->PB5_OK)
		TFAT->PB5_OK := _cMarca
        _nItens++
	Else
        _nItens--
		TFAT->PB5_OK := " "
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


If !Empty(TFAT->PB5_OK)
   _lMarcart:=.f.
   _nItens++
    IsMark("PB5_OK",cMarca,lInverte)   
Else
   _lMarcart:=.t.
   _nItens--
Endif
Return( .F. )

**********************************************************************************
Static Function _fLegFech()
**********************************************************************************
BrwLegenda("Retorno/Estorno","legenda",{{"BR_VERMELHO","FATURADA"},;
{"BR_VERDE","HFI e SUCATA"},;   
{"BR_AMARELO","HFI"},;     
{'BR_AZUL',"SUCATA"}})   //SUCATA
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
