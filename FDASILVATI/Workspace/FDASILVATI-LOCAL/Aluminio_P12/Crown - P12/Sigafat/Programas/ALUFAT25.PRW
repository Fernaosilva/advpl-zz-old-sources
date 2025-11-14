#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT25  | AUTOR | Valdir Faria               |DATA. | 04/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Exclui NF Venda e Remessa Automaticamente                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - Crown Embalagens                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³04/08/08³ Acrescimo de Pergunta (data de/ate...)            ³±±
±±³Marion         ³11/09/08³ Ajustes P10                                       ³±±
±±³Cristiane      ³25/05/11³ Tirei a exclusao do contas a Pagar                ³±±
±±³Felipe Geraldo ³31/05/12³ Projeto Protheus 11 - Substituicao do SetOrder    ³±±
±±³               ³        ³ por Nickname                                      ³±±
±±³Alex Borges    ³09/06/14³ Chamado 298390 - Melhorias na Exclusao da NF.     ³±±
±±³Adriano Guedes ³03/07/14³ Chamado 298390 - variavel nao declarada aitens    ³±±
±±³Adriano Guedes ³08/08/14³ Chamado 298390 -Ajuste estorno SDA gerado por cQry³±±
±±³Alex Borges    ³10/11/14³ Chamado 308848 - Melhorias na validação de consist³±±
±±³               ³        ³ das informações.                                  ³±±
±±³Alex Borges    ³04/05/15³ Chamado 321005 - Alteração na chamada do cancel.  ³±±
±±³               ³        ³ da nota fiscal de saida, antes ao excluir uma NF  ³±±
±±³               ³        ³ o Protheus estava gerando um saldo a enderecar.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³03/07/17³Chamado       - Ajuste de Layout Protheus 12       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function ALUFAT25()

Local oDlg
Local _cQuery := ""
Local _nSaldo := 0

Private lInverte  := .F.
Private aRotina   :={}
private cArqTrb3  := CriaTrab(NIL,.F.)
private cArqTrb2  := CriaTrab(NIL,.F.)
Private cArqM     := CriaTrab(NIL,.F.)
Private cArq      := CriaTrab(NIL,.F.)
Private _nOpca	  := 0
Private _aButton  := {}
Private nUsado	  := 0
Private _cMarca   := Getmark()
Private aHeader	  := {}
Private aCols
Private _nItens   :=0
Private aSize  	  := MsAdvSize(,.F.,400)
Private aObjects  := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo     := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj   := MsObjSize( aInfo, aObjects, .T. )
Private aButton   := {}
Private _aCores   := {{'PB8_STATUS = "F"', 'BR_VERMELHO'}}    // FATURARADO - F
Private cMarca	  := GetMark()
Private cPerg     := "ALUF25"

		aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

Private aCampos	:= {{"PB8_OK"        ,"C",02,0 },;
				    {"PB8_STATUS"  ,"C",01,0 },;
				    {"PB8_NUMPRC"  ,"C",06,0 },;
				    {"PB8_CODLIN"  ,"C",06,0 },;
				    {"PB8_CODONS"  ,"C",08,0 },;
					{"PB8_CODPRO " ,"C",15,0 },;
					{"PB8_DESCRI"  ,"C",30,0 },;
					{"PB8_DTPREP"  ,"D",8,0 },;
					{"PB8_DTFATU"  ,"D",8,0 },;					
					{"PB8_HRPREP"  ,"C",10,0 },;
				    {"PB8_NUMPRE"  ,"C",06,0 },;
					{"PB8_QTDENV" ,"N",14,4 },;
					{"PB8_QTDSUC" ,"N",14,4 },;
					{"PB8_QTDCON" ,"N",14,4 },;
					{"PB8_NFFAT"  ,"C",09,0}    ,;
					{"PB8_SERFAT" ,"C",03,0}    ,;
					{"PB8_NFRET"  ,"C",09,0}    ,;
					{"PB8_SERRET" ,"C",03,0}}
					
Private aCampos2 := {{"PB8_OK",,"Ok",""},;
					{"PB8_CODONS" ,,"Cod.OnSite","@X"} ,;
					{"PB8_NUMPRE" ,,"Num.Proc.Fat","@X"} ,;
					{"PB8_DTFATU" ,,"Data Faturam","@X"}    ,;
					{"PB8_NFFAT"  ,,"Nota","@X"}    ,;
					{"PB8_SERFAT" ,,"Serie","@X"}    ,;
					{"PB8_NFRET"  ,,"Nota Ent.","@X"}    ,;
					{"PB8_SERRET" ,,"Serie Ent","@X"}}

