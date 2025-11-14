#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
#DEFINE MAXGETDAD 99999
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT19  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Transferencia de Etiqueta	                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.   		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA              			  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar     ณ14/06/08ณGravacao de devolucoes e sucata na tabela PBB ณฑฑ
ฑฑณMarion         ณ15/10/08ณExtratificacao de Sucatas                     ณฑฑ
ฑฑณLuiz Cesar     ณ03/02/09ณCorrecao tabela PBB                           ณฑฑ
ฑฑณLuiz Cesar     ณ07/04/09ณAjuste Busca Devolucoes                       ณฑฑ
ฑฑณLuiz Cesar     ณ29/03/10ณProjeto importacao de latas                   ณฑฑ
ฑฑณCristiane      ณ04/12/12ณNao permitir exclusao de apuracaoX NF-242688  ณฑฑ
ฑฑณAdriano Guedes ณ24/04/14ณchamado 294366 - validacao valores digitados  ณฑฑ
ฑฑณAdriano Guedes ณ18/06/14ณchamado 298836 - Periodo ONsite na tela       ณฑฑ
ฑฑณAlex Borges    ณ05/09/14ณChamado 304123 - Correcao de erro qdo o proc. ณฑฑ
ฑฑณ               ณ        ณ possui apenas uma etiqueta.                  ณฑฑ
ฑฑณAdriano Guedes ณ12/09/14ณchamado 305034 - Rollback de versao ch 304123 ณฑฑ
ฑฑณ               ณ        ณ Falha na geracao da tabela PBB               ณฑฑ
ฑฑณAdriano Guedes ณ17/09/14ณ CH 304123 erro na sucata sem consumo de      ณฑฑ
ฑฑณ               ณ        ณ preparacao com apenas uma etiqueta           ณฑฑ
ฑฑณAlex Borges    ณ02/12/14ณChamado 310668. Na tela de preparacao o descriณฑฑ
ฑฑณ               ณ        ณtivo dos campos estavam errados.              ณฑฑ
ฑฑณAlex Borges    ณ27/02/18ณChamado 362811. Protheus 12. Ajuste de tela   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User function ALUFAT19()

U_ALUFAT11(.F.)
Private cArqTrb3  := CriaTrab(NIL,.F.) //
Private cArqTrb4  := CriaTrab(NIL,.F.) //
Private _cPerg:="CRWE78"
Private _oDlg1
Private aRotina:={}
Private _nOpca	  := 0
Private _cStaPesq := "P" // STATUS DO PB7 PARA FECHAMENTO DA LINHA POS APURACAO
Private _cCodOns  := CriaVar("PB8_CODONS",.F.)
Private _cSituaca := CriaVar("PB8_STATUS",.F.)
Private _cCODLIN  := CriaVar("PB8_CODLIN",.F.)
Private _cCODPRO  := CriaVar("PB8_CODPRO",.F.)
Private _nQtdEnv,_cStatus
Private _cMarca    := Getmark()
Private _cMotSuc := ""
Private _aCores := {{'PB8_STATUS = "P"', 'BR_VERDE' },;    //PENDENTE
                    {'PB8_STATUS = "A"', 'BR_AZUL'},;      //APURADO
                    {'PB8_STATUS = "E" .AND. PB8_QTDCON=0', 'BR_MARROM'},;   //FINALIZADO
                    {'PB8_STATUS = "E"', 'BR_AMARELO'},;  // AGUARDANDO FATURAR
                    {'PB8_STATUS = "F"', 'BR_VERMELHO' }} //FATURADO
                    
Private cMarca	 := GetMark()

Private aCampos	:= {{"PB8_OK"        ,"C",02,0 },;
{"PB8_FILIAL" ,"C",02,0 },;
{"PB8_NUMPRC" ,"C",06,0 },;
{"PB8_NUMPRE" ,"C",06,0 },;
{"PB8_CODLIN" ,"C",06,0 },;
{"PB8_CODONS" ,"C",08,0 },;
{"PB8_CODPRO" ,"C",15,0 },;
{"PB8_DESCRI" ,"C",30,0 },;
{"PB8_DTFECH" ,"D",8,0 },;
{"PB8_HRFECH" ,"C",10,0 },;
{"PB8_STATUS" ,"C",1,0 },;
{"PB8_QTDENV" ,"N",14,3 },;
{"PB8_QTDCON" ,"N",14,3 },;
{"PB8_QTDSUC" ,"N",14,3 },;
{"PB8_QTDDEV" ,"N",14,3 }}

/*Private _aCampos2 := {	 {"PB8_OK",,"Ok",""},;
{"PB8_STATUS" ,,"Status     ","@X"}    ,;
{"PB8_NUMPRC" ,,"N.Proc.Fech.","@X"} ,;
{"PB8_NUMPRE" ,,"N.Proc.Fatu.","@X"} ,;
{"PB8_CODLIN" ,,"Linha Produ็ใo","@X"}   ,;
{"PB8_CODPRO" ,,"Produto","@X"}    ,;
{"PB8_CODONS" ,,"Cod.On Site","@X"}    ,;
{"PB8_DESCRI" ,,"Descri็ใo","@X"}    ,;
{"PB8_DTFECH" ,,"Data Fechto","@X"}    ,;
{"PB8_HRFECH" ,,"Hora Fechto","@X"}    ,;
{"PB8_QTDENV" ,,"Qtd Enviada","@E 9,999,999,999.999"},;
{"PB8_QTDCON" ,,"Qtd Sucata","@E 9,999,999,999.999"},;
{"PB8_QTDSUC" ,,"Qtd Faturada","@E 9,999,999,999.999"},;
{"PB8_QTDDEV" ,,"Qtd Fracionada","@E 9,999,999,999.999"}}*/ //Alex Borges - 02/12/14 - Chamado 310668

//Alex Borges - 02/12/14 - Chamado 310668
Private _aCampos2 := {	{"PB8_OK"     , ,"Ok"             ,""}                    ,;
						{"PB8_STATUS" , ,"Status"         ,"@X"}                  ,;
						{"PB8_NUMPRC" , ,"N.Proc.Fech."   ,"@X"}                  ,;
						{"PB8_NUMPRE" , ,"N.Proc.Fatu."   ,"@X"}                  ,;
						{"PB8_CODLIN" , ,"Linha Produ็ใo" ,"@X"}                  ,;
						{"PB8_CODPRO" , ,"Produto"        ,"@X"}                  ,;
						{"PB8_CODONS" , ,"Cod.On Site"    ,"@X"}                  ,;
						{"PB8_DESCRI" , ,"Descri็ใo"      ,"@X"}                  ,;
						{"PB8_DTFECH" , ,"Data Fechto"    ,"@X"}                  ,;
						{"PB8_HRFECH" , ,"Hora Fechto"    ,"@X"}                  ,;
						{"PB8_QTDENV" , ,"Qtd Enviada"    ,"@E 9,999,999,999.999"},;
						{"PB8_QTDCON" , ,"Qtd Consumida"  ,"@E 9,999,999,999.999"},;
						{"PB8_QTDSUC" , ,"Qtd Sucata"     ,"@E 9,999,999,999.999"},;
						{"PB8_QTDDEV" , ,"Qtd Devolvida"  ,"@E 9,999,999,999.999"}}

Private lMarca:=.F.
Private    _nItens:=0
Private  _cStrUsu := ""
Private lEtqUni   := .F.  // Etiqueta unica,   Adriano Guedes  chamado 304123 em 19/09/14, trata sucata para processo com apenas uma etiqueta

_cSituaca:=""

Dbselectarea("PB8")
aRotina := { {"Localizar"   ,'AxPesqui',0,1},;
             {"Apurar", 'U_fApuFech("Apura")',0,2},;
             {"Preparar",'U_CRWFFEC("P")',0,3},;
             {"Estorna Prep",'U_CRWFFEC("E")',0,3},;
             {"Legenda",'U_LEGENDBRW',0,4}}
             
cCadastro := OemtoAnsi("Fechamento")

_cStrUsu := ""
DbSelectArea("PBA")
DbSetOrder(2)
DbSeek(xFilial("PBA") + __cUserID)
Do While !Eof() .and. PBA->PBA_CODUSU == __cUserID
   _cStrUsu += PBA->PBA_CODONS + ","
   DbSelectArea("PBA")
   DbSkip()
Enddo   

dbSelectArea("PB8")
// Adriano Guedes  em  18/06/2014  chamado 298836 -------------------------------------------------------------------------------------------------
_cFiltro := "PB8_FILIAL==xFilial('PB8') .AND. PB8_CODONS $ '" + _cStrUsu + "'.AND. (!EMPTY(PB8_NUMPREP).OR. PB8_DTFECH >= (DDATABASE-"+cValToChar(GetMv("CE_PERPRP"))+"))"    
//-------------------------------------------------------------------------------------------------------------------------------------------------
MsFilter(_cFiltro)
mBrowse(6, 1, 22, 75, "PB8",,,,,, _aCores)
MsFilter()
dbSelectArea("PB8")
RetIndex("PB8")
dbSetOrder(1)

