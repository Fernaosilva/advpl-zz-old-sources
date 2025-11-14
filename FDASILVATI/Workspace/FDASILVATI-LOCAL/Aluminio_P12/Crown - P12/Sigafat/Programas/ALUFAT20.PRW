
*****************************************************************************************************************
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"  
/*/  
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: ALUFAT20 | AUTOR.: Luiz Cesar                   |DATA.: 28/05/08  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Prepara NF DE SUCATA                                              ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
||29/09/08||Luiz Cesar  || Ajuste de Pergunta, limitar quantidade de produtos    ||
||28/02/18||Alex Borges || Chamado 362811. 362811 Protheus 12. Ajuste de layout. ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

User function ALUFAT20()

Local oDlg
Private _lTemRet  :=.f.
Private _lTemSuc  :=.f.
Private lInverte  := .F.
Private cArqTrb3  := CriaTrab(NIL,.F.)
Private cArq      := CriaTrab(NIL,.F.)
Private _nOpca	  := 0
Private _aButton  := {}
Private nUsado	  := 0
Private _cMarca   := Getmark()
Private _nItens   :=0
Private aSize  	  := MsAdvSize(,.F.,400)
Private aObjects  := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo     := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj   := MsObjSize( aInfo, aObjects, .T. )
Private _aCores   := {{'PB6_TIPOMV= "SUC"', 'BR_VERDE' }}                                 
Private cMarca	  := GetMark()

// AJUSTE PROTHEUS 10
Private cPerg     := "CRWF97    "

aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

Private _acampos	:= {	 {"PB6_OK"        ,"C",02,0 },;
{"PB6_FILIAL" ,"C",02,0 },;
{"PB6_TIPOMV" ,"C",03,0 },;
{"PB6_CODONS" ,"C",08,0 },;
{"PB6_CODETI ","C",10,0 },;
{"PB6_CODPRO" ,"C",15,0 },;
{"PB6_DESCRI" ,"C",25,0 },;
{"PB6_REC"  ,"N",10,0 },;
{"PB6_QUANT" ,"N",17,3 },;
{"PB6_PESO" ,"N",17,3 }}

Private _acampos2 := {	 {"PB6_OK",,"Ok",""},;
{"PB6_CODONS" ,,"On Site","@X",""},;
{"PB6_CODETI" ,,"Etiqueta","@X",""},;
{"PB6_CODPRO" ,,"Produto","@X",""},;
{"PB6_DESCRI" ,,"Descricao","@!",""},;
{"PB6_QUANT"  ,,"Quantidade","@E 9,999,999,999.999",""},;
{"PB6_PESO"  ,,"Peso","@E 9,999,999,999.999",""}}

// Luiz Cesar - 29/09/2008 - Produtos utilizados
Private _aPrd  := {}
Private _aEtiq := {}

VldPerg()

While .t.
   if !pergunte(cPerg,.T.)
      Return
   endif

   _ddatai  := MV_PAR01
   _ddataf  := MV_PAR02
   _cProdi  := MV_PAR03
   _cProdf  := MV_PAR04
   _cCodons := MV_PAR05
   _nPesol  := MV_PAR06
      
   if alltrim(dtos(_ddataf))<>''   
      exit        
   else
      Alert("Favor Informar data para identificar movimentos de sucata")   
   endif
   
end   

While .t.
  CrwFFil2()
  define msDialog oDlg title 'Retorno Sucata' from 00,000 to 580,980 pixel

  _cChave  := "PB6_CODONS+PB6_CODPRO+PB6_CODETI""
  dbcreate(cArqTrb3,_aCampos)
  dbUseArea(.T.,,cArqTrb3,"TFAT",.F.,.F.)

  IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PB6->(dbgotop())

  _nxqtd     := 0 

  while PB6->(!eof())
          
    _cxCodeti := PB6->PB6_CODETI
    _cxFilial := PB6->PB6_FILIAL
    _cxTipomv := PB6->PB6_TIPOMV
    _cxCodpro := PB6->PB6_CODPRO
    _cxCodons := PB6->PB6_CODONS
    _nxQtd    := 0
    While PB6->(!eof()) .and. _cxCodeti=PB6->PB6_CODETI 
    
         _nxqtd := _nxqtd + PB6->PB6_QUANT
         PB6->(dbskip())    
    end
    DbSelectArea("TFAT")

    IF TFAT->(RecLock("TFAT",.T.))                      
       TFAT->PB6_FILIAL := _cxfilial
       TFAT->PB6_TIPOMV := _CXTIPOMV
	   TFAT->PB6_CODONS := _cxCODONS
	   TFAT->PB6_CODETI := _cxCODETI
	   TFAT->PB6_CODPRO := _cxCODPRO
	   TFAT->PB6_DESCRI := POSICIONE("SB1",1,xFilial("SB1")+_cxCODPRO,"B1_DESC")
	   TFAT->PB6_QUANT  := _nxqtd
	   TFAT->PB6_PESO   := _nxqtd*_nPesol
	   
	   TFAT->(MsUnlock())
	Endif
	
	_nxQtd := PB6->PB6_QUANT
	   
  Enddo
  TFAT->(DbGotop())
                                         
  _nMarcaUn   := 0
  _nMarcaPeso := 0
  
  // Cesar - 29/09/08 
  _aEtiq     := {}
  _aPrd := {}
  _nMarcaPrd := 0

  @ 200,011 TO 429,490 LABEL '' OF oDlg  PIXEL
  @ 230,210 say  'Marcados Qtde:'  size 060,07 of oDlg pixel
  @ 230,250 Say _oMarcaUn Var _nMarcaUn   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg

  @ 230,280 say 'Marcados Peso:' size 060,07 of oDlg pixel
  @ 230,320 Say _oMarcaPs Var _nMarcaPeso   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg

  @ 230,350 say 'Produtos:' size 060,07 of oDlg pixel
  @ 230,390 Say _oMarcaPrd Var _nMarcaPrd   Picture '@E 999,999' SIZE 060,07 PIXEL OF oDlg

  oMark:=MsSelect():New("TFAT","PB6_OK","",_aCampos2,lInverte,@cMarca,{035, 005, 220, 490},,,,,_aCores)
  oMark:bMark:= {|| FECHMark(_cMarca)}
  oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT", oMark, cMarca,"PB6_OK")}
  oMark:oBrowse:lhasMark = .T.
  oMark:oBrowse:lCanAllmark := .F.

 _nOpca    := 0

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||iif(VldTela(),(_nOpca:=1,oDlg:End()),oDlg:refresh())},{||(_nOpca:=2, oDlg:End())},,_aButton)

 If _nOpca == 1 // Se confirmado o processamento
   If _nItens<>0                   
      // LUIZ CESAR           
      _nItSUC := GETMV("CE_NSUCATA")
      if _nMarcaPRD <= _nItSUC
         U_fAltdBase(.t.)
         Processa({|| _fCRWPROC2()},"Aguarde ...")
         U_fAltdBase(.f.)
         _nItens:=0 
      else
          Alert("Maximo de Itens de Notas de sucata e' " + strzero(_nitsuc,6) + ", foram marcados " + strzero(_nMarcaPRD,6))   
      Endif   
   Endif

 EndIf

 If SELECT("TFAT")<>0
	TFAT->(dbclosearea())
 EndIf
 If _nOpca == 2 // Saida
    Exit
 EndIf

End

dbSelectArea("PB6")
RetIndex("PB6")
dbSetOrder(1)
Ferase(cArqTrb3+OrdBagExt())

Return
******************************************************************************************
Static Function _fCRWPROC2()
******************************************************************************************

TFAT->(DbGoTop())
  
If SELECT( "TRBNUM")<>0
   	 TRBNUM->(DbCloseArea())
EndIf 

_cQueryN  := "SELECT MAX(PB6_PRCSUC) PROXNUM FROM " + RetSqlName("PB6") 
_cQueryN  += " WHERE PB6_FILIAL = '" + xFilial("PB6") + "'"
_cQueryN  += " AND   D_E_L_E_T_ = ' '"
_cQueryN  := ChangeQuery(_cQueryN)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
_cNumsuc  := Strzero(Val(TRBNUM->PROXNUM)+1,6)
  
TRBNUM->(dbCloseArea())

_lgrv := .f.

Begin Transaction

  While !TFAT->(eof())

      IF !Empty(TFAT->PB6_OK) 
         if PBF->(Reclock("PBF",.t.))
            PBF->PBF_FILIAL := xFilial("PBF")
            PBF->PBF_TIPOMV := TFAT->PB6_TIPOMV
            PBF->PBF_CODETI := TFAT->PB6_CODETI
            PBF->PBF_CODONS := TFAT->PB6_CODONS
            PBF->PBF_CODPRO := TFAT->PB6_CODPRO
            PBF->PBF_QUANT  := TFAT->PB6_QUANT
            PBF->PBF_PROC   := _cNumsuc 
            PBF->(MsUnlock())
            _lGrv := .t.
   
            PB6->(dbsetorder(5))
            if PB6->(dbseek(xFilial("PB6")+TFAT->PB6_CODONS+TFAT->PB6_CODETI))
               _cxFil := xFilial("PB6")
               While !PB6->(Eof()) .and. PB6->PB6_FILIAL=_cxFil .and. TFAT->PB6_CODONS=PB6->PB6_CODONS ;
                             .AND. TFAT->PB6_CODETI=PB6->PB6_CODETI
                             
                  if PB6->PB6_TIPOMV="SUC" .and. Empty(PB6->PB6_PRCSUC) .and. Empty(PB6->PB6_NFRETS) .and. EMPTY(PB6->PB6_FLAGRE)
                     if PB6->(Reclock("PB6",.F.))
                        PB6->PB6_PRCSUC := _cNumsuc
                        PB6->(MsUnlock())
                        _lGrv := .t.
                     endif
                  endif
                  PB6->(dbskip())
               End                                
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
     Alert("Processo de liberacao de sucata " + _cNumSuc + " gerado")
  else
	 DisarmTransaction()
     Alert("Liberacao nao efetuada")     
  endif   
     
End Transaction     
                    
Return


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

If !Empty(TFAT->PB6_OK)

    // LUIZ CESAR - Tratamento para limitar produtos - 29/09/2008 
   
   aadd(_aEtiq,TFAT->PB6_CODPRO+TFAT->PB6_CODETI)                      
   
   _lMarcart:=.f.
   _nItens++
   IsMark("PB6_OK",cMarca,lInverte)   

   // TOTALIZA 
   _nMarcaUn   := _nMarcaUn   + TFAT->PB6_QUANT
   _nMarcaPeso := _nMarcaPeso + TFAT->PB6_PESO    

   // TRATAMENTO DE QUANTIDADES de PRODUTOS
   For i:=1 to Len(_aEtiq)
       if ascan( _aPrd, substr(_aEtiq[i],1,Len(TFAT->PB6_CODPRO)) )=0
          aadd(_aPrd,substr(_aEtiq[i],1,Len(TFAT->PB6_CODPRO)))
       endif
   Next

   _nMarcaPrd := Len(_aprd)

Else
   _lMarcart:=.t.
   _nItens--

   // TOTALIZA 
   _nMarcaUn   := _nMarcaUn   - TFAT->PB6_QUANT
   _nMarcaPeso := _nMarcaPeso - TFAT->PB6_PESO

   // TRATAMENTO DE QUANTIDADES DE PRODUTOS
   _nPos := ascan(_aEtiq,TFAT->PB6_CODPRO+TFAT->PB6_CODETI)
   if _nPos>0
      aDel(_aEtiq,_nPos)
      aSize(_aEtiq,Len(_aEtiq)-1)
      _aPrd := {} 
      For i:=1 to Len(_aEtiq)
          if ascan( _aPrd, substr(_aEtiq[i],1,Len(TFAT->PB6_CODPRO)) )=0
             aadd(_aPrd,substr(_aEtiq[i],1,Len(TFAT->PB6_CODPRO)))
          endif
      Next
      _nMarcaPrd := Len(_aprd)
   else
      _nMarcaPrd := 0        
      _nPos := Len(_aPrd)
      if _nPos>0
         aDel(_aPrd,_nPos)
         aSize(_aPrd,Len(_aPrd)-1)
      endif
   endif      

Endif
   

if _nMarcaUn = 0  
   _aEtiq     := {}
   _aPrd      := {}
   _nMarcaPrd := 0
endif

If ValType(_oMarcaUn) == "O" 
	_oMarcaUn:Refresh()
	_oMarcaPs:Refresh()
	_oMarcaPrd:Refresh()
Endif


Return( .F. )

**********************************************************************************
Static Function _fLegFech()
**********************************************************************************
BrwLegenda("Retorno/Estorno","legenda",{{"BR_VERDE","SUCATA"}})   //SUCATA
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luiz Cesar             ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldPerg()

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
//cPerg := PADR(cPerg,6)
aRegs := {}
//
AADD(aRegs,{cPerg,"01","Data de"             ,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data ate"            ,"","","mv_ch2","D",08,0,0,"G","","mv_par02",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Produto de"          ,"","","mv_ch3","C",15,0,0,"G","","mv_par03",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Produto ate"         ,"","","mv_ch4","C",15,0,0,"G","","mv_par04",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Codigo Onsite"       ,"","","mv_ch5","C",08,0,0,"G","","mv_par05",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Peso Lata"           ,"","","mv_ch6","N",15,2,0,"G","","mv_par06",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)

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
Static Function CrwFFil2()
Local _cFilter1
DbSelectArea("PBA")
DbSetOrder(1)
dbSelectArea("PB6")
_cFilter1 :=''
_cFilter1 += 'dtos(PB6_DATA)>="'+dtos(_dDatai)+'" .and. dtos(PB6_DATA)<="'+dtos(_dDataf)+'" .AND. '
_cFilter1 += 'PB6_CODPRO>="'+ _cprodi+'" .and. PB6_CODPRO<="'+_cprodf+'" .AND. '
_cFilter1 += 'PB6_CODONS="' + _ccodons+'" .AND. Empty(PB6_PRCSUC) .AND. '
//_cFilter1 += ' Empty(PB6_NFRETS) .and.PB6_TIPOMV="SUC" .and. PB6_FILIAL==xFilial("PB6") .AND. EMPTY(PB6_FLAGRE) .AND. PBA->(DbSeek(xFilial("PBA")+PB6->PB6_CODONS+__cUserID)) '
_cFilter1 += ' Empty(PB6_NFRETS) .and.PB6_TIPOMV="SUC" .and. PB6_FILIAL==xFilial("PB6") .AND. EMPTY(PB6_FLAGRE) .AND. PBA->(DbSeek(xFilial("PBA")+PB6->PB6_CODONS)) '


dbSelectarea("PB6")
Retindex("PB6")
_cArq	  := CriaTrab(NIL,.f.)
_cKey     := IndexKey()
_nIndex   :=  RetIndex("PB6")
IndRegua("PB6",_cArq,_cKey,,_cFilter1,"Selecionando Registros...")
_nIndex  := RetIndex("PB6")
DbSetOrder(_nIndex+1)
DbGotop()

DlgRefresh()

Return