/* Luiz Cesar - 04/08/2008 - Acrescimo de Pergunta para filtro
*/ 					
VldPerg()

While .t.
   if !pergunte(cPerg,.T.)
      Return
   endif

   _ddatai  := MV_PAR01
   _ddataf  := MV_PAR02
   _cCodons := MV_PAR03
      
   if alltrim(dtos(_ddataf))<>''   
      exit        
   else
      Alert("Favor Informar data para identificar movimentos")   
   endif
   
end   

While .t.
  CrwFFil()
  define msDialog oDlg title 'Exclusão da Nota' from 00,00 to 480,980 pixel


  _cChave  := "PB8_NUMPRE+PB8_CODLIN+PB8_CODPRO"
  dbcreate(cArqTrb3,aCampos)
  dbUseArea(.T.,,cArqTrb3,"TFAT",.F.,.F.)

  IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PB8->(dbgotop())
  while PB8->(!eof())
    DbSelectArea("TFAT")
    
    IF !DbSeek(PB8->PB8_NUMPRE)   
	   TFAT->(RecLock("TFAT",.T.))
	   TFAT->PB8_CODONS 	:= PB8->PB8_CODONS
	   TFAT->PB8_STATUS 	:= PB8->PB8_STATUS
	   TFAT->PB8_CODLIN 	:= PB8->PB8_CODLIN
	   TFAT->PB8_CODPRO 	:= PB8->PB8_CODPRO
	   TFAT->PB8_DESCRI	:= POSICIONE("SB1",1,xFilial("SB1")+PB8->PB8_CODPROD,"B1_DESC")
	   TFAT->PB8_DTFATU	    := PB8->PB8_DTFATU
	   TFAT->PB8_QTDENV 	:= PB8->PB8_QTDENV
	   TFAT->PB8_QTDSUC	:= PB8->PB8_QTDSUC
	   TFAT->PB8_QTDCON 	:= PB8->PB8_QTDENV
	   TFAT->PB8_NUMPRC 	:= PB8->PB8_NUMPRC
	   TFAT->PB8_NUMPRE 	:= PB8->PB8_NUMPRE
	   TFAT->PB8_HRPREP 	:= PB8->PB8_HRPREP
	   TFAT->PB8_DTPREP 	:= PB8->PB8_DTPREP	
	   TFAT->PB8_NFFAT  	:= PB8->PB8_NFFAT
	   TFAT->PB8_SERFAT 	:= PB8->PB8_SERFAT
	   TFAT->PB8_NFRET 	    := PB8->PB8_NFRET
	   TFAT->PB8_SERRET 	:= PB8->PB8_SERRET
	
	   TFAT->(MsUnlock())
	Endif
    DbSelectArea("PB8")
	PB8->(dbskip())
	
  Enddo
  TFAT->(DbGotop())
  oMark:=MsSelect():New("TFAT","PB8_OK","",aCampos2,lInverte,@cMarca,{035, 005, 200, 498},,,,,_aCores)
  oMark:bMark:= {|| FECHMark(_cMarca)}
  oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT", oMark, cMarca,"PB8_OK")}
  oMark:oBrowse:lhasMark = .T.
  oMark:oBrowse:lCanAllmark := .F.

 _nOpca    := 0

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||iif(VldTela(),(_nOpca:=1,oDlg:End()),oDlg:refresh())},{||(_nOpca:=2, oDlg:End())},,_aButton)

 If _nOpca == 1 // Se confirmado o processamento
   If _nItens<>0
   Processa({|| _fCRWPROC()},"Aguarde ...")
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

dbSelectArea("PB8")
RetIndex("PB8")
dbSetOrder(1)
Ferase(cArqTrb3+OrdBagExt())

Return


Static Function _fCRWPROC()
  TFAT->(DbGotop())
  While TFAT->(!Eof())
    If !Empty(TFAT->PB8_OK)
     eDepf(TFAT->PB8_NFFAT,TFAT->PB8_SERFAT,TFAT->PB8_NFRET,TFAT->PB8_SERRET,Substr(TFAT->PB8_CODONS,1,6),SubStr(TFAT->PB8_CODONS,7,2),TFAT->PB8_NUMPRE)
    Endif 
     TFAT->(DbSkip())
  End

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
Do While !TFAT->(Eof())

	TFAT->(RecLock("TFAT",.F.))
	If Empty(TFAT->PB8_OK)
		TFAT->PB8_OK := _cMarca
        _nItens++
	Else
        _nItens--
		TFAT->PB8_OK := " "
	EndIf
	TFAT->(MsUnlock())

	TFAT->(DbSkip())