Return                    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVERPRODUTO บAutor  ณLuiz Cesar         บ Data ณ  29/03/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Individualiza Produto (Interno Crown / Externo)            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerProduto()

Local _cReturn := ""
Local _cPerg   := "ALFAT19PRD"

PutSx1(_cPerg,"01","Escolha tipo de Produto","","","mv_cha","N",01,0,0,"C","","   ","","","mv_par01","Interno (40209)","","","","Externo (43209)","","","","","","","","","","","",{"",""},{},{})

If pergunte(_cPerg,.T.)

    If mv_par01 = 2 //Produto externo busca parametro
		_cReturn := GETMV("CE_PRODEXT") 
	else
	    _cReturn := GETMV("CE_PRODINT")	
    Endif

Endif

Return(_cReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCRWFFECH  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processo de Fechamento                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User function CRWFFEC(_cVem)

Local _cQuery	:= ""
local lInverte	:= .F.
Local _nSaldo := 0
Private _nVez:=0

// Luiz Cesar - 29/03/2010 - Verifica se o produto e externo ou interno na permite fechamento de ambos

Private _cProdext := ""

*--------------------------------------------------------------* 
*  Alterado por Cristiane - 04/12/2012                                 *
*--------------------------------------------------------------*                        
if _cVem = "E"
   If SELECT("FPB6")<>0          
    	FPB6->(DbCloseArea())
   EndIf
   _CQNOTA := " SELECT PB6_NFRETS, PB6_PRCSUC FROM "+RETSQLNAME('PB6')+" PB6 "
   _CQNOTA += " WHERE PB6.PB6_FILIAL =  '" + xFilial('PB6')+"' "
   _CQNOTA += " AND   PB6.PB6_CODONS ='"+PB8->PB8_CODONS +"'"
   _CQNOTA += " AND   PB6.PB6_NUMPRC='" + PB8->PB8_NUMPRC +"'"
   _CQNOTA += " AND PB6.D_E_L_E_T_ <> '*'"
   _CQNOTA += " AND PB6_PRCSUC <> ' '"
   _CQNOTA += " AND PB6_NFRETS <> ' '"   
   _CQNOTA  := ChangeQuery(_CQNOTA)
   DbUseArea( .T., "TopConn", TCGenQry(,,_CQNOTA), "FPB6", .F., .F. )
   FPB6->(dbgotop())
   while FPB6->(!eof())
       	MsgStop("Nota Fiscal - "+PB6_NFRETS+" . Estornar a NF de Sucata!!!")
        FPB6->(dbskip())
        Return
   Enddo
endif   
*--------------------------------------------------------------*                        

if _cVem = "P"
   _cProdext := VerProduto()
endif   

U_CrwFFil(_cVem)

Private oDlg1
Private aRotina:={}
private cArqTrb3  := CriaTrab(NIL,.F.) //"PFIN013"
Private _nOpca	  := 0
Private _aButton   := {}
Private nUsado	  := 0
Private cMarca    := Getmark()
Private aHeader	  := {}
Private aCols
Private aSize  	  := MsAdvSize(,.F.,400)
Private aObjects  := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo     := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj   := MsObjSize( aInfo, aObjects, .T. )
Private aButton   := {}
Private _nQtdSal  := CriaVar("PB8_QTDENV")
Private _oPrepFat
Private lButton  := .F.
Private lMarca	:=.F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montando Tela                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
linverte	:=.f.
_lRet:= .T.

While _lRet
	
	define msDialog oDlg1 title If(_cVem="E","Estorno do ","Rotina de ")+'Fechamento' from 00,00 to 680,1024 pixel
	
	oMark:=MsSelect():New("FECH","PB8_OK","",_aCampos2,@lInverte,@cMarca,{035, 010, 270, 500},,,,,_aCores)
	oMark:bMark:= {|| FECHMark(_cMarca,lInverte)}
//	oMark:oBrowse:bAllMark := {||RDMarkAll( cAlias, oMark, _cMarca, "PB8_OK" )}
	oMark:oBrowse:bAllMark := {||RDMarkAll( "FECH", oMark, _cMarca, "PB8_OK" )}
	oMark:oBrowse:lhasMark = .T.
	oMark:oBrowse:lCanAllmark := .F.
	
	_nOpca    := 0
		
	If !lButton
		aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )
		lButton := .T.
	EndIf
	ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||iif(VldTela(),(_nOpca:=1,oDlg1:End()),oDlg1:refresh())},{||(_nOpca:=0, oDlg1:End())},,_aButton)
	If _nOpca == 0
		Exit
	EndIf

    _fPreFatu(_cVem)
    U_CrwFFil(_cVem)
EndDo

If SELECT("TPB8")<>0
	TPB8->(dbclosearea())
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fPreFech บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PREPARACAO PARA FATURAMENTO                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function _fPreFatu(_cFuncao)

Local   _nConta := 0 // Adriano Guedes chamado 304123  17/09/2014 Soma Prx numeracao para cada preparacao selcionada FECH->OK
Local   _nRecno := FECH->(Recno())
Local   _cTexto := ""
Private _cFuncao,_cStaPesq,_cStaMuda

// Status que sera Pesquisado se Estorno ou Preparacao
If _cFuncao=="P" // Se PREPARA Pesquisa Status A-Apurado e muda para E-Espera faturamento
	_cStaPesq := "A"
	_cStaMuda := "E"
   If SELECT( "TRBNUM")<>0
      	 TRBNUM->(DbCloseArea())
   EndIf 
   _cQueryN  := "SELECT MAX(PB8_NUMPRE) PROXNUM FROM " + RetSqlName("PB8") 
   _cQueryN  += " WHERE PB8_FILIAL = '" + xFilial("PB8") + "'"
   _cQueryN  += " AND   D_E_L_E_T_ = ' '"
   _cQueryN  := ChangeQuery(_cQueryN)
   DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
   _cNumpre  :=       Strzero(Val(TRBNUM->PROXNUM)+1,6)
ElseIf _cFuncao=="E" // Se Estorno Pesquisa Status E-Espera faturamento e muda para A-Apurado
	_cStaPesq := "E"
	_cStaMuda := "A"
	_cNumpre  := ""
EndIf

FECH->(dbGotop())

While !FECH->(EOF())
	If !Empty(FECH->PB8_OK) 
	
        DbSelectArea("PB8")
		PB8->(dbSetOrder(1)) 
		If PB8->(dbSeek(xFilial("PB8")+FECH->(PB8_CODONS+PB8_CODLIN+PB8_CODPRO+PB8_NUMPRC)))
			RecLock("PB8",.F.)
			PB8->PB8_DTPREP := If(FECH->PB8_STATUS = "A",dDatabase,ctod("//"))
			PB8->PB8_HRPREP := If(FECH->PB8_STATUS = "A",Time(),"")
			PB8->PB8_USUPRE := If(FECH->PB8_STATUS = "A",Substr(cUsuario,7,15),"")
			PB8->PB8_STATUS :=_cStaMuda
			PB8->PB8_NUMPRE := Strzero(Val(_cNumpre)+_nConta,6)  //_cNumpre + _nConta // NUMERO DO PROCESSO DE NOTA
			MsUnLock()
		EndIf
	   
		_nConta++   // Adriano Guedes chamado 304123  17/09/2014 Soma numeracao para cada preparacao na selecao de mais de um processo
	
	EndIf
	DbSelectArea("FECH")
	FECH->(dbSkip())
	
EndDo

FECH->(dbGoto(_nRecno))
Return   

**********************************************************************************
Static Function _fLegFech()
**********************************************************************************
BrwLegenda("FECHAMENTO","legenda",{;
{"BR_AZUL","APURADO"},;
{"BR_AMARELO","AGUARDANDO FATURAR"}})

Return(.T.)


User Function LEGENDBRW()

BrwLegenda("FECHAMENTO","Legenda",{	{"BR_VERDE"		,"PENDENTE"   },;
									{"BR_AZUL"		,"APURADO"},;
									{"BR_AMARELO"	,"AGUARDANDO FATURAR"},;
									{"BR_VERMELHO"	,"FATURADO"},;
									{"BR_MARROM" 	,"FINALIZADO" }})      

Return(.T.)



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
static Function FECHMark(cMarca,lInverte)


If IsMark("PB8_OK",cMarca,linverte)
   _nItens--
Else
   lMarca:=.T.
   _nItens++
Endif

oMark:oBrowse:Refresh()

Return( .T. )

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


If !(lMarca .or. _nItens>0)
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
ฑฑบPrograma  ณGEIsHora  บAutor  ณRafael Rodrigues    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o horario passado como parametro eh valido.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fQueryFech(_cVem)

