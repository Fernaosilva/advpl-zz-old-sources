// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVLayer - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVLayer
Classe base que representa um componente visual container ADVPL

@author      0000 - BI TEAM            
@version   P11
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVLayer from ADVWidget

   //Construtor
   method ADVLayer() constructor

   //Destrutor
   method _endADVLayer()
   method initControl()
   method refresh()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVLayer
Cria uma nova instância de ADVLayer

@param     aoRendered objeto que será renderizado
@author    0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVLayer(aoRendered) class ADVLayer

   paramtype 0 var aoRendered as object
   
   ::ADVWidget(aoRendered)
   aAdd(::FClassesName, "ADVLAYER")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVLayer
Finaliza a instância de ADVLayer

@author    0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVLayer() class ADVLayer

   ::_endADVWidget()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVLayer
   local oRendered := ::getRendered(), oLayer := nil

   ::FControl := FwLayer():New()

   ::FControl:init( oRendered:getParent():getRender():getControl(),.F./*CLOSE*/,.F./*PLASTIC*/ )

   oLayer := oRendered:getLayer( LAYER_LAYOUT_NORTH )
   if !isNull( oLayer )
      ::FControl:addLine( "NORTH", oLayer:getPctHeight(), .F. )
      ::FControl:addCollumn( "NORTH", 100, .T., "NORTH" )
   endif

   oLayer := oRendered:getLayer( LAYER_LAYOUT_CENTER )
   ::FControl:addLine( "CENTER", oLayer:getPctHeight() , .F. )

   oLayer := oRendered:getLayer( LAYER_LAYOUT_SOUTH )
   if !isNull( oLayer )
      ::FControl:addLine( "SOUTH", oLayer:getPctHeight() , .F. )
      ::FControl:addCollumn( "SOUTH", 100, .T., "SOUTH" )
   endif

   oLayer := oRendered:getLayer( LAYER_LAYOUT_WEST )
   if !isNull( oLayer )
      ::FControl:addCollumn( "WEST", oLayer:getPctWidth(), .T. , "CENTER" )
   endif

   oLayer := oRendered:getLayer( LAYER_LAYOUT_CENTER )
   ::FControl:addCollumn( "CENTER", oLayer:getPctWidth(), .T. , "CENTER" ) //TODO: Verificar tamanhos

   oLayer := oRendered:getLayer( LAYER_LAYOUT_EAST )
   if !isNull( oLayer )
      ::FControl:addCollumn( "EAST", oLayer:getPctWidth(), .T. , "CENTER" )
   endif

return

//-------------------------------------------------------------------------------------
method refresh() class ADVLayer

   if !isNull(::FControl)   
      ::doRefresh()
                 
      processMessages()
   endif  

return                                                                                 

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVLayer()
   if .F.
      _ADVLayer()
   endif
return