EndDo
TFAT->(DbGoTo(nRecno))

_oMark:obrowse:Refresh()

Return( .T. )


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

dbSelectArea("PB8")


/* Luiz Cesar - 04/08/2008 - Acrescimo de filtro de data e codigo onsite
*/
_cFilter1 := ' PB8_STATUS ==  "F" .and. PB8_FILIAL==xFilial("PB8") .AND. '   
_cFilter1 += 'dtos(PB8_DTFATU)>="'+dtos(_dDatai)+'" .and. dtos(PB8_DTFATU)<="'+dtos(_dDataf)+'" .AND. '
_cFilter1 += 'PB8_CODONS="' + _ccodons+'" '

dbSelectarea("PB8")
Retindex("PB8")
_cArq	  := CriaTrab(NIL,.f.)
_cKey     := IndexKey()
_nIndex   :=  RetIndex("PB8")
IndRegua("PB8",_cArq,_cKey,,_cFilter1,"Selecionando Registros...")
_nIndex  := RetIndex("PB8")
DbSetOrder(_nIndex+1)
DbGotop()

DlgRefresh()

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


If !Empty(TFAT->PB8_OK)
   _lMarcart:=.f.
   _nItens++
    IsMark("PB8_OK",cMarca,lInverte)   
Else
   _lMarcart:=.t.
   _nItens--
Endif

Return( .F. )


Static Function _fLegFech()

BrwLegenda("FECHAMENTO","legenda",{{"BR_VERMELHO","FATURARADO"}})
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




Static Function eDepf(cNota,cSerie,_cNtEnt,_cSerEnt,_cFornec,_cLoja,_cNUMPRE)

Begin transaction
	// Exclui a NF de Venda
	//_cPedido := eNFVDepf(cNota,cSerie)
	_aPedido := eNFVDepf(cNota,cSerie)
 	If Len(_aPedido) > 0
		_cPedido:=_aPedido[1]
      	// Exclui o pedido de Venda
      	If ePVDepf(_cPedido) 
	      	// Alex Borges    ³09/06/14³ Chamado 298390 
	      	DbSelectArea("SF1")
		   	DbSetorder(1)
		   	If DbSeek(xFilial("SF1")+_cNtEnt+_cSerEnt+_cFornec+_cLoja)
		    	// Efetua o estorno do endereçamento           
		    	If eDisDepf(_cNtEnt,_cSerEnt,_cFornec,_cLoja)
		      		// Efetua a Exclusão do documento de entrada
		      		If eNEDepf(_cNtEnt,_cSerEnt,_cFornec,_cLoja)
		      			lAtualiza := .T.
		      		Else
		      			Alert("Não foi possivel excluir a Nota fiscal de entrada "+_cNtEnt+"-"+_cSerEnt+" do fornecedor "+_cFornec+"-"+_cLoja )
		      			DisarmTransaction()
				    	Return
		      		EndIf
		      	Else
		      		Alert("Nao foi possivel efetuar o estorno do endereçamento da nota fiscal "+_cNtEnt+"-"+_cSerEnt+" do fornecedor "+_cFornec+"-"+_cLoja )
		      		DisarmTransaction()
			    	Return
		      	EndIf
		   	Else
		   		Alert("Não existe a Nota fiscal de entrada "+_cNtEnt+"-"+_cSerEnt+" do fornecedor "+_cFornec+"-"+_cLoja )
		   		DisarmTransaction()
		    	Return	
		   	Endif
		    // Caso ocorrer tudo certo com as exclusoes, atualiza as tabelas do deposito fechado.
		    If lAtualiza
			   	DbSelectArea("PB8")
			   	DbSetOrder(2)
			   	DbSeek(xFilial("PB8") + _cNUMPRE)
			   	Do While !Eof() .and. PB8->PB8_FILIAL == xFilial("PB8") .and. PB8->PB8_NUMPRE == _cNUMPRE
			    	RecLock("PB8",.f.)
			     	PB8->PB8_DTFATU := Ctod("00/00/00")
			      	PB8->PB8_HRFATU := '  '
			      	PB8->PB8_USUFAT := '  '
			      	PB8->PB8_NFFAT  := '  '
			      	PB8->PB8_SERFAT := '  '
			      	PB8->PB8_NFRET  := '  '
			      	PB8->PB8_SERRET := '  '
			      	PB8->PB8_STATUS := 'E' 
			      	MsUnlock()
			      	//Marion - Estorna Status de "Faturado" no PB5
			      	DbSelectArea("PB6")
			      	DbSetOrder(4)
			      	DbSeek(xFilial("PB6")+PB8->PB8_NUMPRC)
			      	Do While !EOF() .and. xFilial("PB6")+PB6->PB6_NUMPRC == xFilial("PB8")+PB8->PB8_NUMPRC
				    	If PB6->PB6_TIPOMV == 'REQ'
				        	DbSelectArea("PB5")
				            DbSetOrder(1)
				            If DbSeek(xFilial("PB5") + PB6->PB6_CODONS + PB6->PB6_CODETI)
				            	If PB5->PB5_STATUS == 'F'
				                	Reclock("PB5",.F.)
				                  	PB5->PB5_STATUS := 'W'
				                  	PB5->PB5_NFFAT  := ' '
				                  	PB5->PB5_SERFAT := ' '
				                  	PB5->PB5_NFRET  := ' '
				                  	PB5->PB5_SERRET := ' '
				                  	Msunlock()
				               	Endif
				            Endif
			         	Endif
			         	DbSelectArea("PB6")
			         	DbSkip()
			      	Enddo
			      	DbSelectArea("PB8")
			      	DbSkip()
			   	Enddo         
			Else
				DisarmTransaction()	
				Return
			EndIf
        Else
        	Alert("Problema na exclusão do pedido de venda "+_cPedido)
        	DisarmTransaction()
	    	Return
        EndIf
    Else
    	Alert("Problema na exclusão da Nota fiscal "+cNota+"-"+cSerie)
    	DisarmTransactionl()
    	Return	
    Endif
     
