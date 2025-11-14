#INCLUDE "HSPAHM41.ch"
#include "protheus.ch"
#include "TopConn.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHM41  º Autor ³ Marcelo Jose       º Data ³  24/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ TRANSFERENCIA DE ENDERECOS POR PRONTUARIOS                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GESTAO HOSPITALAR SAME-SPP                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function HSPAHM41()
 Private aRotina  := {}, cCadastro := STR0001 //"TRANSFERE ENDERECOS DE PRONTUARIOS"
 Private cGsDCtrl := ""
 Private cGsDTipo := ""
 
 aRotina := {	{OemToAnsi(STR0002)  ,	"axPesqui" ,	0, 1},;  //"Pesquisar"
             	{OemToAnsi(STR0003)  ,"HS_TraM41()", 0, 4} }  //"Trasnferir"
 DbSelectArea("GSB")
 DbSetOrder(1)
 mBrowse(06, 01, 22, 75, "GSB")
Return( Nil )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±     TELA DE APRESENTACAO   AUTOR: MARCELO JOSE      DATA: 20/01/2005    ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION HS_TraM41(cAliasCEP, nRegCEP, nOpcCEP)
 Local oDlg, nOpcA := 0
 Private aEstru := {}, aCols := {}, oGSB
 Private nPRONT := 0, nNOEMP := 0, nENDAT := 0, nDESCA := 0, nENDNO := 0, nDESCN := 0, nTIPOE

 DbSelectArea("GSD")
 DbSetOrder(1)
 If !DbSeek(xFilial("GSD") + GSB->GSB_CODEND )
  DbSelectArea("GSB")
  DbSetOrder(1)
  Return(Nil)          
 EndIf
 
 cGsDCtrl := GSD->GSD_ENDTIP
 cGsDTipo := GSD->GSD_TIPEND
 
 DbSelectArea("GSB")
 DbSetOrder(1)
 
 M->GSB_REGGER := GSB->GSB_REGGER
 M->GSB_NEWCOD := Space(Len(GSB->GSB_CODEND))
 M->GSB_NEWDES := Space(Len(GSB->GSB_DESEND))
 aAdd(aEstru,{STR0004 ,"c_PRONT"   ,"@A", 6,0,,,"C",     ,,,,,"V",}) //"Prontuario"
 aAdd(aEstru,{STR0005 ,"c_NOMEP"   ,"@A",40,0,,,"C",     ,,,,,"V",}) //"Nome      "
 aAdd(aEstru,{STR0006 ,"c_ENDAT"   ,"@A",12,0,,,"C",     ,,,,,"V",}) //"End.Origem"
 aAdd(aEstru,{STR0007 ,"c_DESCA"   ,"@A",30,0,,,"C",     ,,,,,"V",}) //"Descricao "
 aAdd(aEstru,{STR0008 ,"c_TIPOE"   ,"@A", 1,0,,,"C",     ,,,,,"V",}) //"Tipo "
 aAdd(aEstru,{STR0009 ,"GSB_NEWCOD","@!",12,0,,,"C","GSD",,,,,"A",}) //"End.Destino"
 aAdd(aEstru,{STR0007 ,"GSB_NEWDES","@A",30,0,,,"C",     ,,,,,"V",}) //"Descricao "
 nPRONT := aScan(aEstru, { | aVet | aVet[2] == "c_PRONT"})
 nNOEMP := aScan(aEstru, { | aVet | aVet[2] == "c_NOMEP"})
 nENDAT := aScan(aEstru, { | aVet | aVet[2] == "c_ENDAT"})
 nDESCA := aScan(aEstru, { | aVet | aVet[2] == "c_DESCA"})
 nTIPOE := aScan(aEstru, { | aVet | aVet[2] == "c_TIPOE"}) 
 nENDNO := aScan(aEstru, { | aVet | aVet[2] == "GSB_NEWCOD"})
 nDESCN := aScan(aEstru, { | aVet | aVet[2] == "GSB_NEWDES"}) 
 
 If TCSrvType() <> "AS/400"
  	bWhile    := {||!Eof()}                             
 	 cAliasGSB := "SPPTRA"
 	 cQuery := "SELECT "
 	 cQuery += "GSB.GSB_REGGER GSB_REGGER, "
 	 cQuery += "GSB.GSB_NOMPAC GSB_NOMPAC, "
 	 cQuery += "GSB.GSB_CODEND GSB_CODEND, "
 	 cQuery += "GSB.GSB_DESEND GSB_DESEND, "
   cQuery += "GSD.GSD_TIPEND GSD_TIPEND " 	 
 	 cQuery += "FROM "+RetSqlName("GSB") + " GSB " 
 	 cQuery += "JOIN " + RetSqlName("GSD") + " GSD ON (GSD.GSD_CODEND = GSB.GSB_CODEND AND GSD.D_E_L_E_T_ <> '*' AND GSD.GSD_FILIAL = '" + xFilial( "GSD" ) + "') " 
 	 cQuery += "WHERE "
 	 cQuery += "GSB.GSB_FILIAL = '" + xFilial( "GSB" ) + "' AND " 
	  cQuery += "GSB.GSB_REGGER = '" + M->GSB_REGGER + "' AND "
	  cQuery += "GSB.GSB_EATIVO = '0' AND "	  
	  cQuery += "GSB.D_E_L_E_T_ <> '*' "           
   cQuery += "ORDER BY 1"
	  cQuery := ChangeQuery(cQuery)
	  dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasGSB,.T.,.T.)

   DbSelectArea(cAliasGSB)

	 	While (cAliasGSB)->(Eval(bWhile))

   		aAdd(aCols, {(cAliasGSB)->GSB_REGGER,;
                 		(cAliasGSB)->GSB_NOMPAC,;
                 		(cAliasGSB)->GSB_CODEND,;
                 		(cAliasGSB)->GSB_DESEND,;
                   (cAliasGSB)->GSD_TIPEND,;                 		
   		              SPACE(LEN((cAliasGSB)->GSB_CODEND)),; 
   		              SPACE(LEN((cAliasGSB)->GSB_DESEND)),;
   		              .F.}) 
     DbSkip()
   EndDo

   DbSelectArea(cAliasGSB)
 	 dbCloseArea()
 ENDIF 
 
 DEFINE MSDIALOG oDlg TITLE STR0010 From 000, 000 To 500, 920	PIXEL of oMainWnd   //"TRANSFERE ENDERECOS"
  oGSB:=MsNewGetDados():New(165, 002, 310, 200, 2,,,,,,,,,, oDlg, aEstru, aCols)
  oGSB:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  oGSB:cFieldOk       := "HS_ValM41()"       
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, oDlg:End()  }, {||  oDlg:End() } )

 If nOpcA == 1
  Begin Transaction
   FS_GrvM41()
  End Transaction 
 EndIf
 
 DbSelectArea("GSB")
 DbSetOrder(1)
