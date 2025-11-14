// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVTree - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTree
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVTree from ADVWidget
   data FbChangeOld
   data FCurrentItem
   data FActive
   
   //Construtor
   method ADVTree() constructor

   //Destrutor
   method _endADVTree()
   
   method treeSeek()
   method doRefresh()
   method initControl()
   method doAddItem()

   method doChange()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTree
Cria uma nova instância de ADVTree

@param       oOwner objeto pai
@param       cCaption título da janela
@param       nTop coordenada vertical superior
@param       nLeft coordenada horizontal esquerda
@param       nWidth largura da janela
@param       nHeight altura da janela
@param       oContainer objeto container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVTree(aoRendered) class ADVTree
  
  paramtype 0 var aoRendered as object
   
  ::ADVWidget(aoRendered)
  aAdd(::FClassesName, "ADVTREE")

  ::FActive := .f. //TODO: usar método activate?
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVTree
Finaliza a instância de ADVTree

@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVTree() class ADVTree
  
  ::_endADVWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVTree
  local oRendered := ::getRendered()
  local aItems := oRendered:getItems()

  ::FControl:reset()
	::FControl:BeginUpdate()
  
	montarArvore(::FActive, "", aItems, self) //TODO: setar Node root
  ::FActive := .t.
  
	::FControl:EndUpdate()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVTree
  local oRendered := ::getRendered()
		
  ::FControl := xTree():New(,,,,oRendered:getParent():getRender():getControl()) 

	::fbChangeOld := ::FControl:bChange
	
	::FControl:bChange := {|a,b,c| eval( ::fbChangeOld, a, b, c ), ;
                                 _litem := ::fControl:getCargo(), ;
                                 iif ( !( ::fCurrentItem == _litem ), eval( {|x| ::fCurrentItem := x, ::doChange()} , _litem ), .T. )}
//                                 _litem := iif( valtype( _litem ) == "N", _litem, 0 ), ;

//  ::FControl:addTree( -1, "<>", "", "" )
//  ::FControl:reset()
	
//	if len( ::fControl:aCargo ) > 0
//		::selectItem( ::fControl:aCargo[1][1] )
//	endif

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVTree()
   if .F.
     _ADVTree()
   endif
return

method doAddItem( anId, acDesc, anIdPai, acImgOpen, acImgClose ) class ADVTree
  local nChild := 1

  paramtype 1 var acDesc     as character
  paramtype 3 var acImgOpen  as character optional
  paramtype 4 var acImgClose as character optional

  if !( valtype( ::fControl ) == "O" )
    return
  endif

  //Impede que sejam disparados eventos personalizados
  if !(valtype( anIdPai ) == "U") .and. !(anIdPai == anId)
    nChild := 2
  else
    if len( ::fControl:aCargo ) > 0
      anIdPai := ::fControl:aCargo[1][1]
    else
      anIdPai := anId
    endif
    nChild := 1
  endif
  
  if !Empty( anIdPai )
    ::treeSeek(anIdPai)
  endif

  ::fControl:addItem( acDesc, anId, acImgClose, acImgOpen, nChild )

return

///////////////////////

static function montarArvore(alUpdate, anId, aaItems, aoControl)
	local aAux := {}
	local nLen := 0
	local nPos := 0
	local nCount := 0, lTree := .f.
	
	if len(aaItems) > 0
		if empty( anId )
			anId := aaItems[1, 1]
		endif
		nPos := aScan( aaItems, {|x| x[1] == anId} )
		
		aEval( aaItems, {|x| iif( x[2] == anId .and. !(x[2] == x[1]) , aAdd( aAux, x[1] ),  ) } )
		
		if nPos > 0
			if alUpdate
				aoControl:doAddItem(aaItems[nPos][1], aaItems[nPos][3], aaItems[nPos][2], aaItems[nPos][4], aaItems[nPos][5])
			else
				aoControl:FControl:addTree( aaItems[nPos][3], aaItems[nPos][5], aaItems[nPos][4], aaItems[nPos][1] )
				lTree := .t.
			endif
		endif
		
		nLen := len( aAux )
		for nCount := 1 to nLen
			montarArvore( alUpdate, aAux[nCount], aaItems, aoControl)
		next
		
		if lTree
			aoControl:FControl:EndTree()
		endif
	endif
    
return

method doChange() class ADVTree
  local oRendered := ::getRendered()
  
  oRendered:setCurrentItem(::FCurrentItem)

return

method treeSeek( nId ) class ADVTree
  local oControl := ::getControl()
	local nOldId := oControl:getCargo()
	local xRet := oControl:treeSeek( nId )

	//TODO: Força ativação do evento Change devido a um BUG no xTree
	if !( oControl:getCargo() == nOldId )
    if !isNull(::FbChangeOld)
      eval( ::FbChangeOld, oControl, nil, nil )
    endif  
	endif

return xRet