End transaction

Return(.t.)


Static Function eNFVDepf(cNota,cSerie)

Local aRegSD2 := {}
Local aRegSE1 := {}
Local aRegSE2 := {}
Local aPedido := {}

lMSErroAuto   := .f.

dbSelectArea("SD2")
SD2->(dbSetOrder(3))
IF SD2->(DbSeek(xFilial("SD2")+subs(cNota,1,9)+cSERIE)) //Marion 11/09/08 P10
	While SD2->D2_DOC = subs(cNota,1,9) .AND. SD2->D2_SERIE = cSerie
		AADD(aPedido,SD2->D2_PEDIDO)	
		//AADD(aRegSD2,Recno()) // Alex Borges - 04/05/15 - Chamado 321005
		SD2->(DbSkip())
		Loop
	End
Else
   Alert("Não existe nota relacionada! "+cNota)
   return{}
ENDIF

/*dbSelectArea("SE1")
SE1->(dbSetOrder(1))
IF SE1->(DbSeek(xFilial("SE1")+cSerie+subs(cNota,1,9)))
	While SE1->E1_NUM = subs(cNota,1,9) .AND. SE1->E1_PREFIXO = cSerie
		AADD(aRegSE1,Recno())
		SE1->(DbSkip())
		Loop
	End
ENDIF*/ //// Alex Borges - 04/05/15 - Chamado 321005
 
 //* Incluido por Cristiane 25/05/11 *     

//dbSelectArea("SE2")
//SE2->(dbSetOrder(1))
//IF SE2->(DbSeek(xFilial("SE2")+cSerie+subs(cNota,1,9)))
//	While SE2->E2_NUM = subs(cNota,1,9) .AND. SE2->E2_PREFIXO = cSerie
//		AADD(aRegSE2,Recno())
//		SE2->(DbSkip())
//	End
//ENDIF
      

dbSelectArea("SF2")
SF2->(dbSetOrder(1))
SF2->(DbSeek(xFilial("SF2")+subs(cNota,1,9)+cSerie)) 

