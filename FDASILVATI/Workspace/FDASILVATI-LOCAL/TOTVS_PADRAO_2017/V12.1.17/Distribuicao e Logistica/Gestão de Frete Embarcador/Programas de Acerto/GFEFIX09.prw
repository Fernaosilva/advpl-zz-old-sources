#include 'totvs.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX09

Programa de acerto para:
1) Listar os documentos de carga que estejam vinculados a um romaneio inexistente. 
2) Possibilidade de liberar os Documentos de Carga para que sejam vinculados a um novo romaneio. 
3) Realizar a impressão dos Documentos de Carga listados em tela.

@author Ana Claudia da Silva
@since 10/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEFIX09()
// Variáveis utilizadas na seleção de categorias 
Local oChkQual,lQual,oQual,cVarQ
 
// Carrega bitmaps 
Local oOk := LoadBitmap( GetResources(), "LBOK") 
Local oNo := LoadBitmap( GetResources(), "LBNO")
 
// Variáveis utilizadas para lista de filiais 
Local nx := 0 
Local nAchou := 0

Private aDocCarga := {}
 
//+--------------------------------------------------------------------+
//| Carrega os arquivos do diretório no array da ListBox |
//+--------------------------------------------------------------------+
GFEF9CRG() 

//+--------------------------------------------------------------------+
//| Monta tela para seleção dos arquivos contidos no diretório |
//+--------------------------------------------------------------------+
 
DEFINE MSDIALOG oDlg TITLE "Documentos de Carga" STYLE DS_MODALFRAME From 145,0 To 445,628 OF oMainWnd PIXEL
   
@ 15,20 CHECKBOX oChkQual VAR lQual PROMPT "Marcar/Desmarcar Todos" SIZE 100, 10 OF oDlg PIXEL ON CLICK (AEval(aDocCarga, {|z| If(z[1] == .T. , z[1] := .F. ,z[1] := .T. ) } ) , oQual:Refresh(.F.))
 
@ 30,20 LISTBOX oQual VAR cVarQ Fields HEADER "","Tp Docto","Emissor Docto Carga", "Data Emissão", "Serie DC", "Docto Carga","Romaneio","Docto Frete" SIZE 273,090 ON DBLCLICK (aDocCarga:=Troca(oQual:nAt,aDocCarga),oQual:Refresh()) NoScroll OF oDlg PIXEL
 
oQual:SetArray(aDocCarga)
 
oQual:bLine := { || {If(aDocCarga[oQual:nAt,1],oOk,oNo),aDocCarga[oQual:nAt,2],aDocCarga[oQual:nAt,3],aDocCarga[oQual:nAt,4],aDocCarga[oQual:nAt,5],aDocCarga[oQual:nAt,6],aDocCarga[oQual:nAt,10],aDocCarga[oQual:nAt,7]}}

@ 134,180 BUTTON "Ajuda" SIZE 40 , 11 PIXEL OF oDlg ACTION ( GFEFIX09AJD()) 
@ 134,225 BUTTON "Processar" SIZE 40 , 11 PIXEL OF oDlg ACTION ( GFEFIX09PRO( aDocCarga ) , oDlg:End())
@ 134,270 BUTTON "Sair"      SIZE 40 , 11 PIXEL OF oDlg ACTION oDlg:End()
  
ACTIVATE MSDIALOG oDlg CENTERED
 
RETURN
  
STATIC FUNCTION Troca(nIt,aArray) 
	aArray[nIt,1] := !aArray[nIt,1] 
Return aArray
 
 
 //-------------------------------------------------------------------