Return(Nil)          
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_VALTSPPº Autor ³ MARCELO JOSE       º Data ³  02/02/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida OCORRENCIAS NA GETDADOS                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION HS_ValM41()
 Local lRet := .F., cTipEnd := "", lAchou := .F., aArea := GetArea()

 If Empty(&(ReadVar()))
  Return( lRet )
 Endif 
 
 If ReadVar() == "M->GSB_NEWCOD"
      
  If M->GSB_NEWCOD == oGSB:aCols[oGSB:nAt,nENDAT]
  	MsgStop(STR0011) //"Atencao... O Endereco Destino e igual ao Endereco Origem...operacao invalida..."
   RETURN( lRet )         
  EndIf
  
  DbSelectArea("GSD")
  DbSetOrder(1)
  If (lAchou := DbSeek(xFilial("GSD") + M->GSB_NEWCOD + oGSB:aCols[oGSB:nAt,nTIPOE]) )
   If GSD->GSD_EATIVO == "0" /* SIM */
    
    If GSD->GSD_ENDTIP == "1" /* SE CONTROLE FOR = PASTA */
   
     If GSD->GSD_STATUS == "1" /* STATUS DO ENDERECO = OCUPADO  */
    	 MsgStop(STR0012)    //"Atencao...Endereco Controle-Pasta Ocupado...operacao invalida..."
      lRet := .F.
     Else
      oGSB:aCols[oGSB:nAt,nDESCN] = GSD->GSD_DESEND
      oGSB:oBrowse:Refresh()
      lRet := .T.    
     EndIf
    Else
     oGSB:aCols[oGSB:nAt,nDESCN] = GSD->GSD_DESEND
     oGSB:oBrowse:Refresh()
     lRet := .T.    
    EndIf
    
   Else 
  	 MsgStop(STR0013)    //"Atencao...Endereco Destino NAO esta Ativo...operacao invalida..."
   EndIf
  ELSE
  	MsgStop(STR0014) //"Atencao... Ou o Endereco informado NAO existe ou o TIPO (Ambulatorio, PA, Internacao) do Endereco Origem e DIFERENTE do TIPO do Endereco Destino...operacao invalida..."
  EndIf 
  
  RestArea(aArea) 
  
 Endif 
 