If MACANDELF2("SF2",RECNO(),@aRegSD2,@aRegSE1,@aRegSE2)  //VALIDA A EXCLUSAO
	MADELNFS(aRegSD2,aRegSE1,aRegSE2,.F.,.F.,.T.)         //EFETUA A EXCLUSAO 
 	// Alex Borges 10/11/2014 - Chamado 308848 - Verifica se o cabecalho da Nota fiscal foi excluida 
 	SF2->(dbSetOrder(1))
	IF SF2->(dbSeek(xFilial("SF2")+subs(cNota,1,9)+cSerie))
	    Alert("Erro no estorno da NF de Venda: "+subs(cNota,1,9)+" da Serie "+cSerie+" verifique.","Aviso",.T.,4000)
		DisarmTransaction()
		Return ({})
	Endif
	//Verifica se os itens da Nota Fiscal foi excluída 
	dbSelectArea("SD2")
	SD2->(dbSetOrder(12))
	IF SD2->(dbSeek(xFilial("SD2")+subs(cNota,1,9)+cSerie))
	   	Alert("Erro no estorno dos itens da NF de Venda: "+subs(cNota,1,9)+" da Serie "+cSerie+" verifique.","Aviso",.T.,4000)     
		DisarmTransaction()
		Return ({})
	Endif
Endif
                              
If lMSErroAuto
   MostraErro()
   DisarmTransaction()
   Return ({}) //Alex Borges 10/11/2014 - Chamado 308848
EndIf 

Return aPedido



Static Function ePVDepf(_cVem)

Local _aCabPV := {}
Local _aItePV := {}

Private lMsHelpAuto := .T.  // se .t. direciona as mensagens de help
Private lMsErroAuto := .F.  // necessario a criacao, pois sera
_Sai:="C5_KM"
DbSelectArea("SC5")
IF !DbSeek(xFilial("SC5")+_cVem)
    Alert("Não existe pedido relacionado! "+_cVem)
    Return
Endif
U_AcertaSC9(SC5->C5_NUM)
DbSelectArea("SX3")
DbSetOrder(1)
If Dbseek('SC5')
   Do While !Eof() .And. SX3->X3_ARQUIVO=='SC5'
      If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL .AND. SX3->X3_VISUAL<>'V'  .And.!Alltrim(SX3->X3_CAMPO)$_Sai
 		 nY := aScan(_aCabPV,{|x| AllTrim(x[1])==Alltrim(SX3->X3_CAMPO)})
		 If nY == 0
		    aAdd(_aCabPV, {SX3->X3_CAMPO, &('SC5->'+ALLTRIM(SX3->X3_CAMPO)) , NIL})
		 EndIf
      EndIf 
      SX3->(dbSkip())
   End
Endif                              

_Sai:="C6_OPER" 
DbSelectArea("SC6")
DbSetOrder(1)
DbSeek(xFilial("SC6")+SC5->C5_NUM)
While !Eof() .and. SC6->C6_NUM=SC5->C5_NUM
//   If Reclock("SC6",.f.)
      SC6->C6_QTDEMP:=0
//      DbUnlock()
//   Endif
   
   DbSelectArea("SF4")
   DbSetOrder(1)
   DbSeeK(xFilial("SF4")+SC6->C6_TES)
   DbSelectArea("SB1")
   DbsetOrder(1)
   DbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
   DbSelectArea("SX3")
   DbSetOrder(1)
   If Dbseek('SC6')
    Do While !Eof() .And. SX3->X3_ARQUIVO=='SC6'
       If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL .AND. SX3->X3_CONTEXT<>'V' .And.!Alltrim(SX3->X3_CAMPO)$_Sai
		    aAdd(_aItePV, {SX3->X3_CAMPO, &('SC6->'+ALLTRIM(SX3->X3_CAMPO)) , NIL})
	   EndIf 
	   SX3->(dbSkip())
    End
   Endif
   DbSelectArea("SC6")   
   DbSkip()
End
//MSExecAuto({|x,y,z| MATA410(x,y,z)},_aCabPV,_aItePV,5)
//MATA410(_aCabPV,_aItePV,5) Alex Borges 10/11/2014 - Chamado 308848
MSExecAuto({|x,y,z| MATA410(x,y,z)},_aCabPV,_aItePV,5)

If lMsErroAuto
    MostraErro()
	DisarmTransaction()
	Break
	_lReturn	:=	.f.
Else
	DbSelectArea("SC5")
	IF DbSeek(xFilial("SC5")+_cVem)
	    Alert("Houve um problema da exclusão do pedido de venda "+_cVem+"!")
	    DisarmTransaction()
	    Return .F.
	Endif
	_lReturn	:=	.t.