/*/{Protheus.doc} GFEF9CRG

Programa de acerto para:
1) Listar os documentos de carga que estejam vinculados a um romaneio inexistente. 

@author Ana Claudia da Silva
@since 10/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEF9CRG()

	// Lista somente os documentos de carga com numero de romaneio inexistentes na GWN	
	dbSelectArea("GW1")
	dbSetOrder(1)
	dbGoTop()

	While !Eof()
		dbSelectArea("GWN")
		GWN->(dbSetOrder(1))
		If !GWN->(dbSeek(xFilial("GWN") + GW1->GW1_NRROM )) .And. !Empty( GW1->GW1_NRROM ) 

			dbSelectArea("GW4")
			GW4->( dbSetOrder(2) )
			If GW4->( dbSeek(xFilial("GW4") + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + GW1->GW1_CDTPDC) )
				cdocft := "Sim"
			Else
				cdocft := "Não"					
			EndIf			
														
			aadd( aDocCarga , { .F. ,;				
		                          GW1->GW1_CDTPDC ,;
								  Posicione("GU3",1,xFilial("GU3") + GW1->GW1_EMISDC,"GU3_NMEMIT"),;
								  GW1->GW1_DTEMIS ,;
								  GW1->GW1_SERDC  ,;
								  GW1->GW1_NRDC   ,;
								  cdocft 	  	    ,;
								  GW1->GW1_EMISDC ,;
								  GW1->GW1_FILIAL ,; 
								  GW1->GW1_NRROM  })							 
		EndIf			
		
		dbSelectArea("GW1")
		dbSkip()
	EndDo		
	
	if Len( aDocCarga ) == 0	
		aadd( aDocCarga , { .F. ,'','','','','','','','','', })
	Endif 
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX09PRO

2) Possibilidade de liberar os Documentos de Carga para que sejam vinculados a um novo romaneio. 
- Alterar o campo GW1_NRROM = NUL
- Alterar o campo GW1_SIT = 3
- Gravar um arquivo de Log do documento de carga que foi alterado. 
Criar o nome do arquivo no seguinte formato: "Nome do programa de acerto" + YYYYMMDDHHMMSS.log. Exemplo (GFEFIX9920131209121055.log)

@author Ana Claudia da Silva
@since 10/12/2013
@version 1.0
/*/

//-------------------------------------------------------------------
Static Function GFEFIX09PRO( aArray )
	Local cFormatDt
	Local cFormatTm
	Local GFEFix9Log  := GFELog():New("GFEFIX09", "Programa de acerto GFEFIX09", "2")
	Local nI

	If !MsgYesNo("Deseja desvincular o romaneios do Documentos de Carga selecionados?")
		Return Nil
	EndIf
	GFEFix9Log:Add("** Empresa | Tipo Docto | Emissor            | Série | Número Docto   | Romaneio" )
	GFEFix9Log:NewLine()
	For nI := 1 to Len( aArray )
		dbSelectArea( "GW1" )
		GW1->( dbSetOrder( 1 ) )
		
		If GW1->( dbSeek( aArray[ nI ][ 9 ] + aArray[ nI ][ 2 ] + aArray[ nI ][ 8 ] + aArray[ nI ][ 5 ] + aArray[ nI ][ 6 ] ) ) .And. aArray[ nI ][ 1 ] 
			RecLock("GW1", .F.)	
				GW1->GW1_SIT    := "3"
				GW1->GW1_NRROM  := ""
			GW1->( MsUnLock() )	
			
			cFormatDt := stuff(DTOC(Date()), 3, 1, '')
			cFormatDt := stuff(cFormatDt, 5, 1, '')

			cFormatTm := stuff(Time(), 3, 1, '')
			cFormatTm := stuff(cFormatTm, 5, 1, '')

			GFEFix9Log:Add("** " + aArray[ nI ][ 9 ] + "        " + aArray[ nI ][ 2 ] + "        " + aArray[ nI ][ 8 ] + "       " + aArray[ nI ][ 5 ] + "   " + aArray[ nI ][ 6 ] + " " + aArray[ nI ][ 10 ] )
			GFEFix9Log:Save()
					
		Endif
	Next nI 
	
	msgInfo("Todos os Documentos de Carga selecinados estão liberados para que sejam vinculados a um novo romaneio.")
	
	GFEFix9Log:EndLog()	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX09AJD()

**Help 

@author Ana Claudia da Silva
@since 10/12/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function GFEFIX09AJD() 

msgInfo( " Funcionalidades do programa                                                   1-Listar os documentos de carga que estejam vinculados a um romaneio inexistente                                                                                                                                2-Ao processar o documento de carga será desvinculado do romaneio de carga e a situação alterada para 'Liberado'                                                            3-No diretório System do Protheus será gravado um arquivo de Log dos registros que foram alterados 'GFEFIX_YYYYMMDD_HHMMSS.log'")

Return .T.