Local cQuery := "" 

_cStrUsu := ""
DbSelectArea("PBA")
DbSetOrder(2)
DbSeek(xFilial("PBA") + __cUserID)
Do While !Eof() .and. PBA->PBA_CODUSU == __cUserID
   _cStrUsu += "'" + PBA->PBA_CODONS + "',"
   DbSelectArea("PBA")
   DbSkip()
Enddo   
_cStrUsu := Substr(_cStrUsu,1,len(_cStrUsu)-1)

If SELECT("FPB8")<>0          
	FPB8->(DbCloseArea())
EndIf

CQUERY := " SELECT PB8.* FROM "+RETSQLNAME('PB8')+" PB8 "
CQUERY += " WHERE PB8.PB8_FILIAL =  '" + xFilial('PB8')+"' "
CQUERY += " AND   PB8.PB8_CODONS IN("  + _cStrUsu + ")"
If _cVem="P"
// Luiz Cesar - 29/03/2010 - Verifica se o produto e externo ou interno na permite fechamento de ambos
   if  _cProdExt <> ""
       CQUERY += " AND SUBSTR(PB8.PB8_CODPRO,1,2) IN " + FormatIn(_cProdext,";")
   endif   

   CQUERY += " AND PB8.PB8_STATUS = 'A' "
Else
   CQUERY += " AND PB8.PB8_STATUS = 'E'  "
Endif
// Adriano Guedes------------------------------
CQUERY += " AND PB8_DTFECH >= '"+dtos(ddatabase - GETMV("CE_PERPRP"))+"'
//---------------------------------------------
CQUERY += " AND PB8_QTDENV <> 0 "
CQUERY += " AND PB8.D_E_L_E_T_ <> '*' "
CQUERY += " ORDER BY PB8.PB8_FILIAL,PB8.PB8_CODLIN,PB8.PB8_CODPRO,PB8.PB8_NUMPRC"

cQuery := CHANGEQUERY(cQuery)

TcQuery cQuery ALIAS FPB8 NEW

TcSetField("FPB8", "PB8_DTFECH", "D", 8, 0)

Return


User Function CrwFFil(_cVem)

_fQueryFech(_cVem)

If SELECT("FECH")<>0
	FECH->(DbCloseArea())
	Ferase(cArqTrb3+OrdBagExt())
EndIf

_cChave  := "PB8_NUMPRE+PB8_CODLIN+PB8_CODPRO""
dbcreate(cArqTrb3,aCampos)
dbUseArea(.T.,,cArqTrb3,"FECH",.F.,.F.)