EndIf

Return _lReturn


Static Function  eTrDepF(_cDoc)

//transferencia
Local aTransf:={}
Local _cNumLote
Local _clotectl
Local _cCodigo 
Local _cDescri 
Local _cUnidade
Local _cArmazem
Local _cLocaliz
Local _cNumSeq 
Local lTemReg:=.f.       
Aadd(aTransf ,  {_cDoc,dDataBase})
DbSelectArea("SD3")
DbsetOrder(8)
IF !DbSeek(xFilial("SD3")+_cDoc)
    Alert("Não existe Documento de transferência relacionado! "+_cDoc)
Else
  While !EOF() .and. SD3->D3_DOC=_cDoc
    If EMPTY(SD3->D3_ESTORNO) .and. SD3->D3_CF $"RE4/DE4"
      _cNumLote:= SD3->D3_NUMLOTE
      _clotectl:= SD3->D3_LOTECTL
      _cCodigo := SD3->D3_COD
      _cDescri := POSICIONE("SB1",1,xFilial("SB1")+SD3->D3_COD,"B1_DESC")
      _cUnidade:= SD3->D3_UM
      _cArmazem:= SD3->D3_LOCAL
      _cLocaliz:= SD3->D3_LOCALIZ
      _cNumSeq := SD3->D3_NUMSEQ
      SD3->(DbSkip())
      If SD3->D3_NUMSEQ=_cNumSeq
         lTemReg:=.t.
         Aadd(aTransf , {;
         "S",; //Estorno?
         _cCodigo,;
         _cDescri ,;
         _cUnidade,;
         _cArmazem,;
         _cLocaliz,;
         SD3->D3_COD,;
         POSICIONE("SB1",1,xFilial("SB1")+SD3->D3_COD,"B1_DESC") ,;
         SD3->D3_UM,;
         SD3->D3_LOCAL,;
         SD3->D3_LOCALIZ,;
         SD3->D3_NUMSERI,;
         _clotectl,; //lote
         _cNumLote,; //sublote
         SD3->D3_EMISSAO,;
         SD3->D3_POTENCI,; //potencia do lote
         SD3->D3_QUANT,;
         SD3->D3_QTSEGUM,; //Qtde2.Un.Medida
         SD3->D3_NUMSEQ,;
         SD3->D3_LOTECTL }) //lote
        Endif 
    Else
     SD3->(DbSkip())
    Endif
     SD3->(DbSkip())
  End	
Endif
If lTemReg
   lMSHelpAuto := .T.
   lMSErroAuto := .F.
   SX3->(DbSetOrder(1))
   MSExecAuto({|x| MATA261(x)},aTransf)
	
   If lMsErroAuto                     
      MostraErro() // Alex Borges 10/11/2014 - Chamado 308848
   	  DisarmTransaction()
      Return(.f.)
   EndIf       
Endif
Return (.t.)           


//Static Function eDisDepf(_cDoc) Alex Borges 10/06/2014 - Chamado 298390
Static Function eDisDepf(_cDoc,_cSerie,_cCliFor,_cloja)

// Efetua o estorno do endereçamento. Alex Borges 10/06/2014 - Chamado 298390
cItem     := ""
lReturn   := .T.
aCAB      := {}
aITENS 	  := {}
cQry      := ""         

IncProc("Efetuando estorno do endereçamento do documento de entrada...")

// Adriano Guedes chamado 298390  em 08/08/2014 
//----------------------------------------------------------------------------------------------
cQry += " SELECT * FROM "+RetSqlName("SDA")+" "
cQry += " WHERE DA_FILIAL = '"+xFilial("SDA")+"' "
cQry += " AND DA_DOC = '"+_cDoc+"' " 
cQry += " AND D_E_L_E_T_ <> '*' "  
cQry := CHANGEQUERY(cQry)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQry), 'TRBDA', .F., .T.)

