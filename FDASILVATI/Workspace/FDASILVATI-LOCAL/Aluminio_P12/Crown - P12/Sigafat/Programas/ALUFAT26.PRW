#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT26  ³AUTOR: ³Valdir Faria           ³DATA: ³ 05/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gera NF Devolução										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³04/09/09³Correcao Local padrao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³21/09/09³Acrescimo de Pergunta para o TES              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    ³24/02/10³Retirada a funcao NxtSx5Nota, conforme 		  ³±±
±±³			      ³        ³orientação Totvs              				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Allan Bonfim  ³27/09/10³Correção error.log variable does not exist	  ³±±
±±³ 			  ³		   ³CSERIENFS on FRETDEPF - Chamado 205253		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±   
±±³ Cristiane     |25/07/11|Acertar a tabela de numeracao da nota fiscal  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Fernando Avela|27/06/12|Projeto de Migracao PROTHEUS 11               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   |16/12/14|Chamado 311308. Correção de arredondamentos.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³06/03/15³ Projeto A005/15 - CHAMADO 316822: 			  ³±±
±±³		 	      ³        ³ Grava campo F1_HORA						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   |10/07/17|Chamado 362811. Ajuste Layout Protheus 12     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User function ALUFAT26()

Local _oDlg
Private _lTemRet:=.f.
Private _lTemSuc:=.f.
Private _lInverte	:= .F.
Private _cArqTrb3  := CriaTrab(NIL,.F.)

Private _nOpca	  := 0
Private _aButton   := {}
Private nUsado	  := 0
Private _cMarca    := Getmark()
Private _nItens:=0
Private _aCores := {{'PBF_TIPOMV = "HFI"', 'BR_AMARELO' }}  

Private _cPerg     := "ALUFAT26PG"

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

VldPerg()

if !pergunte(_cPerg,.T.)
   Return
endif

_cxTes := MV_PAR01

While .t.
  CrwFFil()
  define msDialog _oDlg title 'Retorno' from 00,00 to 480,980 pixel

  If SELECT("TFAT2")<>0
     TFAT2->(DbCloseArea())
  EndIf

  _cChave  := "PBF_CODONS+PBF_PROC+PBF_TIPOMV"
  dbcreate(_cArqTrb3,_aCampos)
  dbUseArea(.T.,,_cArqTrb3,"TFAT2",.F.,.F.)

  IndRegua("TFAT2",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PBF->(dbsetorder(1))
  PBF->(dbgotop())
  
  while PBF->(!eof())
    DbSelectArea("TFAT2")
    
    IF !TFAT2->(dbseek(PBF->PBF_CODONS+PBF->PBF_PROC)) .AND. TFAT2->(RecLock("TFAT2",.T.))

	   TFAT2->PBF_CODONS := PBF->PBF_CODONS
	   TFAT2->PBF_PROC   := PBF->PBF_PROC
	   TFAT2->PBF_TIPOMV := PBF->PBF_TIPOMV
	   TFAT2->(MsUnlock())
	Endif
    DbSelectArea("PBF")
	PBF->(dbskip())
	
  Enddo
  TFAT2->(DbGotop())
  _oMark:=MsSelect():New("TFAT2","PBF_OK","",_aCampos2,_lInverte,@_cMarca,{035, 005, 470, 970},,,,,_aCores)
  _oMark:bMark:= {|| FECHMark(_cMarca)}
  _oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT2", _oMark, _cMarca,"PBF_OK")}
  _oMark:oBrowse:lhasMark = .T.
  _oMark:oBrowse:lCanAllmark := .F.

 _nOpca    := 0

 ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca:=2, _oDlg:End())},,_aButton)

 If _nOpca == 1 // Se confirmado o processamento
   If _nItens<>0
   U_fAltdBase(.t.)
   Processa({|| _fCRWPROC()},"Aguarde ...")
   U_fAltdBase(.f.)
   _nItens:=0
   Endif

 EndIf

 If SELECT("TFAT2")<>0
	TFAT2->(dbclosearea())
 EndIf
 If _nOpca == 2 // Saida
    Exit
 EndIf

End

dbSelectArea("PBF")
RetIndex("PBF")
dbSetOrder(1)
Ferase(_cArqTrb3+OrdBagExt())