IndRegua("FECH",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

FPB8->(dbgotop())
while FPB8->(!eof())
	
	FECH->(RecLock("FECH",.T.))
	FECH->PB8_CODONS 	:= FPB8->PB8_CODONS
	FECH->PB8_CODLIN 	:= FPB8->PB8_CODLIN
	FECH->PB8_CODPRO 	:= FPB8->PB8_CODPRO
	FECH->PB8_DESCRI	:= POSICIONE("SB1",1,xFilial("SB1")+FPB8->PB8_CODPRO,"B1_DESC")
	FECH->PB8_STATUS    := FPB8->PB8_STATUS
	FECH->PB8_NUMPRC    := FPB8->PB8_NUMPRC
	FECH->PB8_NUMPRE    := FPB8->PB8_NUMPRE
	FECH->PB8_DTFECH	:= FPB8->PB8_DTFECH
	FECH->PB8_HRFECH 	:= FPB8->PB8_HRFECH
	FECH->PB8_QTDENV 	:= FPB8->PB8_QTDENV
	FECH->PB8_QTDSUC	:= FPB8->PB8_QTDSUC
	FECH->PB8_QTDDEV 	:= FPB8->PB8_QTDDEV
	FECH->PB8_QTDCON 	:= FPB8->PB8_QTDCON
	FECH->(MsUnlock())
	
	FPB8->(dbskip())
	
Enddo

FPB8->(dbCloseArea())

FECH->(DBGOTOP())

If _nvez>0
	oMark:obrowse:Refresh(.t.)
	oDlg1:Refresh(.t.)
EndIf

//_nVez++
Return
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ RDMarkAllณ Autor ณ Antonio Domingos      ณ Data ณ 01/10/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Inverter a marca para todos regitros marcados/desmarcados. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ bAllMark:={|| RdMarkAll(cAlias,_oMark, _cMarca, cCp_oMark)}ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ณฑฑ
ฑฑณ          ณ _oMark  := Objeto RDMarkBrowse.                            ณฑฑ
ฑฑณ          ณ _cMarca := _cMarca ( _cMarca:=GetMark() ).                 ณฑฑ
ฑฑณ          ณ cCp_oMark := Campo de controle ex: E1_OK.                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ _oMark:obrowse:bAllMark                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso    ณ RDSelect()					                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RDMarkAll( cAlias, _oMark, _cMarca, cCp_oMark )
Local nRecno    := FECH->(Recno())
lMarca:=.F.

FECH->(DbGoTop())
Do While !FECH->(Eof())
	FECH->(RecLock("FECH",.F.))
	If Empty(FECH->PB8_OK)
		FECH->PB8_OK := _cMarca
		lMarca:=.T.
	Else
		FECH->PB8_OK := " "
	EndIf
	FECH->(MsUnlock())
	FECH->(DbSkip())
EndDo
FECH->(DbGoTo(nRecno))

_oMark:obrowse:Refresh()

Return( .T. )








*************************************************************************************************************************************************




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfApuFech   บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para executar a apura็ใo do fechamento das linhas de   บฑฑ
ฑฑบ          ณprodu็ใo                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fApuFech()

Local    _aStatus := {}
Local    oApura,oEstorna,oSair

If !PB8_STATUS $"PA"
   Alert("Status Invแlido p/ Apura็ใo!!")
   Return
Endif

Private _cMarca    := Getmark()
Private _lInverte	:= .F.
Private _cCombo := ""
Private lRet  := .T.
Private lRetP := .T.
Private	_nQtdEnv := PB8->PB8_QTDENV //Quantidade Enviadas
Private	_nQtdCon := PB8->PB8_QTDCON      // Quantidade Consumidas
Private	_nQtdDev := PB8->PB8_QTDDEV         // Quantidade Devolvidas
Private  _nSQtdDev:=0 
Private  _ndSQtdDev:=0 
Private _nQtdSuc := PB8->PB8_QTDSUC       // Quantidade de Sucatas
Private _nQtdSal := PB8->PB8_QTDENV - PB8->PB8_QTDSUC - PB8->PB8_QTDDEV - PB8->PB8_QTDCON
Private _oCRW78
Private _cFicha:= PB8->PB8_FICHA
Private _cCadastro := If(PB8->PB8_STATUS='A',"Estorno da ","")+"Apura็ใo do Movimento"
Private  _ndSQtdsuc:=0 
Private cArqTrb5:=CriaTrab(NIL,.F.)
Private _nSQtdSUC   :=0

If _nQtdSal = 0 .and. PB8->PB8_STATUS <> 'A'
	MsgStop("Quantidade Enviada "+Str(_nQtdEnv,9,0)+" Invแlida, igual a Zero!!!","Atencao!!!")
	Return
EndIf

define Dialog _oCRW78 title _cCadastro from 020,001 to 350,350 pixel

@ 015,015 Say OemToAnsi("F.de Produ็ใo.......:") Size 050,030 OF _oCRW78 PIXEL
@ 015,070 MsGet _cFicha   WHEN If(!PB8->PB8_STATUS='A',.t.,.f.) SIZE 70,9 OF _oCRW78 PIXEL

@ 030,015 Say OemToAnsi("Qtde Enviadas.....:") Size 050,030 OF _oCRW78 PIXEL
@ 030,070 MsGet _nQtdEnv Picture "@E 999,999.999" WHEN .F. SIZE 70,9 OF _oCRW78 PIXEL

@ 045,015 Say OemToAnsi("Qtde Consumidas:") Size 050,030 OF _oCRW78  PIXEL
@ 045,070 MsGet _nQtdCon Picture "@E 999,999.999" WHEN If(!(Empty(_cFicha).OR.PB8->PB8_STATUS='A'),.t.,.f.) Valid U_fCalc78() .And. fVldQtd("C") SIZE 70,9 OF _oCRW78 PIXEL

@ 060,015 Say OemToAnsi("Qtde Devolvidas..:") Size 050,030 OF _oCRW78   PIXEL
@ 060,070 MsGet _nQtdDev Picture "@E 999,999.999" WHEN If(!(Empty(_cFicha).OR.PB8->PB8_STATUS='A'),.t.,.f.) Valid U_fCalc78() .And. fVldQtd("D") .And. fContDev(_nQtdDev) SIZE 70,9 OF _oCRW78 PIXEL

@ 075,015 Say OemToAnsi("Qtde Sucata.........:") Size 050,030 OF _oCRW78   PIXEL
@ 075,070 MsGet _nQtdSuc Picture "@E 999,999.999" WHEN  .F. SIZE 70,9 OF _oCRW78 PIXEL

@ 090,015 Say OemToAnsi("Saldo...................:") Size 050,030  OF _oCRW78  PIXEL
@ 090,070 MsGet _nQtdSal Picture "@E 999,999.999" When .F. SIZE 70,9 OF _oCRW78 PIXEL

If PB8->PB8_STATUS='P'
   @ 125,030 BUTTON oApura    PROMPT "Apura"    SIZE 040,12 ACTION _fApuraMov("A")           OF _oCRW78 PIXEL  //"Apura"
Else
   @ 125,030 BUTTON oEstorna PROMPT "Estorna" SIZE 040,12 ACTION _fApuraMov("E")           OF _oCRW78 PIXEL  //"Estorna"
Endif
@ 125,100 BUTTON oSair       PROMPT "Sair"      SIZE 040,12 ACTION _fFechaApu(_oCRW78,"TDEV") OF _oCRW78 PIXEL  //"Sair"

Activate Dialog _oCRW78 CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fCalc78   บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Calcular o Saldo da Apuracao das linhas de        บฑฑ
ฑฑบ          ณprodu็ใo - Saldo = Enviadas-Consumidas-Devolvidas-Sucatas     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function fCalc78()

Local _lRet := .t.  


_nQtdSuc:=_nQtdEnv - _nQtdCon - _nQtdDev

_nQtdSal := _nQtdEnv - _nQtdCon - _nQtdSuc - _nQtdDev

DlgRefresh()
Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fVldQtd    บAutor  ณLuiz Cesar          บ Data ณ  19/03/008  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Validar Quantidades digitadas na apuracao         บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fVldQtd(_cPar)

Local _lRet := .t.  

if _cPar ="D" .AND. (_nQtdDev > _nQtdEnv)
   _lRet := .f.
   Alert("A devolucao deve ser menor igual a quantidade enviada !!!")
elseif  _nQtdCon > (_nQtdEnv - _nQtdDev)
   _lRet := .f.
   Alert("Quantidade deve ser menor igual a diferenca entre enviadas e consumidas!!!")
endif
           
if _cPar ="C" .AND. (_nQtdCon > (_nQtdEnv - _nQtdDev))
   _lRet := .f.
   Alert("A quantidade consumida deve ser superior ou igual a diferenca entre enviadas e devolvidas")
endif

DlgRefresh()
Return(_lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fApuraMov  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para Calcular o Saldo da Apuracao das linhas de        บฑฑ
ฑฑบ          ณprodu็ใo - Saldo = Enviadas-Consumidas-Devolvidas-Sucatas     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fApuraMov(_cTpApu)

Local _cStApu

If !Empty(PB8->PB8_DTFATU)  //FATURADO, caso aguem fature enquanto estava na tela
  Alert("Este item foi faturado, favor verificar!!")
  Return
Endif

If !Empty(PB8->PB8_DTPREP)  //PREPARADO, caso aguem prepare enquanto estava na tela
  Alert("Este item foi preparado p/ faturamento,  favor verificar!!")
  Return
Endif

If (_nQtdSal <> 0 .OR._nQtdSuc<0) .And. _cTpApu=="A"
   If _nQtdSal <> 0
	   Alert("O saldo tem que estar zerado, Favor refazer o processo.")
   Endif 
   If _nQtdSuc < 0
	   Alert("A quantidade da sucata esta negativa, Favor refazer o processo.")
   Endif 
   Return .F.
EndIf

If MsgYesNo("CONFIRMA ?","AVISO")
ELSE
   Return
ENDIF

If _nQtdSuc > 0 .And.  _cTpApu=="A"
   //********************************
   // Incluido por Marion em 15/10/08
   //********************************   
   //M_Suc_HFI("Motivos de Sucata","ZD")
   _cMotSuc := MV_PAR12
   //********************************   
Endif
//-------------------------------------------------------------------------------
// Adriano Guedes 25/04/2014 chamado 294366 ( valida caso seja Apura็ao(A) e nao
//  tenha marcado as diferencas nas etiquetas (varialvel _nSQtdDev )
//-------------------------------------------------------------------------------
If _cTpApu=="A"
  If _nQtdDev<>_nSQtdDev
    Alert("Falta ajustar a quantidade em devolu็ใo !!!! ")
    Return .F.
  Endif
Endif  
//-------------------------------------------------------------------------------
RecLock("PB8",.F.)
If _cTpApu=="A" // Apurar
	_cStApu:="A" // Muda Status para A=Apurado
	RecLock("PB8",.F.)
	PB8->PB8_FICHA:=_cFicha
	PB8->PB8_DTAPUR := dDatabase  
	PB8->PB8_HRAPUR := Time()
	PB8->PB8_USUAPU := Substr(cUsuario,7,15)
	PB8->PB8_QTDCON := _nQtdCon
	PB8->PB8_STATUS := _cStApu
	MsUnLock()
Endif

If _nQtdDev > 0 .OR._cTpApu=="E"
   If !_DevolEti(_cTpApu)    // Executada a gravacao dos arquivos PB5 e PB6
      Return
   Endif
Endif   

If _nQtdSuc > 0 .OR._cTpApu=="E"
   If !_SucataEti(_cTpApu)     // Executada a gravacao dos arquivos PB5 e PB6
      Return
   Endif
Endif

If _cTpApu=="E"  //Estornar
   _cStApu:="P" // Retorna Status para P=Pendente
   _nQtdCon:=_nQtdDev:=_nQtdSuc:=0 //Zera os itens alvo de altera็ใo
   RecLock("PB8",.F.)
   PB8->PB8_FICHA:= ""
   PB8->PB8_DTAPUR := ctod("//")
   PB8->PB8_HRAPUR := ""
   PB8->PB8_USUAPU := ""    
   PB8->PB8_QTDCON := 0
   PB8->PB8_QTDDEV := 0
   PB8->PB8_QTDSUC := 0
   PB8->PB8_STATUS := _cStApu
   MsUnLock()
Else
   //Emite Relatorio da Apura็ใo
   u_ALUFAT40({PB8->PB8_CODONS,PB8->PB8_CODLIN ,PB8->PB8_CODLIN ,PB8->PB8_CODPRO,PB8->PB8_CODPRO,CTOD("//"),PB8->PB8_DTFECH,PB8->PB8_NUMPRC,PB8->PB8_NUMPRC}  )
Endif 
_fFechaApu(_oCRW78,"TDEV")

Return


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ RDMarkAllณ Autor ณ Antonio Domingos      ณ Data ณ 01/10/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Inverter a marca para todos regitros marcados/desmarcados. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ bAllMark:={|| RdMarkAll(cAlias,_oMark, _cMarca, cCp_oMark)}ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ณฑฑ
ฑฑณ          ณ _oMark  := Objeto RDMarkBrowse.                            ณฑฑ
ฑฑณ          ณ _cMarca := _cMarca ( _cMarca:=GetMark() ).                 ณฑฑ
ฑฑณ          ณ cCp_oMark := Campo de controle ex: E1_OK.                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ _oMark:obrowse:bAllMark                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso    ณ RDSelect()					                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Static Function fContDev()

IF _nQtdDev=0 
   Return(.t.)
Endif
_ndSQtdDev:=_nQtdDev-_nSQtdDev
Private _aGetArea   := GetArea()
Private _lOk        := .T.
If SELECT("TDEV")=0
   Private _aTmp       := {}
   AAdd ( _aTmp, {'DV_OK'      , 'C', 02, 00} ) // Flag marcacao browse
   AAdd ( _aTmp, {'DV_FILIAL'  , 'C', 02, 00} ) // Filial
   AAdd ( _aTmp, {'DV_CODETI'  , 'C', 10, 00} ) // Codigo da Etiqueta
   AAdd ( _aTmp, {'DV_CODONS'  , 'C', 08, 00} ) // Codigo On Site
   AAdd ( _aTmp, {'DV_CODLIN'  , 'C', 06, 00} ) // Codigo da Etiqueta
   AAdd ( _aTmp, {'DV_CODPRO'  , 'C', 15, 00} ) // Codigo do Produto
   AAdd ( _aTmp, {'DV_NUMPRC'   , 'C',06, 00} ) // Nunero do Processo
   AAdd ( _aTmp, {'DV_NFORI'   , 'C',09, 00} ) // Nunero do Processo
   AAdd ( _aTmp, {'DV_SERORI'   , 'C',03, 00} ) // Nunero do Processo
   AAdd ( _aTmp, {'DV_SALDO'   , 'N',12, 04} ) // Saldo

   _cChave  := "DV_FILIAL+DV_CODONS+DV_CODLIN+DV_CODPRO+DV_NUMPRC"
   dbcreate(cArqTrb4,_aTmp)
   dbUseArea(.T.,,cArqTrb4,"TDEV",.F.,.F.)
   IndRegua("TDEV",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")
   
	CQUERY := " SELECT PB5.* , PB6.* , PB8.* "
	CQUERY += " FROM "+RETSQLNAME('PB5')+" PB5 "
	CQUERY += " INNER JOIN "+RETSQLNAME('PB8')+" PB8 "
	
	CQUERY += " ON PB5.PB5_FILIAL   =  PB8.PB8_FILIAL "
	CQUERY += " AND PB5.PB5_CODONS  =  PB8.PB8_CODONS "
	CQUERY += " AND PB5.PB5_CODPRO  =  PB8.PB8_CODPRO "
	CQUERY += " AND PB8.D_E_L_E_T_   <> '*' "

    CQUERY += " AND PB8.PB8_NUMPRC= '"+PB8->PB8_NUMPRC+"' "   
	CQUERY += " AND PB8.PB8_CODPRO = '"+PB8->PB8_CODPRO+"' "
	CQUERY += " AND PB8.PB8_CODONS = '"+PB8->PB8_CODONS+"' "
	CQUERY += " INNER JOIN "+RETSQLNAME('PB6')+" PB6 "
	CQUERY += " ON  PB6.PB6_FILIAL = '"+xFilial('PB5')+"' "
	CQUERY += " AND PB6.PB6_CODONS = PB5.PB5_CODONS "
	CQUERY += " AND PB6.PB6_NUMREQ = PB5.PB5_NUMREQ "
	CQUERY += " AND PB6.PB6_CODPRO = PB5.PB5_CODPRO "
	CQUERY += " AND PB6.PB6_CODPRO = PB8.PB8_CODPRO "
	CQUERY += " AND PB6.PB6_CODETI = PB5.PB5_CODETI "
	CQUERY += " AND PB6.D_E_L_E_T_   <> '*' "
	CQUERY += " AND PB6.PB6_NUMPRC = PB8.PB8_NUMPRC "	
	CQUERY += "	AND PB6.PB6_TIPOMV = 'REQ' "
	CQUERY += "	AND RTRIM(PB6.PB6_DESTIN) = 'W' "
	CQUERY += " WHERE PB5.PB5_FILIAL =  '"+xFilial('PB5')+"' "
	CQUERY += " AND PB5.PB5_STATUS   =  'W'
	CQUERY += " AND PB5.PB5_SALDO    = 0 "
	CQUERY += " AND PB5.D_E_L_E_T_   <> '*' "

  
   CQUERY += " ORDER BY PB8.PB8_FILIAL,PB8.PB8_CODLIN,PB8.PB8_CODPRO,PB8.PB8_NUMPRC"

   cQuery := CHANGEQUERY(cQuery)

   TcQuery cQuery ALIAS FWIP NEW

   memowrite("ALUFAT19.SQL",cQuery)

   TcSetField("FWIP", "PB8_DTFECH", "D", 8, 0) 
   
   _nRegs := 0  // Adriano Guedes chamado 304123 em 17/09/2014

   DbSelectArea("FWIP")
   DbGotop()
   While !Eof()
	
	TDEV->(RecLock("TDEV",.T.))
	TDEV->DV_FILIAL := FWIP->PB8_FILIAL
	TDEV->DV_CODETI:=FWIP->PB6_CODETI
	TDEV->DV_CODONS := FWIP->PB8_CODONS
	TDEV->DV_CODLIN := FWIP->PB8_CODLIN
	TDEV->DV_CODPRO := FWIP->PB8_CODPRO
	TDEV->DV_NUMPRC := FWIP->PB8_NUMPRC
	TDEV->DV_NFORI :=  FWIP->PB5_NFORI
	TDEV->DV_SERORI := FWIP->PB5_SERORI
	TDEV->DV_SALDO := FWIP->PB6_QUANT
	TDEV->(MsUnLock())
	
		 _nRegs ++ // Adriano Guedes chamado 304123 em 17/09/2014
	
	FWIP->(DbSkip())
	
   Enddo  
   
   // Adriano Guedes chamado 304123 em 17/09/2014
    If _nRegs == 1
     lEtqUni := .T.
    Endif 
   //--------------------------------------------
   
 DbSelectArea("FWIP")
 DbCloseArea()
EndIf

DbSelectArea("TDEV")
DbGoto(1)
Private _cCp_oMark:="DV_OK"
Private _lCancela := .t. // Flag para checagem de calcelamento de digitacao
If !Eof()
	
	aCampos1 := {}
	AADD(aCampos1,{"DV_OK" ,    ,""            ,"@!","02","0"})
	AAdd (aCampos1, {'DV_CODETI' , ,"Etiqueta",'@!',"10","0"} )
	AADD(aCampos1,{"DV_CODONS", ,"Cod.On Site" ,"@!","08","0"})
	AADD(aCampos1,{"DV_CODLIN", ,"Cod.Linha"   ,"@!","06","0"})
	AADD(aCampos1,{"DV_CODPRO", ,"Produto"     ,"@!","15","0"})
	AADD(aCampos1,{"DV_NUMPRC", ,"Num.Processo","@!","06","0"})
	AADD(aCampos1,{"DV_SALDO" ,,"Saldo","@E 999,999.999","12","3"})
	While _lOk
	   @ 001,001 TO 315,800 DIALOG oDlg TITLE "Selecione as Etiquetas para Devolu็ใo"
       @ 135,015 Say OemToAnsi("Qtde Apurada.......:") Size 050,030 OF oDlg   PIXEL
	   @ 135,070 Say _onSQtdDev Var _nSQtdDev   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg       
       @ 145,015 Say OemToAnsi("Diferenca..........:") Size 050,030 OF oDlg   PIXEL
	   @ 145,070 Say _ondSQtdDev Var _ndSQtdDev   Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg              
	   @ 135,300 BUTTON "Ajusta" SIZE 30,15 ACTION _fAjusta(oDlg) OF oDlg PIXEL
	   @ 135,350 BUTTON "Ok" SIZE 30,15 ACTION _fFechAj(oDlg) OF oDlg PIXEL
	_oMark:=MsSelect():New("TDEV",_cCp_oMark,"",acampos1,@_linverte,@_cMarca,{001, 001, 125, 360},,,,,)
	_oMark:bMark:= {||RdMarkAl2("UM", _oMark, _cMarca, _cCp_oMark)}
	_oMark:obrowse:bAllMark := {||RdMarkAl2("ALL", _oMark, _cMarca, _cCp_oMark)}
	_oMark:obrowse:lhasMark = .T.
	_oMark:obrowse:lCanAllmark := .F.
	    
		ACTIVATE DIALOG oDlg Centered
		Exit
	Enddo
Else
	MsgBox("A Devolu็ใo das Etiquetas nao sera processada. Nใo hแ etiquetas para Devolu็ใo!","Atencao","INFO")
Endif
//-------------------------------------------------------------------------------------------------------------------------------------------
// Adriano Guedes  25/04/2014  chamado 294366 Nao permite sair da rotina caso as etiqutas nao sejam ajustadas com a quantidade de devolucao 
//-------------------------------------------------------------------------------------------------------------------------------------------               
if _lCancela
  If _nSQtdDev <> _nQtdDev
    MSGINFO("Etiquetas nao foram ajustadas","Aviso")
   Return .F.
  endif 
endif
//--------------------------------------------------------------------------------------------------------------------------------------------
dbSelectARea("TDEV")

RestArea(_aGetArea)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fFechAj    บAutor  ณLuiz Cesar Silva    บ Data ณ  19/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFecha a tela de Ajuste de Devolucao e consiste quantidade de  บฑฑ
ฑฑบ          ณdevolucao                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fFechAj(_oVem)

if _ndsqtddev <> 0
     
   Alert("Diferenca deve ser zerada !!!")
   
else

  Close(_oVem)    
  
  _lCancela := .f.
Endif  

Return




****************************
Static Function _DevolEti(_cVem)
****************************

If _cVem="A"          

	TDEV->(DbGotop())
	While TDEV->(!Eof())
		
		If !Empty(TDEV->DV_OK) 
			DbSelectArea("PB8")
			RecLock("PB8",.F.)

			PB8->PB8_QTDDEV :=PB8->PB8_QTDDEV+ TDEV->DV_SALDO
			PB8->(MsUnLock())
			PB5->(dbSetOrder(1))                                        
			If PB5->(dbseek(xFilial("PB5")+TDEV->(DV_CODONS+DV_CODETI)))
				If PB5->(RecLock("PB5",.F.))
				   PB5->PB5_STATUS:="E"
					PB5->PB5_SALDO := TDEV->DV_SALDO
					PB5->PB5_NUMPRC:=PB8->PB8_NUMPRC
					PB5->PB5_FECHAM:="D"
					PB5->(MsUnLock())            
					u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,TDEV->DV_SALDO,"W","E","DEV.WIP",PB5->PB5_NFORI,"DEV",,PB8->PB8_NUMPRC,PB8->PB8_CODLIN)
				
/*
   Luiz Cesar - 14/06/2008 - Gravacao na tabela PBB
*/

                    if PBB->(Reclock("PBB",.T.))
                       PBB->PBB_FILIAL := xFilial("PBB")
                       PBB->PBB_CODONS := PB5->PB5_CODONS
                       PBB->PBB_NUMPRC := PB8->PB8_NUMPRC
                       PBB->PBB_CODETI := PB5->PB5_CODETI
                       PBB->PBB_QTDDEV := TDEV->DV_SALDO
                       PBB->(Msunlock())                        
                    endif
                    					
				EndIf
           Endif
		Endif
		TDEV->(DbSkip())
		
	Enddo
	
Else //Estorno
   PB5->(dbSetOrder(4)) 
   PB5->(DbSeek(xFilial("PB5")+PB8->PB8_CODONS+PB8->PB8_NUMPRC+"D"))
   While !EOF() .and. PB5->PB5_FILIAL=xFilial("PB5") .and. PB5->PB5_NUMPRC=PB8->PB8_NUMPRC.and. PB5->PB5_CODONS=PB8->PB8_CODONS .AND.PB5->PB5_FECHAM='D'
      If (PB5->PB5_FECHAM='D' .and. PB5->PB5_SALDO=0).or. PB5->PB5_STATUS<>"E"
        Alert("Nao sera possํvel fazer o estorno, o Saldo foi usado em outro processo!")
        Return .f.
      Endif
      PB5->(DbSkip())
   End        
   PB5->(dbSetOrder(4))   
   While    PB5->(DbSeek(xFilial("PB5")+PB8->PB8_CODONS+PB8->PB8_NUMPRC+"D"))
		   PB5->(RecLock("PB5",.F.))
		   PB5->PB5_STATUS:="W"
		   _nGuardaS:=PB5->PB5_SALDO
		   PB5->PB5_SALDO := 0
			PB5->PB5_NUMPRC:=""
			PB5->PB5_FECHAM:=""
			PB5->(MsUnLock())            
			u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nGuardaS,"E","W","Estorno",PB5->PB5_NFORI,"REQ",,,PB8->PB8_CODLIN)

/*
   Luiz Cesar - 14/06/2008 - Gravacao na tabela PBB
*/
            PBB->(dbsetorder(1))               
            IF PBB->(dbseek(xFilial("PBB")+PB5->PB5_CODONS+PB5->PB5_CODETI+PB8->PB8_NUMPRC))
               if Reclock("PBB",.F.)
                  PBB->(dbdelete())
                  PBB->(Msunlock())
               endif
            endif
            PB5->(dbSetOrder(4))   
   End        

   
Endif
Return .t.



*****************************
Static Function _SucataEti(_cVem)
*****************************
Local _nQtDevRea:=0

If _cVem="A"

   PB6->(DbSetOrder(4))
   PB6->(DbSeek(xFilial("PB6")+PB8->PB8_NUMPRC+PB8->PB8_CODONS))

   While _nQtDevRea < _nQtdSuc .and. PB6->PB6_NUMPRC+PB6->PB6_CODONS = PB8->PB8_NUMPRC+PB8->PB8_CODONS

      _aGAPB6 := PB6->(Recno())

	  PB5->(dbSetOrder(1))

// Luiz Cesar - 07/04/2009 - Correcao da busca
	  If PB5->(dbseek(xFilial("PB5")+PB6->(PB6_CODONS+PB6_CODETI+PB6_CODPRO))) .AND. PB5->PB5_NUMREQ=PB6->PB6_NUMREQ

         If PB5->PB5_NUMPRC<>PB8->PB8_NUMPRC  .Or. lEtqUni // Adriano Guedes em 17/09/14 chamado 304123

            PB5->(RecLock("PB5",.F.))
            
            If (_nQtDevRea+PB6->PB6_QUANT) < _nQtdSuc // fazer ate suprir a quantidade de sucata
               _nGuardaV := PB6->PB6_QUANT
               PB5->PB5_STATUS:="S"
            Else   
               _nGuardaV := _nQtdSuc-_nQtDevRea             
            Endif
            _nQtDevRea := _nQtDevRea+_nGuardaV

            PB5->PB5_QTDSUC:=PB5->PB5_QTDSUC+_nGuardaV
            PB5->PB5_FECHAM:="S"
            PB5->PB5_QTDREQ:=_nGuardaV
            PB5->PB5_NUMPRC:=PB8->PB8_NUMPRC
			PB5->(MsUnLock()) 
			
		    u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nGuardaV,"E","S","SUC.APURACAO"+Substr(_cMotSuc,1,2),PB5->PB5_NFORI,"SUC",Substr(_cMotSuc,1,2),PB8->PB8_NUMPRC,PB8->PB8_CODLIN)
			
		    PB8->(RecLock("PB8",.F.))
			PB8->PB8_QTDSUC += _nGuardaV
			PB8->(MsUnLock())