DbSelectArea("TRBDA")	
TRBDA->(DbGotop())
	While !TRBDA->(eof())
		IF  TRBDA->DA_DOC = _cDoc .AND. TRBDA->DA_SERIE = _cSerie ;
			.AND. TRBDA->DA_CLIFOR = _cCliFor  .AND. TRBDA->DA_LOJA = _cloja 
			
			If TRBDA->DA_SALDO = 0
				aCAB  := {	{"DA_PRODUTO",TRBDA->DA_PRODUTO   , nil},;
							{"DA_LOCAL"  ,TRBDA->DA_LOCAL     , nil},;
		   					{"DA_NUMSEQ" ,TRBDA->DA_NUMSEQ    , nil},;
		   					{"DA_DOC"    ,TRBDA->DA_DOC 		, nil}} 
		   		
		   		DbSelectArea("SDB")									  
      			DbSetOrder(1)
      			If Dbseek(xFilial("SDB")+TRBDA->DA_PRODUTO+TRBDA->DA_LOCAL+TRBDA->DA_NUMSEQ)
         			aITENS:={{{"DB_ITEM"   , SDB->DB_ITEM   	, nil},;
         					  {"DB_LOCALIZ", SDB->DB_LOCALIZ    , nil},;
         					  {"DB_QUANT"  , SDB->DB_QUANT      , nil},;
         					  {"DB_DATA"   , dDataBase     		, nil},;
         					  {"DB_ESTORNO", "S"            	, nil}}}
						
					lMSErroAuto := .F.
		   			msExecAuto({|x,y,z|mata265(x,y,z)},aCab,aItens,4)// 4=estorno   // ajuste Adriano em 03/07/20134  variavel informada como aItensEst
			
					If lMsErroAuto
						MostraErro()
						DisarmTransaction()
						lReturn := .F.
						Break				    
					EndIf			 
			    EndIf
			EndIf
		EndIf
		TRBDA->(Dbskip())	
//----------------------------------------------------------------------------------------------------------------------------------		
	EndDo	
TRBDA->(dbCloseArea())// Alex Borges - 18/11/2014 - Chamado 308848    				
/*
// Distribuicao 
DBSELECTAREA("SDA")
DBSETORDER(2)
IF DBSEEK(XFILIAL("SDA")+_cDoc)
   While !Eof() .and. SDA->DA_DOC=_cDoc
      DbSelectArea("SDA")
      aCAB  :={{"DA_PRODUTO",SDA->DA_PRODUTO				, nil},;
					 		         {"DA_LOCAL"  ,SDA->DA_LOCAL 				, nil},;
									 {"DA_NUMSEQ" ,SDA->DA_NUMSEQ				, nil},;
									 {"DA_DOC"    ,SDA->DA_DOC					, nil}}
      DbSelectArea("SDB")									  
      DbSetOrder(1)
      If Dbseek(xFilial("SDB")+SDA->DA_PRODUTO+SDA->DA_LOCAL+SDA->DA_NUMSEQ)
         aITENS:={{{"DB_ITEM"   ,DB_ITEM   					, nil},;
         							  {"DB_ESTORNO", "S"                 	, nil},;
									  {"DB_LOCALIZ", DB_LOCALIZ                 	, nil},;
				                      {"DB_QUANT"  ,DB_QUANT           		, nil},;
						 			  {"DB_DATA"   ,dDataBase     				, nil}}}
							 
							nModuloOld  := nModulo
							nModulo     := 4
							lMSHelpAuto := .T.
							lMSErroAuto := .F.
							SX3->(DbSetOrder(1))
							msExecAuto({|x,y,z|mata265(x,y,z)},aCab,aItens,4)
							nModulo := nModuloOld
                            If lMsErroAuto
   	                           MostraErro()
	                           DisarmTransaction()
	                           
	                           Return .F.
                            EndIf
         Endif
         DbSelectArea("SDA")
         DbSetOrder(2)
         DbSkip()
   End   
Endif  
Return(.t.)*/

Return lReturn

Static Function eNEDepf(_cNota,_cSerie,_cFornec,_cLoja)

// Nota de entrada
Local aCab  :={}
Local aItens:={}
Local lReturn := .T.

lMsErroAuto := .f.
lMsHelpAuto := .t.

IncProc("Excluindo Nota fiscal de Retorno de Remessa.....")

DbSelectArea("SF1")
DbSetOrder(1)
   aCab := {	{"F1_TIPO"		,SF1->F1_TIPO			,NIL},;
	 			{"F1_FORMUL"	,SF1->F1_FORMUL		 	,NIL},;
				{"F1_DOC"		,SF1->F1_DOC 			,NIL},;
				{"F1_SERIE"		,SF1->F1_SERIE			,NIL},;
				{"F1_FORNECE"	,SF1->F1_FORNECE   		,NIL},;
				{"F1_LOJA"	    ,SF1->F1_LOJA     		,NIL}}
