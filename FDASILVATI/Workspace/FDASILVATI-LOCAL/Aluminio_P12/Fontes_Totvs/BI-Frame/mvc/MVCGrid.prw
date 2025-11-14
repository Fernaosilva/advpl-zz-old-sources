// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCGrid - Widget Grid
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCGrid
Componente visual Grid

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCGrid from MVCWidget
   data fHeader
   data FActions

   data data         as property

   //Construtor
   method MVCGrid() constructor
	method _new() constructor

   //Destrutor
   method _endMVCGrid()

   //Métodos
   method doRender() 
  method initRender()

   method doGetVal()
   method doDblClick()
   method doHeaderClick()

   method doActClick()
   method doActHeader()

   method addAction()
   method getAction()
   method actionCount()

   method addColumn()
   method getColumn()
   method columnCount()

   method evDblClick()
   method evHeaderClick()
   method evHeadAction()  
	method evAction(aoEvent)
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCGrid
Cria uma nova instância de MVCGrid

@param      oOwner objeto pai
@param      oContainer container
@param      cFldType tipo do campo
@param      nFldLen tamanho do campo
@param      nFldDec número de casas decimais
@author     0000 - BI TEAM            
@version    P11
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCGrid( cName ) class MVCGrid

   paramtype 0 var cName as character

   ::MVCWidget( cName )
   aAdd( ::FClassesName, "MVCGRID" )

   ::fData    := {}
   ::fHeader  := {} 
   ::FActions := {}

   ::addEvent(EV_GRID_DBLCLICK,		{ |event, ctx| ctx:evDblClick(event) })
   ::addEvent(EV_GRID_HEADERCLICK,	{ |event, ctx| ctx:evHeaderClick(event) })
   ::addEvent(EV_GRID_ACTHEADER,		{ |event, ctx| ctx:evHeadAction(event) })
   ::addEvent(EV_GRID_ACTCLICK,		{ |event, ctx| ctx:evAction(event) })

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCGrid
Finaliza a instância de MVCStatusBar

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCGrid() class MVCGrid

   ::FHeader  := nil
   ::FActions := nil
   ::FData    := nil
   ::_endMVCWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author   0000 - BI TEAM            
@version  P11
@since    05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCGrid
   if isNull(::FRender)
      ::FRender := ::getFactory():newGrid( self )
   endif
return

method doRender() class MVCGrid

   ::getRender():render()

return

// --------------------------------------------------------------------------------------
method getData() class MVCGrid 

return ::fData

// --------------------------------------------------------------------------------------
method setData(aaData) class MVCGrid
   paramtype 0 var aaData as array

   ::fData := aaData
   if !isNull(::FRender)
     ::refresh()
   endif  

return
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doDblClick
Evento de tratamento do click duplo do mouse

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doDblClick( nRow, nCol ) class MVCGrid

   ::event(EV_GRID_DBLCLICK, {nRow, nCol})

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doHeaderClick
Evento de tratamento do click do mouse no header

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doHeaderClick( nCol ) class MVCGrid

   ::event(EV_GRID_HEADERCLICK, nCol)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doActClick
Evento de tratamento do click duplo do mouse em colunas de ação

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doActClick( nRow, nAction ) class MVCGrid

  ::dispatch(::FActions[nAction, 2], ::getData()[nRow]) //TODO: Enviar somente os campos da PK

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doActHeader
Evento de tratamento do click do mouse no header em colunas de ação

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doActHeader( nAction ) class MVCGrid

   ::event(EV_GRID_ACTHEADER, ::fActions[nAction][2])

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doGetVal
Evento de solicitação de valor de célula

@param    nRow Linha atual
@param    nCol Coluna atual
@return   xVal valor da coluna
@author   0000 - BI TEAM            
@version  P11 
@since    05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doGetVal( nRow, nCol ) class MVCGrid 
   local xVal := nil

   if len(::FData) > 0 .and. nRow <= len(::FData)
     xVal := eval( ::fHeader[nCol][1], nRow, ::fData )
     if ::fHeader[nCol][7] == "M"
       nPos := at(CR, xVal)
       if nPos > 0
         xVal := substr(trim(xVal), 1, nPos - 1) + "..."
       endif  
     endif
   endif
   
return xVal 

//-------------------------------------------------------------------------------------
method addAction(acName, anEventCode) class MVCGrid
   aAdd(::FActions, { acName, anEventCode })
return

//-------------------------------------------------------------------------------------
method getAction( nAction ) class MVCGrid

return aClone( ::FActions[nAction] )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} actionCount
Retorna a quantidade de Actions

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method actionCount() class MVCGrid

return len( ::FActions )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addColumn
Adiciona uma nova coluna na grid

@param     bData Codeblock com o dado a ser apresentado na coluna
@param     cCaption Título da coluna
@param     nWidth Tamanho do campo (caracteres)
@param     cPicture Máscara de apresentação
@param     nAlign Alinhamento (VW_GRDALIGN_LEFT, VW_GRDALIGN_CENTER, VW_GRDALIGN_RIGHT)
@param     lBitMap Indica que a coluna é um bitmap
@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method addColumn( bData, cCaption, nWidth, cPicture, nAlign, lBitMap, cType ) class MVCGrid
   aAdd( ::fHeader, {bData, cCaption, nWidth, cPicture, nAlign, lBitMap, cType} )
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getColumn
Retorna um array com os dados de uma coluna

@param     nCol Número da coluna
@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getColumn( nCol ) class MVCGrid

return aClone( ::fHeader[nCol] )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} columnCount
Retorna a quantidade de colunas

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method columnCount() class MVCGrid

return len( ::fHeader )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evoDblClick
Processa o evento EV_GRID_DBLCLICK	

@author    0548 - Alan Cândido
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method evDblClick(aoEvent) class MVCGrid
//  bifwMsgStop("Desculpe, doDblClick() ainda não implementado")
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doHeaderClick
Processa o evento EV_GRID_HEADERCLICK

@author    0548 - Alan Cândido
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method evHeaderClick(aoEvent) class MVCGrid
//  bifwMsgStop("Desculpe, doHeaderClick() ainda não implementado")
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evHeadAction
Processa o evento EV_ACTHEADER

@author    0548 - Alan Cândido
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method evHeadAction(aoEvent) class MVCGrid
//  bifwMsgStop("Desculpe, doHeadAction() ainda não implementado")
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evAction
Processa o evento EV_GRID_ACTCLICK

@author    0548 - Alan Cândido
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method evAction(aoEvent) class MVCGrid
	Local oParm	:= aoEvent:getParam()

	::doActClick( oParm:getNValue("NROW"), oParm:getNValue("NACTION") )

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCGrid

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCGrid()
   if .F.
      _MVCGrid()
   endif
return