/*
   Luiz Cesar - 14/06/2008 - Gravacao na tabela PBB
*/
            PBB->(dbsetorder(1))               
            IF PBB->(dbseek(xFilial("PBB")+PB8->PB8_CODONS+PB5->PB5_CODETI+PB8->PB8_NUMPRC))
                
               IF PBB->(Reclock("PBB",.F.))
                  PBB->PBB_QTDSUC := _nGuardaV
                  PBB->(Msunlock())                        
               ENDIF

            ELSE
                if PBB->(Reclock("PBB",.T.))
                   PBB->PBB_FILIAL := xFilial("PBB")
                   PBB->PBB_CODONS := PB5->PB5_CODONS
                   PBB->PBB_NUMPRC := PB8->PB8_NUMPRC
                   PBB->PBB_CODETI := PB5->PB5_CODETI
                   PBB->PBB_QTDSUC := _nGuardaV
                   PBB->(Msunlock())                        
                endif
              
            ENDIF    

         Endif
      
      Endif
      
      DbSelectArea("PB6")
      DbGoto(_aGAPB6)
      PB6->(DbSetOrder(4))
      PB6->(DbSkip())
   Enddo

   //********************************
   // Incluido por Marion em 15/10/08
   //********************************   
   Extrat_Suc(_nQtdSuc,PB8->PB8_NUMPRC,_cVem)
   //********************************
   
