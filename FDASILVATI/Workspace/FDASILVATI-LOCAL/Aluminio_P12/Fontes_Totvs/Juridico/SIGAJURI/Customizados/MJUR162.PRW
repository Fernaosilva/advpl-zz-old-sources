
//-------------------------------------------------------------------
/*/{Protheus.doc} MJURI132
Tela para filtrar e selecionar os registros da FILA de impressão NQ3
                                                                                                                              
@author Totvs
@since 17/07/2013
@version P10
/*/
//-------------------------------------------------------------------
User Function MJUR162(oLstFila, cUser, cThread, oPanel, oPanelPai, oCountFila)    
Local aRotina := {}
Local cLista := GetNextAlias()
Private oMark
Private oLstFila1
Private cUser1
Private cThread1
Private oPanel1     
Private oPanelPai1


oLstFila1:=oLstFila
cUser1:=cUser
cThread1:=cThread
oPanel1:=oPanel     
oPanelPai1:=oPanelPai

oMark := FWMarkBrowse():New()
oMark:SetAlias('NQ3')
oMark:SetSemaphore(.T.)  
oMark:SetFilterDefault("NQ3_CUSER  == '"+cUser+"' .AND. NQ3_FILIAL=='"+xFilial("NQ3")+"' .AND. NQ3_SECAO='"+cThread+"'") 
oMark:SetDescription('Filtro da Fila de Impressão - NQ3')
oMark:SetFieldMark( 'NQ3_OK' )                     
oMark:SetOnlyFields({ 'NQ3_CAJURI', 'NQ3_NUMCAS', 'NQ3_DIVIS', 'NQ3_CUSER', 'NQ3_SECAO', 'NQ3_LCLIEN', 'NQ3_AREAP', 'NQ3__SUBAP', 'NQ3__SISOC', 'NQ3__SIEXE' })
oMark:SetMenuDef('MJUR162')
oMark:SetAllMark( { || oMark:AllMark() } )
oMark:Activate()

Return NIL
                        /// 
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
  
//aAdd( aRotina, { "Visualizar", "VIEWDEF.JURA132", 0, 2, 0, NIL } ) // "Visualizar"