Return


Static Function _fCRWPROC()


_cArqTrb4  := CriaTrab(NIL,.F.)  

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

If SELECT("TFAT")<>0
   TFAT->(DbCloseArea())
EndIf

_cChave  := "PB5_CODONS+PB5_CODPRO+PB5_CODETI"
dbcreate(_cArqTrb4,_aCampos)
dbUseArea(.T.,,_cArqTrb4,"TFAT",.F.,.F.)

IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

TFAT2->(DbGoTop())

_lgrv := .f.

_cNumsuc := ""

Begin transaction             

  While !TFAT2->(eof())

      IF !Empty(TFAT2->PBF_OK) 
   
         PBF->(dbsetorder(1))
         IF PBF->(dbseek(xfilial("PBF")+TFAT2->PBF_CODONS+TFAT2->PBF_PROC+"HFI"))
              
            While !PBF->(eof()) .and. TFAT2->PBF_PROC=PBF->PBF_PROC .AND. PBF->PBF_TIPOMV='HFI'

               _cNumsuc := TFAT2->PBF_PROC
            
               PB5->(dbsetorder(1))
               if PB5->(dbseek(xFilial("PB5")+PBF->PBF_CODONS+PBF->PBF_CODETI))                                                       
                  // GRAVA TEMPORARIO
                     if TFAT->(Reclock("TFAT",.T.))

                        If !Empty(PB5->PB5_NFRET)
	                       TFAT->PB5_STATUS := "F"
	                    Elseif PB5->PB5_QTDHFI>0.and.PB5->PB5_QTDSUC>0
	                       TFAT->PB5_STATUS := "2"	   
	                    Elseif   PB5->PB5_QTDHFI>0.and.PB5->PB5_QTDSUC=0
	                       TFAT->PB5_STATUS := "H"	   	   
	                    Elseif   PB5->PB5_QTDHFI=0.and.PB5->PB5_QTDSUC>0
	                       TFAT->PB5_STATUS := "S"	   	   
	                    Endif

                        TFAT->PB5_OK     := TFAT2->PBF_OK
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
                     endif
               Endif                                    
               PBF->(dbskip())               
            END               
            
         ENDIF   
         
      ENDIF
     
      TFAT2->(dbskip())
  end

  fRetDepf() 
  
End transaction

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

If !Empty(TFAT2->PBF_OK)
   _lMarcart:=.f.
   _nItens++
    IsMark("PBF_OK",cMarca,_lInverte)   
Else
   _lMarcart:=.t.
   _nItens--
Endif
Return( .F. )


Static Function _fLegFech()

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



Static Function eNEDepf(_cNota,_cSerie,_cFornec,_cLoja)