Else // Estorno
        
   PB5->(dbSetOrder(4)) 
   PB5->(DbSeek(xFilial("PB5")+PB8->PB8_CODONS+PB8->PB8_NUMPRC+"S"))
   While !EOF() .and. PB5->PB5_FILIAL=xFilial("PB5") .and. PB5->PB5_NUMPRC=PB8->PB8_NUMPRC .and. PB5->PB5_CODONS=PB8->PB8_CODONS .AND. PB5->PB5_FECHAM='S'  
      If PB5->PB5_FECHAM='S' 
         DbSelectArea("PB6")
         DbSetOrder(4)
         DbSeek(xFilial("PB6") + PB8->PB8_NUMPRC + PB8->PB8_CODONS)
         Do While !Eof() .and. PB6->PB6_NUMPRC == PB8->PB8_NUMPRC .and. PB6->PB6_CODONS == PB8->PB8_CODONS
            If PB6->PB6_TIPOMV == "SUC" .and. !Empty(PB6->PB6_NFRETS)
               Alert("Nao sera possํvel fazer o estorno, o Saldo da Sucata foi retornado!")
               Return .f.
            Endif   
            PB6->(DbSkip())
         Enddo
         Exit 
      Endif   
      PB5->(DbSkip())
   End        
   
   //Apaga registros de Sucata gerados pela apuracao
   DbSelectArea("PB6")
   DbSetOrder(4)
   DbSeek(xFilial("PB6") + PB8->PB8_NUMPRC + PB8->PB8_CODONS)
   Do While !Eof() .and. PB6->PB6_NUMPRC == PB8->PB8_NUMPRC .and. PB6->PB6_CODONS == PB8->PB8_CODONS
      If PB6->PB6_TIPOMV == "SUC" 

         //Atualiza PB5
         DbSelectArea("PB5")
         DbSetOrder(1)
         If DbSeek(xFilial("PB5") + PB8->PB8_CODONS + PB6->PB6_CODETI)
	        PB5->(RecLock("PB5",.F.))
	        PB5->PB5_STATUS:="W"
	        _nGuardaS:=PB5->PB5_QTDREQ
	        PB5->PB5_SALDO := 0
	        PB5->PB5_NUMPRC:=""
	        PB5->PB5_FECHAM:=""
	        PB5->PB5_QTDSUC:=PB5->PB5_QTDSUC-PB5->PB5_QTDREQ
	        PB5->PB5_QTDREQ:=0
	        PB5->(MsUnLock())            
         Endif
               