DbSelectArea("SD1")
DbSetOrder(1)
//If DbSeek(xFilial("SF1")+_cNota+_cSerie+_cFornec+_cLoja) // Alex Borges 10/11/2014 - Chamado 308848
If DbSeek(xFilial("SD1")+_cNota+_cSerie+_cFornec+_cLoja)
	While !Eof() .and. SD1->D1_FILIAL = xFilial("SD1") .and. ;
    	SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA=SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	  	
	  	aItens :={{	{"D1_COD"	,SD1->D1_COD		,NIL},;
		 			{"D1_PEDIDO",SD1->D1_PEDIDO	    ,NIL},;
					{"D1_ITEMPC",SD1->D1_ITEMPC	    ,NIL},;
					{"D1_LOCAL"	,SD1->D1_LOCAL		,NIL},;
					{"D1_UM"	,SD1->D1_UM    		,NIL},;
					{"D1_QUANT"	,SD1->D1_QUANT 		,NIL},;
					{"D1_VUNIT"	,SD1->D1_VUNIT 		,NIL},;
					{"D1_TOTAL"	,SD1->D1_TOTAL		,NIL}}}

		//EstInternos(SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ITEM) // Alex Borges 10/11/2014 - Chamado 308848
		If !EstInternos(SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ITEM)
			Alert("Houve um problema no estorno do movimento interno da nota fiscal "+SD1->D1_DOC+"!")	
			DisarmTransaction()
			Break
			Return .F.
		EndIf
		SD1->(DbSkip())
	End			

Endif

lMsErroAuto := .f.

//   MSExecAuto({|v,w,x,y,z| MATA103(v,w,x,y,z)},aCab,aItens,5,,) 
MSExecAuto({|x,y,z| MATA103(x,y,z)},aCab,aItens,5,,)    

If lMsErroAuto
	MostraErro()
	DisarmTransaction()
	lReturn := .F.
	//Return 
Else
	// Alex Borges 10/11/2014 - Chamado 308848 - Verifica se o cabecalho da Nota fiscal foi excluida 
 	dbSelectArea("SF1")
 	SF1->(dbSetOrder(1))
	IF SF1->(dbSeek(xFilial("SF1")+_cNota+_cSerie+_cFornec+_cLoja))
	    Alert("Erro no estorno da NF de entrada: "+_cNota+" da Serie "+_cSerie+" verifique.","Aviso",.T.,4000)
		DisarmTransaction()
		Return .F.
	Endif
	//Verifica se os itens da Nota Fiscal foi excluída 
	dbSelectArea("SD1")
	SD1->(dbSetOrder(1))
	IF SD1->(dbSeek(xFilial("SD1")+_cNota+_cSerie+_cFornec+_cLoja))
	   	Alert("Erro no estorno dos itens da NF de entrada: "+_cNota+" da Serie "+_cSerie+" verifique.","Aviso",.T.,4000)     
		DisarmTransaction()
		Return .F.
	Endif
Endif

		
Return lReturn


Static function EstInternos(_cNotaRet,_cSerRet,_cItemRet)

Local _aMata := {}
Local _cOrigem := xFilial("SD3") + _cNotaRet + _cSerRet + _cItemRet

IncProc("Estornando Movimento Interno....")

DbSelectArea("SD3")
//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
//DbSetOrder(15)
SD3->(dbOrderNickName("D3ORIGEM"))
If DbSeek(xFilial("SD3") + _cOrigem)

   _aMata:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
             {"D3_DOC"        ,SD3->D3_DOC ,nil},;
             {"D3_COD"        ,SD3->D3_COD ,nil},;
             {"INDEX"         ,2   	    	,nil}}

   lMSErroAuto := .F.
   lMSHelpAuto := .T.
   MSEXECAUTO({|x,y|MATA240(x,y)},_aMata,5)

   If lMsErroAuto
      MostraErro()
      Return .F.
   EndIf

   If lMSErroAuto
      Return (.F.)
   EndIf

endif   
                 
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
cPerg := PADR(cPerg,10) //Marion 11/09/08 P10
aRegs := {}
//
AADD(aRegs,{cPerg,"01","Data de"             ,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data ate"            ,"","","mv_ch2","D",08,0,0,"G","","mv_par02",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Codigo Onsite"       ,"","","mv_ch3","C",08,0,0,"G","","mv_par03",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})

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