// Nota de entrada
Local aCab  :={}
Local aItens:={}
lMsErroAuto := .f.
lMsHelpAuto := .t.
DbSelectArea("SF1")
DbSetOrder(1)
If DbSeek(xFilial("SF1")+_cNota+_cSerie+_cFornec+_cLoja)

   aCab := {	{"F1_TIPO"		,SF1->F1_TIPO			,NIL},;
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
	  aItens :={{	{"D1_COD"	,SD1->D1_COD		,NIL},;
		 			{"D1_PEDIDO",SD1->D1_PEDIDO	,NIL},;
					{"D1_ITEMPC",SD1->D1_ITEMPC	,NIL},;
					{"D1_LOCAL"	,SD1->D1_LOCAL		,NIL},;
					{"D1_UM"		,SD1->D1_UM     	,NIL},;
					{"D1_QUANT"	,SD1->D1_QUANT 	,NIL},;
					{"D1_VUNIT"	,SD1->D1_VUNIT 	,NIL},;
					{"D1_TOTAL"	,SD1->D1_TOTAL		,NIL}}}
					DbSkip()
		End			
   Endif
   lMsErroAuto := .f.
   MSExecAuto({|x,y,z| MATA103(x,y,z)},aCab,aItens,5,,) 

   If lMsErroAuto
      MostraErro()
	  DisarmTransaction()
	  BREAK
	  Return 

   Endif
Else
   Alert("Nota inexistente!!"+_cNota+_cSerie)
	  DisarmTransaction()
Endif		
Return

     

Static Function fRetDepf() 

                            
Local _ldv := .t. // Parametro para impressao de sucata e devolucoes

u_ALUFAT11(.F.)      
_lPrimeiro:=.t.
_cNumReq:=""
_cxCodons := ""
_cxPrcSUC := ""

_xEndter:=Alltrim(MV_PAR08)

DbSelectArea("TFAT")
DbGotop()

//*Alterado por Luiz Cesar 31/07/09 - Acerto Serie*

_cSerie:=GetMv("CE_SERNFS")


While TFAT->(!Eof())

  IF !Empty(TFAT->PB5_OK)
     DbSelectArea("SA1")
     DbSetOrder(1)
     DbSeek(xFilial("SA1")+TFAT->PB5_CODONS)

     // Luiz Cesar - 04/09/2009 - Carrega local padrao
     _cLocDFec :=  SA1->A1_DEPFECH

     _xcCF:=NIL
     DbSelectArea("SF4")
     DbSetOrder(1)

     If DbSeek(xFilial("SF4")+_cxTes)
        _xcCF:=SF4->F4_CF
     Endif
                           
     PB5->(dbsetorder(1))
     PB5->(dbseek(xFilial("PB5")+TFAT->PB5_CODONS+TFAT->PB5_CODETI))

     DbSelectArea("SD2")
     DbsetOrder(3)
     DbSeek(xFilial("SD2")+PB5->PB5_NFORI+PB5->PB5_SERORI+SA1->A1_COD+SA1->A1_LOJA)
     While !Eof() .and.( xFilial("SD2")+PB5->PB5_NFORI+PB5->PB5_SERORI+SA1->A1_COD+SA1->A1_LOJA)=;
                            (SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
          If SD2->D2_IDENTB6=PB5->PB5_IDENTB
             Exit
          Endif
          DbSelectArea("SD2")
          DbSkip()
     End

     // Posiciona no pedido referente a nota de remessa para identificacao do almoxarifado
     SC5->(dbsetorder(1))
     SC5->(dbseek(xFilial("SC5")+SD2->D2_PEDIDO))

     DbSelectArea("SB6")
     DbSetOrder(1)
     DbSeek(xFilial("SB6")+PB5->PB5_CODPRO+PB5->PB5_CODONS+PB5->PB5_IDENTB)
     While !Eof() .and.(xFilial("SB6")+PB5->PB5_CODPRO+PB5->PB5_CODONS+PB5->PB5_IDENTB)= (SB6->B6_FILIAL+SB6->B6_PRODUTO+SB6->B6_CLIFOR+SB6->B6_LOJA+SB6->B6_IDENT)
        If SB6->B6_PODER3='R'
           EXIT
        Endif
        DbSkip()
     End
     DbSelectArea("SB1")
     DbSetOrder(1)
     DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
     DbSelectArea("TFAT")
     If  _lPrimeiro
        _aItens       :=  {}
        _nValMer    :=0
        _lPrimeiro   := .F.
        
        //*Alterado por Luiz Cesar 31/07/09 - Acerto Serie*
        
//        cSerieNFS:=GetMv("CE_SERNFS")
        
//        _cNota:=NxtSX5Nota( cSerieNFS,.T.,SuperGetMv("MV_TPNRNFS"))      
//        RollBAckSx8()  

        
        //*Alterado Katia (JMJ) 24/02/10                        *   
        //* Cristiane - 25/07/11  Bloquea a tabela de numeracao *
        //*                      da nota fiscal                  *
        
        _cSerieNFS:=GetMv("CE_SERNFS")
        _cNota := strzero(9)
        
        DbSelectArea("SX5")
        If DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
           _cNota := SX5->X5_DESCRI
           	RecLock("SX5",.F.) 
        Endif
                      
        _lPrimeiro:=.F.

     Endif
                                             
     _NQTDSUC := PB5->PB5_QTDHFI

     _nValMer    :=      _nValMer  + SD2->D2_PRCVEN*_nQtdSuc
 
     // Luiz Cesar - Correcao array para mata103
     // *************
      _aLinha := {}
	  aadd(_aLinha,{"D1_ITEM",       Strzero(Len(_aItens)+1,4),                                NIL})
      aadd(_aLInha,{"D1_FORMUL",     "S"                      ,                                NIL})
	  aadd(_aLInha,{"D1_COD",        PB5->PB5_CODPRO,                                        NIL})
	  aadd(_aLInha,{"D1_A_NCM",      SB1->B1_POSIPI,                                           NIL})
	  aadd(_aLInha,{"D1_CDESCRI",    SB1->B1_DESC,                                             NIL})
	  aadd(_aLInha,{"D1_TES",        _cxTes                                                 ,NIL})
	  aadd(_aLInha,{"D1_QUANT",      _nQtdSuc                                        ,NIL})
	  aadd(_aLInha,{"D1_UM",         SB1->B1_UM                                               ,NIL})
	  aadd(_aLInha,{"D1_VUNIT",      SD2->D2_PRCVEN                                           ,NIL})
	  aadd(_aLInha,{"D1_TOTAL",      NOROUND(SD2->D2_PRCVEN*_nQTDSUC)                ,NIL})
	  aadd(_aLInha,{"D1_CF",         _xcCF                                                    ,NIL})
	  aadd(_aLInha,{"D1_CUSTO",      NOROUND(SD2->D2_PRCVEN*_nQTDSUC)                ,NIL})
	  If SF4->F4_PODER3 ='D'
		aadd(_aLInha,{"D1_NFORI",    IIF(SF4->F4_PODER3 ='D',PB5->PB5_NFORI,""),           NIL})
		aadd(_aLInha,{"D1_SERIORI",  IIF(SF4->F4_PODER3 ='D',PB5->PB5_SERORI,""),          NIL})
		aadd(_aLInha,{"D1_ITEMORI",  IIF(SF4->F4_PODER3 ='D',SD2->D2_ITEM,""),               NIL})
	  EndIF
	  aadd(_aLInha,{"D1_LOCAL",SB6->B6_LOCAL       ,                                           NIL}) 
	  aadd(_aLInha,{"D1_PETVALI",     "X",                                                     NIL})
	  aadd(_aLInha,{"D1_CRWVANF",     "X",                                                     NIL})
	  aadd(_aLInha,{"D1_IDENTB6",     IIF(SF4->F4_PODER3 ='D',PB5->PB5_IDENTB,""),           NIL})
	  aadd(_aLInha,{"D1_FORNECE",     SA1->A1_COD,                                             NIL})
	  aadd(_aLInha,{"D1_LOJA",        SA1->A1_LOJA,                                            NIL})
	  aadd(_aLInha,{"D1_EMISSAO",     ddatabase,                                               NIL})
	  aadd(_aLInha,{"D1_DTDIGIT",     ddatabase,                                               NIL})
	  aadd(_aLInha,{"D1_TIPO",        "B",                                                     NIL})
	  aadd(_aLInha,{"D1_TP",          SB1->B1_TIPO,                                            NIL})
	  aadd(_aLInha,{"D1_CLASFIS",     (SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,                      NIL})
	  aadd(_aLInha,{"D1_CPESOLQ",     SB1->B1_PESO*_NQTDSUC,                          NIL})
	  aadd(_aLInha,{"D1_CONTA",       SB1->B1_CONTA,                                           NIL})
	  aadd(_aLInha,{"D1_PESO",        SB1->B1_PESO*_NQTDSUC,                          NIL})
	  aadd(_aLInha,{"D1_BASEICM",     0,                                                       NIL})
	  aadd(_aLInha,{"D1_PICM",        0,                                                       NIL})
	  aadd(_aLInha,{"D1_VALICM",      0,                                                       NIL})
	  aadd(_aLInha,{"D1_BASEIPI",     0,                                                       NIL})
	  aadd(_aLInha,{"D1_IPI",         0,                                                       NIL})
	  aadd(_aLInha,{"D1_VALIPI",      0,                                                       NIL})
	  aadd(_aLInha,{"D1_DOC",         _cNota,                                                  NIL})
	  aadd(_aLInha,{"D1_SERIE",       _cSerieNFS ,                                             NIL})
	  aadd(_aLInha,{"D1_NUMSEQ",      ProxNum(),                                               NIL})  
      
      aadd(_aItens,_aLinha)                               
   
   // **************

//*  Alterado por Allan Bonfim - 27/09/2010                              *
     
  /*   Aadd( _aItens,{ {Substr("D1_FILIAL"+Space(10),1,10),xFilial("SD1"),NIL},;
                     {Substr("D1_ITEM"+Space(10),1,10),Strzero(Len(_aItens)+1,4),NIL},;   
         {Substr("D1_FORMUL"+Space(10),1,10),"S",NIL},;
         {Substr("D1_COD"+Space(10),1,10),PB5->PB5_CODPRO,NIL},;
         {Substr("D1_A_NCM"+Space(10),1,10),SB1->B1_POSIPI,NIL},;
         {Substr("D1_UM"+Space(10),1,10),SB1->B1_UM,NIL},;
         {Substr("D1_CDESCRI"+Space(10),1,10),SB1->B1_DESC,NIL},;
         {Substr("D1_QUANT"+Space(10),1,10),_nQtdSuc,NIL},;
         {Substr("D1_CF"+Space(10),1,10),_xcCF,NIL},;
         {Substr("D1_VUNIT"+Space(10),1,10),SD2->D2_PRCVEN,NIL},;
         {Substr("D1_TOTAL"+Space(10),1,10),NOROUND(SD2->D2_PRCVEN*_nQTDSUC),NIL},; // Alex Borges - 16/12/14 - Chamado 311308
         {Substr("D1_CUSTO"+Space(10),1,10),NOROUND(SD2->D2_PRCVEN*_nQTDSUC),NIL},; // Alex Borges - 16/12/14 - Chamado 311308
         {Substr("D1_TES"+Space(10),1,10),_cxTes,NIL},;
         {Substr("D1_LOCAL"+Space(10),1,10),SB6->B6_LOCAL,NIL},;   
         {Substr("D1_NFORI"+Space(10),1,10),PB5->PB5_NFORI,NIL},;
         {Substr("D1_SERIORI"+Space(10),1,10),PB5->PB5_SERORI,NIL},;
         {Substr("D1_ITEMORI"+Space(10),1,10),SD2->D2_ITEM,NIL},;
         {Substr("D1_PETVALI"+Space(10),1,10),"X",NIL},;      
         {Substr("D1_CRWVANF"+Space(10),1,10),"X",NIL},;      
         {Substr("D1_IDENTB6"+Space(10),1,10),PB5->PB5_IDENTB,NIL},;   
         {Substr("D1_FORNECE"+Space(10),1,10),SA1->A1_COD,NIL},;
         {Substr("D1_LOJA"+Space(10),1,10),SA1->A1_LOJA,NIL},;
         {Substr("D1_EMISSAO"+Space(10),1,10),ddatabase,NIL},;
         {Substr("D1_DTDIGIT"+Space(10),1,10),ddatabase,NIL},;
         {Substr("D1_TIPO"+Space(10),1,10),"B",NIL},;
         {Substr("D1_TP"+Space(10),1,10),SB1->B1_TIPO,NIL},;
         {Substr("D1_CLASFIS"+Space(10),1,10),(SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,NIL},;
         {Substr("D1_CPESOLQ"+Space(10),1,10),SB1->B1_PESO*_NQTDSUC,NIL},;
         {Substr("D1_CONTA"+Space(10),1,10),SB1->B1_CONTA,NIL},;
         {Substr("D1_PESO"+Space(10),1,10),SB1->B1_PESO*_NQTDSUC,NIL},;
         {Substr("D1_BASEICM"+Space(10),1,10),0,NIL},;
         {Substr("D1_PICM"+Space(10),1,10),0,NIL},;
         {Substr("D1_VALICM"+Space(10),1,10),0,NIL},;
         {Substr("D1_BASEIPI"+Space(10),1,10),0,NIL},;
         {Substr("D1_IPI"+Space(10),1,10),0,NIL},;
         {Substr("D1_VALIPI"+Space(10),1,10),0,NIL},;
         {Substr("D1_DOC"+Space(10),1,10),_cNota,NIL},; 
         {Substr("D1_SERIE"+Space(10),1,10),_cSerieNFS,NIL},; //Alterado por Allan Bonfim - 27/09/2010
         {Substr("D1_CODNOR"+Space(10),1,10),"000001",NIL},; //Alterado por Fernando Avelar - Migracao Protheus 11 - 27/06/2012
         {Substr("D1_NUMSEQ"+Space(10),1,10),ProxNum(),NIL}})
    */     
     If Empty(_cSerie)
        _cSerie:=SD2->D2_SERIE
     Endif

     /*
     _Sai:="D1_NUMLOTE/D1_LOTECTL/D1_DTVALID/D1_SEGUM/D1_ORDEM/D1_OPER/D1_REGWMS"
     DbSelectArea("SX3")
     DbSetOrder(1)
     If Dbseek('SD1')
	     Do While !Eof() .And. SX3->X3_ARQUIVO=='SD1'
		       If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL .AND. SX3->X3_VISUAL<>'V' .And.!Alltrim(SX3->X3_CAMPO)$_Sai
					nY := aScan(_aItens[Len(_aItens)],{|x| AllTrim(x[1])==Alltrim(SX3->X3_CAMPO)})
					If nY == 0
				       aAdd(_aItens[Len(_aItens)], {SX3->X3_CAMPO, CriaVar(ALLTRIM(SX3->X3_CAMPO)) , NIL})
					EndIf
		       EndIf 
		       dbSkip()
         End
     Endif 
     */
  Endif
  
  TFAT->(dbskip())   

End

// Luiz Cesar - 31/07/2009 - Troca da especie de NFE para SPED

_cEspecieNF:=GetMv("CE_ESPDEP")
 
//*  Alterado por Allan Bonfim - 27/09/2010                              *

_aCabec :=  {{Substr("F1_FILIAL"+Space(10),1,10), xFilial("SF1"),NIL},;
             {Substr("F1_RECBMTO"+Space(10),1,10), ddatabase,NIL},;
             {Substr("F1_FORNECE"+Space(10),1,10), SA1->A1_COD,NIL},;
             {Substr("F1_LOJA"+Space(10),1,10), SA1->A1_LOJA ,NIL},;
             {Substr("F1_EMISSAO"+Space(10),1,10), ddatabase,NIL},;
             {Substr("F1_DTDIGIT"+Space(10),1,10), ddatabase,NIL},;
             {Substr("F1_EST"+Space(10),1,10), SA1->A1_EST,NIL},;
             {Substr("F1_VALMERC"+Space(10),1,10), _nValMer,NIL},;
             {Substr("F1_VALBRUT"+Space(10),1,10), _nValMer,NIL},;
             {Substr("F1_TIPO"+Space(10),1,10), "B",NIL},;
             {Substr("F1_FORMUL"+Space(10),1,10), "S",NIL},;
             {Substr("F1_ESPECIE"+Space(10),1,10), _cEspecieNF,NIL},;
			 {Substr("F1_HORA"+Space(10),1,10),Substr(Time(),1,5),Nil},;
             {Substr("F1_DOC"+Space(10),1,10), _cNota,NIL},; //Alterado por Allan Bonfim - 27/09/2010
             {Substr("F1_SERIE"+Space(10),1,10), _cSerieNFS,NIL}}     


     //* Katia - 24/02/2010                                       *
     //* Retirada pois esta solicitando novas variaveis sem neces- *
     //* sidade. Gerando logs de erro                              *
     
             
    
/*DbSelectArea("SX3")
DbSetOrder(1)
If Dbseek('SF1')
  
	     Do While !Eof() .And. SX3->X3_ARQUIVO=='SF1'
		       If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL
					nY := aScan(_aCabec,{|x| AllTrim(x[1])==Alltrim(SX3->X3_CAMPO)})
					If nY == 0
				       aAdd(_aCabec, {SX3->X3_CAMPO, CriaVar(ALLTRIM(SX3->X3_CAMPO)) , NIL})
					EndIf
		       EndIf
		       dbSkip()
         End
Endif

*/           


     
Private  lMsHelpAuto := .t.  // se .t. direciona as mensagens de help
Private  lMsErroAuto := .F.  // necessario a criacao, pois sera
DbSelectArea("SF1")
DbSetOrder(1)
MSExecAuto({|x,y,z| MATA103(x,y,z)},_aCabec,_aItens,3)     



// * Cristiane - 25/07/11  Acerta a tabela de numeracao*
 

If lMsErroAuto
   SX5->(MsUnlock())
   MostraErro()
   DisarmTransaction()
   Break
Else 
    dbSelectArea("SX5")
    _nTamNF := TamSX3("F2_DOC")[1] 
    DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
    SX5->(MsUnlock())
	RecLock("SX5",.F.)         
    X5_DESCRI  :=  StrZero(Val(_cNota)+1,_nTamNf)
	X5_DESCSPA :=  StrZero(Val(_cNota)+1,_nTamNf)
	X5_DESCENG :=  StrZero(Val(_cNota)+1,_nTamNf)
    SX5->(MsUnlock())

   TFAT->(DbGotop())
   _cxCodons := TFAT->PB5_CODONS
  
   While TFAT->(!Eof())                    
      
      If !Empty(TFAT->PB5_OK)             
         PB5->(dbsetorder(1))
         if PB5->(dbseek(xFilial("PB5")+TFAT->PB5_CODONS+TFAT->PB5_CODETI))         
            if Reclock("PB5",.F.)
               PB5->PB5_NFRETS  := SF1->F1_DOC
               PB5->PB5_SRRETS  := SF1->F1_SERIE                     
               PB5->PB5_STATUS  := "D"         
               PB5->(Msunlock())
            endif                                             
         endif
      Endif
      TFAT->(DbSkip())
   End

   PBF->(dbsetorder(1))
   if  PBF->(dbseek(xFilial("PBF")+_cxCODONS+_cNUMSUC+"HFI"))
       While !PBF->(eof()) .and. _cxCODONS = PBF->PBF_CODONS .AND. _cNUMSUC=PBF->PBF_PROC ;
                           .and. PBF->PBF_TIPOMV="HFI"
            if PBF->(Reclock("PBF",.F.))
               PBF->(dbdelete())
               PBF->(Msunlock())
            endif                                     
            PBF->(dbskip())
       End     
   Endif    

   if !GerInternos(SC5->C5_DEPOSIT,_xEndter)
      U_fAltdBase(.f.)
      Return
   endif
   
   _CCLI:=SF1->F1_FORNECE
   _CLJA:=SF1->F1_LOJA
          
   // Luiz Cesar - 31/07/2009 - Retirada impressao automatica de nota fiscal
   Alert("Nota de Devolucao : " + _cNota + _cSerie + " gerada!!!")

EndIf

Return


Static function GerInternos(_cDeposit,_xEndTer)

Local _aMata := {}

SD1->(dbsetorder(3))
SD1->(dbseek(xfilial("SD1")+dtos(SF1->F1_EMISSAO)+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))

While !SD1->(eof())  .and. SD1->D1_DOC=SF1->F1_DOC .and. SD1->D1_SERIE=SF1->F1_SERIE ;
                      .and. SD1->D1_FORNECE=SF1->F1_FORNECE .and. SD1->D1_LOJA=SF1->F1_LOJA ;
                      .and. SD1->D1_EMISSAO=SF1->F1_EMISSAO

      SB1->(dbsetorder(1))
      SB1->(DbSeek(xFilial("SB1")+SD1->D1_COD))
                   
      IF SB1->B1_LOCALIZ == "S"
         _aMata:= {{"D3_TM"     ,"503",nil},;
                      {"D3_COD"    ,SD1->D1_COD ,nil},;
                      {"D3_QUANT"  ,SD1->D1_QUANT,nil},;
                      {"D3_LOCAL"  ,_cLocDFec 		,nil},;
                      {"D3_LOCALIZ",_xEndTer 		,nil},;
		              {"D3_ORIGEM"  , XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM, NIL},;
                      {"D3_EMISSAO",dDataBase		,nil}}

         lMSErroAuto := .F.
         lMSHelpAuto := .T.
         MSEXECAUTO({|x|MATA240(x)},_aMata)

         If lMsErroAuto
   	        MostraErro()
	        Return .F.
         EndIf

         If lMSErroAuto
	        Return (.F.)
         EndIf
      EndIf      
      SD1->(dbskip())
         
End
                 
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VldPerg    ³ Autor ³Luiz Cesar             ³ Data ³ 12/01/2007 ³±±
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

_aRegs := {}
//
AADD(_aRegs,{_cPerg,"01","TES DEV"             ,"","","mv_ch1","C",03,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})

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