/*
   Luiz Cesar - 14/06/2008 - Gravacao na tabela PBB
*/
         PBB->(dbsetorder(1))               
         IF PBB->(dbseek(xFilial("PBB")+PB8->PB8_CODONS+PB6->PB6_CODETI+PB8->PB8_NUMPRC))
            if Reclock("PBB",.F.)
               PBB->(dbdelete())
               PBB->(Msunlock())
            endif
         endif

         PB6->(RecLock("PB6",.F.))
         PB6->(DbDelete())
         PB6->(MsUnLock())


      Endif
      PB6->(DbSkip())
   Enddo   
             
   //********************************
   // Incluido por Marion em 15/10/08
   //********************************   
   Extrat_Suc(_nQtdSuc,PB8->PB8_NUMPRC,_cVem)
   //********************************   
   
Endif
Return .t.         


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ RDMarkAllณ Autor ณ Jose Lucas            ณ Data ณ 20/05/92 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Inverter a marca para todos regitros marcados/desmarcados. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ bAllMark:={|| RdMarkAll(cAlias, _oMark, _cMarca, cCp_oMark)}  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ณฑฑ
ฑฑณ          ณ _oMark  := Objeto RDMarkBrowse.                             ณฑฑ
ฑฑณ          ณ _cMarca := _cMarca ( _cMarca:=GetMark() ).                    ณฑฑ
ฑฑณ          ณ cCp_oMark := Campo de controle ex: E1_OK.                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ _oMark:obrowse:bAllMark                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso    ณ RDSelect()                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RDMarkAl2( _cTipo, _oMark, _cMarca, cCp_oMark )
Local nRecno    := TDEV->(Recno())
If _cTipo="ALL"
   TDEV->(DbGoTop())
   Do While !TDEV->(Eof())
	   TDEV->(RecLock("TDEV",.F.))
	   If Empty(&cCp_oMark)
		   TDEV->&cCp_oMark := _cMarca
		   _nSQtdDev:=_nSQtdDev+TDEV->DV_SALDO
	   Else
		   TDEV->&cCp_oMark := " "
		   _nSQtdDev:=_nSQtdDev-TDEV->DV_SALDO
	   EndIf
	   TDEV->(MsUnlock())
	   TDEV->(DbSkip())
   EndDo
   TDEV->(DbGoTo(nRecno))

Else

      If IsMark(cCp_oMark,_cMarca,_linverte)
		   _nSQtdDev:=_nSQtdDev+TDEV->DV_SALDO
	   Else
		   _nSQtdDev:=_nSQtdDev-TDEV->DV_SALDO
	   EndIf

Endif
_ndSQtdDev:=_nQtdDev-_nSQtdDev
_oMark:obrowse:Refresh()
_onSQtdDev:Refresh()
_ondSQtdDev:Refresh()
Return( .T. )
                        


Static Function _fAjusta()

Local oDlg_1,oGet1,oSBtn2
_nDV_SALDO:=TDEV->DV_SALDO
oDlg_1 := MSDIALOG():Create()
oDlg_1:cName := "oDlg_1"
oDlg_1:cCaption := "Saldo"
oDlg_1:nLeft := 0
oDlg_1:nTop := 0
oDlg_1:nWidth := 287
oDlg_1:nHeight := 115
oDlg_1:lShowHint := .F.
oDlg_1:lCentered := .T.

oGet1 := TGET():Create(oDlg_1)
oGet1:cName := "oGet1"
oGet1:cCaption := "oGet1"
oGet1:nLeft := 27
oGet1:nTop := 36
oGet1:nWidth := 121
oGet1:nHeight := 21
oGet1:lShowHint := .F.
oGet1:lReadOnly := .F.
oGet1:Align := 0
oGet1:cVariable := "_nDV_SALDO"
oGet1:bSetGet := {|u| If(PCount()>0,_nDV_SALDO:=u,_nDV_SALDO) }
oGet1:lVisibleControl := .T.
oGet1:lPassword := .F.
oGet1:Picture := "@E 9999,999.999"                              
oGet1:lHasButton := .F.
oGet1:bValid := {||_nDV_SALDO>0}

oSBtn2 := SBUTTON():Create(oDlg_1)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "OK"
oSBtn2:nLeft := 200
oSBtn2:nTop := 32
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bAction := {|| odlg_1:End() }
oDlg_1:Activate()

If _nDV_SALDO > TDEV->DV_SALDO
   Alert("Quantidade ajustada maior que a qtd. da etiqueta!!")
   Return
Endif     

If !Empty(&_cCp_oMark)
   _nSQtdDev:=_nSQtdDev-TDEV->DV_SALDO
Endif
If Reclock("TDEV",.f.)
   TDEV->DV_SALDO:=_nDV_SALDO
  MsUnlock()
Endif
If !Empty(TDEV->&_cCp_oMark)
   _nSQtdDev:=_nSQtdDev+TDEV->DV_SALDO
   _ndSQtdDev:=_nQtdDev-_nSQtdDev
eNDIF

_onSQtdDev:Refresh()
_ondSQtdDev:Refresh()
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_fFechaApu  บAutor  ณAntonio Domingos    บ Data ณ  01/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFecha a tela de Apura็ใo e abandona a rotina                  บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fFechaApu(_oVem,cAlias)

If cAlias <> nil .And. SELECT(cAlias) <> 0
   DbSelectArea(cAlias)
   dbCloseArea(cAlias)
Endif
Close(_oVem)

Return

/*
************************************
Static Function M_Suc_HFI(_cVem1,_cVem2)
************************************
private oRadio1,oSBtn2
Private oDlg, oCombo,_cCombo
oldarea:=GetArea()
oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := _cVem1
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 296
oDlg:nHeight := 178
oDlg:lShowHint := .F.
oDlg:lCentered := .t.
aItems := { }
DbSelectArea('SX5')
DbSeek(xFilial('SX5')+_cVem2)
_nQuantos:=1
While !Eof().and.xFilial('SX5')==SX5->X5_FILIAL .AND.SX5->X5_TABELA=_cVem2
  AADD(aItems,ALLTRIM(X5_CHAVE)+' - '+Alltrim(SX5->X5_DESCRI))
  _nQuantos++
  DbSkip()
End  
oDlg:nHeight := 200
@ 030,010 MSCOMBOBOX oCombo VAR _cCombo ITEMS aItems VALID !Empty( _cCombo)  SIZE 130,200 OF oDlg PIXEL
oSBtn2 := SBUTTON():Create(oDlg)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "OK"
oSBtn2:nLeft := 5
oSBtn2:nTop := 20
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bLClicked := {|| Close(odlG) }
oDlg:Activate()
_cMotSuc := _cCombo
RestArea(oldarea)
Return(.T.)
*/ 

*********************************************************************************************
Static Function RDMarkAl3( _cTipo, _oMark, _cMarca, cCp_oMark )
*********************************************************************************************
Local nRecno    := TSUC->(Recno())
If _cTipo="ALL"
   TSUC->(DbGoTop())
   Do While !TSUC->(Eof())
	   Tsuc->(RecLock("Tsuc",.F.))
	   If Empty(&cCp_oMark)
		   Tsuc->&cCp_oMark := _cMarca
		   _nSQtdSUC:=_nSQtdSUC+TSUC->DV_SALDO
	   Else
		   Tsuc->&cCp_oMark := " "
		   _nSQtdSUC:=_nSQtdSUC-Tsuc->DV_SALDO
	   EndIf
	   Tsuc->(MsUnlock())
	   Tsuc->(DbSkip())
   EndDo
   Tsuc->(DbGoTo(nRecno))

Else

      If IsMark(cCp_oMark,_cMarca,_linverte)
		   _nSQtdSUC:=_nSQtdSUC+TSUC->DV_SALDO
	   Else
		   _nSQtdSUC:=_nSQtdSUC-TSUC->DV_SALDO
	   EndIf

Endif
_ndSQtdsuc:=_nQtdsuc-_nSQtdsuc
_oMark:obrowse:Refresh()
_onSQtdsuc:Refresh()
_ondSQtdsuc:Refresh()
Return( .T. )

***********************************************************************************
Static Function _fAjusta2()
***********************************************************************************

Local oDlg_1,oGet1,oSBtn2
_nDV_SALDO:=Tsuc->DV_SALDO
oDlg_1 := MSDIALOG():Create()
oDlg_1:cName := "oDlg_1"
oDlg_1:cCaption := "Saldo"
oDlg_1:nLeft := 0
oDlg_1:nTop := 0
oDlg_1:nWidth := 287
oDlg_1:nHeight := 115
oDlg_1:lShowHint := .F.
oDlg_1:lCentered := .T.