aAdd( aRotina, { "Pesquisar", "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"         FWMarkBrowse():SetMenuDef(< cMenuDef >)
aAdd( aRotina, { "Exclui Proc. Fila", "U_PROC162()", 0, 2, 0, NIL } ) // 

Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
// Utilizo um model que ja existe
Return //FWLoadModel( 'COMP011_MVC' )


//-------------------------------------------------------------------
Static Function ViewDef()
// Utilizo uma View que ja existe
Return //FWLoadView( 'COMP011_MVC' )


//-------------------------------------------------------------------
User Function PROC162()
Local aArea    := GetArea()
Local cMarca   := oMark:Mark()
Local lInverte := oMark:IsInvert()        
Local nCt      := 0

NQ3->( dbGoTop() )
While !NQ3->( EOF() )
	If oMark:IsMark(cMarca)
		nCt++                 

		Reclock( 'NQ3', .F. )
		dbDelete()
		MsUnlock()
		
		oMark:MarkRec()
	EndIf

	NQ3->( dbSkip() )
End
                                     
oMark:Refresh(.T.)

ApMsgInfo( 'Foram excluídos ' + AllTrim( Str( nCt ) ) + ' da fila de impressão.' )    

AtuFilaImp()

RestArea( aArea )

Return NIL
                  


//-----------------------------------------------
//-----------------------------------------------
//-------------------------------------------------------------------
/*/{Protheus.doc} AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)
Função utilizada para atualizar a fila de impressão
Uso Geral.                                  
@param oLstFila	Lista da fila de impressão
@Param cUser	   Objeto de criação do menu
@Param cThread   Posição da linha do Grid  
@Param oLstFila  ListBox da fila de impressão
@Param oPanel    Objeto contendo o panel da fila de impressão
@Param oPanelPai Objeto contendo o panel da pesquisa de processo 
@Return Nil
@author Clóvis Eduardo Teixeira
@since 06/01/10
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function AtuFilaImp() 

oLstFila1:ACOLS        := ListaColImp(oLstFila1:aHeader, cUser1, cThread1)
oLstFila1:oData:aArray := ListaColImp(oLstFila1:aHeader, cUser1, cThread1)  //Se nao deixar identicos ira dar erro "Array Out of Bound"!
oLstFila1:Refresh()       

if  (Len(oLstFila1:ACOLS) <= 0)
 	oLstFila1:Disable()   //oLstFila1:oBrowse:oMother:oBrowse:Disable()
Else 	
 	oLstFila1:Enable()    //oLstFila1:oBrowse:oMother:oBrowse:Enable()     
Endif 	
	                  
If !oPanel1:lVisible
  oPanel1:NHEIGHT := oPanelPai:NHEIGHT-50
  oPanel1:NTOP    := 0
  oPanel1:NLEFT   := 0
  oPanel1:NWIDTH  := 252
  oPanel1:Show()
Endif 

Return Nil        

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaColImp(aHead, cUser, cThread)
Função utilizada para preencher a lista.
Uso Geral.                                  
@Param		aHead   Array com o cabeçalho da lista.
@Param		cUser   Código do usuário do sistema
@Param    cThread Código da Thread
@Return		aCol	Array com o registros.
@author Clóvis Eduardo Teixeira
@since 05/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaColImp(aHead, cUser, cThread)
Local aCol   := {}
Local aArea  := GetArea()
Local nCols  := 0
Local cLista := GetNextAlias()
Local nX     := 0
Local nQtd   := 0    
Local atmp   := {}    
Local nLenAhead
                                                
cSQL := " SELECT NQ3_CAJURI,NQ3_NUMCAS,NQ3_DIVIS,NQ3_CUSER, NQ3_SECAO, NQ3_LCLIEN, NQ3_AREAP, NQ3__SUBAP, NQ3__SISOC, NQ3__SIEXE " +;                                            
        "   FROM " + RetSqlName('NQ3') + ' NQ3 '    +;
   		"  WHERE NQ3_CUSER  = "+ "'"+cUser+"'"      +;
	  	"    AND NQ3_FILIAL = '"+xFilial("NQ3")+"'" +;
	  	"    AND NQ3_SECAO  = "+ "'"+cThread+"'"    +;
		"	 AND D_E_L_E_T_ = '' "												 

	If ExistBlock("J162LstQ")   ////// novo Flavio --- Incluir campos na fila de impressão - Alterar a Query.
		cSQL := ExecBlock("J162LstQ",.F.,.F.,{cSQL,cUser,cThread})
	EndIf	
						

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)

dbSelectArea(cLista)
(cLista)->(dbGoTop())

//nLenAhead := LEN(aHead)
While (cLista)->(!Eof())
/*	aTmp := {}  
	For nX := 1 To nLenAhead
		aAdd(aTmp,(cLista)->(FieldGet(FieldPos(aHead[nX][2])))  )		
	Next nX	
	aAdd(aTmp,.F.)	
	aAdd(aCol,aTmp)
	(cLista)->(dbSkip())
*/
	aAdd(aCol,Array(LEN(aHead)+1))
	nCols++
	nQtd++
  
	For nX := 1 To LEN(aHead)		
    aCol[nCols][nX] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))  	
		
	Next nX
	
	aCol[nCols][LEN(aHead)+1] := .F.
	//dbSelectArea(cLista)
	(cLista)->(dbSkip())	
End

(cLista)->( dbcloseArea() )

RestArea( aArea )

nCountFila := nQtd
AtuCountFila(nQtd)

Return aCol


//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCountFila(nQtd)
Função utilizada para informar a quantidade de registros a pesquisa 
retornou.
Uso Geral.

@Param	nQtd	Quantidade de resistros.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCountFila(nQtdFila)
  oCountFila:cCaption := ' '+"Quantidade de Registros na Fila:"+' '+Alltrim(Str(nQtdFila)) //
  oCountFila:Refresh()
Return NIL