RETURN( lRet )         
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GrvM41 º Autor ³ MARCELO JOSE       º Data ³  02/02/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ GRAVA AS MUDANCAS DE ENDERECOS                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC FUNCTION FS_GrvM41()
 Local nCtaFor := 0, aArea := GetArea()

 For nCtaFor := 1 to Len(oGSB:aCols)
  IF !Empty( oGSB:aCols[nCtaFor,nENDNO] )
   DbSelectArea("GSD")
   DbSetOrder(1)
   If DbSeek(xFilial("GSD") + oGSB:aCols[nCtaFor,nENDAT] + oGSB:aCols[nCtaFor,nTIPOE] )  /* END ORIGEM */

    If GSD->GSD_ENDTIP == "1" /* TIPO PASTA */
     RecLock("GSD", .F.)
     GSD->GSD_STATUS := "0" /* COLOCA STATUS = LIVRE PARA ENDERECO TIPO PASTA*/
     MsUnLock()    
    EndIf  
    If DbSeek(xFilial("GSD") + oGSB:aCols[nCtaFor,nENDNO] + oGSB:aCols[nCtaFor,nTIPOE] )  /* END DESTINO */
     If GSD->GSD_ENDTIP == "1" /* TIPO PASTA */
      RecLock("GSD", .F.)
      GSD->GSD_STATUS := "1" /* COLOCA STATUS = ocupado PARA ENDERECO TIPO PASTA */
      MsUnLock()    
     EndIf      
    ENDIF
    
    DbSelectArea("GSB")
    DbSetOrder(1)
    If DbSeek(xFilial("GSB") + oGSB:aCols[nCtaFor,nPRONT] + oGSB:aCols[nCtaFor,nENDAT] )  
     
     RecLock("GSB", .F.)
     GSB->GSB_EATIVO := "1"
     MsUnLock()
          
     RecLock("GSB", .T.)
     GSB->GSB_FILIAL := xFILIAL("GSB")
     GSB->GSB_REGGER := oGSB:aCols[nCtaFor,nPRONT]
     GSB->GSB_NOMPAC := oGSB:aCols[nCtaFor,nNOEMP]
     GSB->GSB_CODEND := oGSB:aCols[nCtaFor,nENDNO]
     GSB->GSB_DESEND := oGSB:aCols[nCtaFor,nDESCN]
     GSB->GSB_EATIVO := "0"     
     GSB->GSB_LOGARQ := HS_LogArq()
     MsUnLock() 
         
    ENDIF
   
   EndIf  

  EndIf

 Next

 RestArea(aArea) 

RETURN( NIL )