oGet1 := TGET():Create(oDlg_1)
oGet1:cName := "oGet1"
oGet1:cCaption := "oGet1"
oGet1:nLeft := 27
oGet1:nTop := 36
oGet1:nWidth := 121
oGet1:nHeight := 21
oGet1:lShowHint := .F.
oGet1:lReadOnly := .F.
oGet1:Align := 0
oGet1:cVariable := "_nDV_SALDO"
oGet1:bSetGet := {|u| If(PCount()>0,_nDV_SALDO:=u,_nDV_SALDO) }
oGet1:lVisibleControl := .T.
oGet1:lPassword := .F.
oGet1:Picture := "@E 9999,999.999"                              
oGet1:lHasButton := .F.
oGet1:bValid := {||_nDV_SALDO>0}

oSBtn2 := SBUTTON():Create(oDlg_1)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "OK"
oSBtn2:nLeft := 200
oSBtn2:nTop := 32
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bAction := {|| odlg_1:End() }
oDlg_1:Activate()

If _nDV_SALDO > Tsuc->DV_SALDO
   Alert("Quantidade ajustada maior que a qtd. da etiqueta!!")
   Return
Endif     

If !Empty(&_cCp_oMark)
   _nSQtdsuc:=_nSQtdsuc-Tsuc->DV_SALDO
Endif
If Reclock("Tsuc",.f.)
   Tsuc->DV_SALDO:=_nDV_SALDO
  MsUnlock()
Endif
If !Empty(Tsuc->&_cCp_oMark)
   _nSQtdsuc:=_nSQtdsuc+Tsuc->DV_SALDO
   _ndSQtdsuc:=_nQtdsuc-_nSQtdsuc
eNDIF

_onSQtdsuc:Refresh()
_ondSQtdsuc:Refresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณExtrat_Suc  บAutor  ณMarion              บ Data ณ  15/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExtratificacao de sucata                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Extrat_Suc(_nQtdSuc,_cNUMPRC,_cVem)
Local _cSX5ZD   := space(06)
Local _cSX5Desc := space(30)
Local _nQtdZD  := 0
Private _nSldSuc := 0
Private _nOpca1 := 0
Private _aOldArea :=GetArea()
Private _nUsado	:= 0
Private aHeader	:= {}
Private aCols := {}
Private aRotina := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5},{"","",0,6},{"","",0,7}}
Private aSize	:= MsAdvSize(,.F.,400)
Private aObjects:= { { 50, 25, .T., .F. } , { 250, 250, .T., .T. }}
Private aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj := MsObjSize( aInfo, aObjects, .T. )
Private _aButton := {}
If _cVem="A"
   While .t.
      aCols := {}   
      aHeader := {}
      Aadd(aHeader, {'Motivo'      ,'PBC_A_MOTS'     , '@!'   	             , 06  , 0   , '.F.'  , ''  , 'C'  , ''    , 'V'   , , ""  ,'.F.' , 'V' , , , ,})
      Aadd(aHeader, {'Descricao'   ,'PBC_A_DESC'     , '@!'   	             , 30  , 0   , '.F.'  , ''  , 'C'  , ''    , 'V'   , , ""  ,'.F.' , 'V' , , , ,})
      Aadd(aHeader, {'Quantidade'  ,'PBC_A_QTDS'     , '@E 999,999.999'     , 11  , 3	 , '.T.'  , ''  , 'N'	, ''	, 'R' 	, , "" 	,'.T.' , 'A' , , , ,})
      Aadd(aHeader, {'Saldo'	    ,'_nSldSuc'	      , '@E 999,999.999'     , 11  , 3	 , '.F.'  , ''  , 'N'	, ''	, 'V' 	, , "" 	,'.F.' , 'V' , , , ,})
      CriaMot()
      DEFINE MSDIALOG oDlg1 TITLE "Apuracao - Extratificacao de Sucata" From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
      @ 015,010 say	'Processo   :' 	size 060,07 of oDlg1 pixel
      @ 015,130 say	'Produto    :' 	size 060,07 of oDlg1 pixel
      @ 030,010 say	'Qtd.Sucata :' 	size 060,07 of oDlg1 pixel
      @ 015,050 MSGET _cNUMPRC        Picture '@!'             SIZE 060,07 PIXEL OF oDlg1 When .f.
      @ 015,160 MSGET PB8->PB8_CODPRO Picture '@!'             SIZE 060,07 PIXEL OF oDlg1 When .f.
      @ 030,050 MSGET _nQtdSuc        Picture '@E 999,999.999' SIZE 060,07 PIXEL OF oDlg1 When .f.
      _oGetDados1 := MSGetDados() :New(aPosObj[2,1],  aPosObj[2,2],  aPosObj[2,3], aPosObj[2,4] , 6 ,  "U_ALU19VldL"             , ""           ,             ,.F.         , {"PBC_A_QTDS"} ,          ,           ,MAXGETDAD,             ,                 ,          ,            ,oDlg1 )
               // MsGetDados()  :New( nSuperior,     nEsquerda,     nInferior, n    Direita,    nOpc,   [ cLinhaOk ]             ,   [ cTudoOk ], [ cIniCpos ], [ lApagar ], [ aAlter ]      , [ uPar1 ], [ lVazio ], [ nMax ], [ cCampoOk ], [ cSuperApagar ], [ uPar2 ], [ cApagaOk ], [ oWnd ] ) -> objeto 
      _nOpca1:=0
      ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{|| _nOpca1:=1, oDlg1:End() },{||_nOpca1:=0, oDlg1:End()},,_aButton)
      _nSldSuc := 0
      For _ni := 1 to Len(aCols)
         If aCols[_ni][Len(aHeader)+1] = .F. 
            _nSldSuc += aCols[_ni][3]
         Endif   
      Next   
      If _nSldSuc <> _nQtdSuc
         Alert("Qtd. Sucata Invalida -> " + Str(_nSldSuc) + " Qtd. Correta -> " + Str(_nQtdSuc))
      Else   
         For _ni := 1 to Len(aCols)
            If aCols[_ni][Len(aHeader)+1] = .F. .AND. aCols[_ni][3] <> 0
               RecLock("PBC",.t.)
               PBC->PBC_FILIAL := xFilial("PBC")
               PBC->PBC_A_CODO := PB8->PB8_CODONS
               PBC->PBC_A_NUMP := _cNUMPRC
               PBC->PBC_A_CODP := PB8->PB8_CODPRO
               PBC->PBC_A_MOTS := aCols[_ni][1]
               PBC->PBC_A_DESC := aCols[_ni][2]
               PBC->PBC_A_QTDS := aCols[_ni][3]            
               PBC->PBC_A_DATA := dDatabase
               MsUnlock()
            Endif
         Next
         Exit
      Endif   
   end
Else //Estorno
   DbSelectArea("PBC")
   DbSetOrder(1)
   DbSeek(xFilial("PBC") + PB8->PB8_CODONS + _cNUMPRC)
   Do While !Eof() .and. PB8->PB8_CODONS=PBC->PBC_A_CODO .and. PB8->PB8_NUMPRC=_cNUMPRC
      RecLock("PBC",.F.)
      DbDelete()
      MsUnlock()
      DbSelectArea("PBC")
      DbSkip()
   Enddo   
Endif
RestArea(_aOldArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaMot     บAutor  ณMarion              บ Data ณ  15/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta acols com os motivos de sucata                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaMot()
DbSelectArea('SX5')
DbSetOrder(1)
DbSeek(xFilial('SX5')+"ZD")
Do While !Eof() .and.xFilial('SX5')==SX5->X5_FILIAL .AND.SX5->X5_TABELA="ZD"
  If Alltrim(SX5->X5_CHAVE) <> ALLTRIM(MV_PAR12) .AND.;
     Alltrim(SX5->X5_CHAVE) <> ALLTRIM(MV_PAR11) .AND.;
     Alltrim(SX5->X5_CHAVE) <> ALLTRIM(MV_PAR10) .AND.;     
     Alltrim(SX5->X5_CHAVE) <> ALLTRIM(MV_PAR09) 
     aadd(aCols,{SX5->X5_CHAVE,SX5->X5_DESCRI,0,0,.F.})     
  Endif   
  DbSelectArea('SX5')  
  DbSkip()
Enddo
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALU19VldL   บAutor  ณMarion              บ Data ณ  15/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao de linha na MSGetdados()                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ALU19VldL()
_nSldSuc := _nQtdSuc
For _ni := 1 to Len(aCols)
   If aCols[_ni][Len(aHeader)+1] = .F. 
      _nSldSuc -= aCols[_ni][3]
      For _ni2 := 1 to Len(aCols)
         aCols[_ni2][4] := _nSldSuc
      Next   
      _oGetDados1:Refresh()
      If _nSldSuc < 0
         Alert("Qtd. Sucata Invalida -> " + Str((_nSldSuc-_nQtdSuc)*-1) + " Qtd. Correta -> " + Str(_nQtdSuc))
         Return(.F.)
      Endif   
   Endif   
Next   
Return(.T.)   
