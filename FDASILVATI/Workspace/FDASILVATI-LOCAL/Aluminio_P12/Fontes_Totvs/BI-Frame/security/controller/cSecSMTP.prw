// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : View
// Fonte  : cSecSMTP
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// control SECSMTP
// ======================================================================================
register controller SECSMTP
   model SECSMTP
   view SECSMTP

//--------------------------------------------------------------------------------------
command FORM()
   local oView  := nil
   local oModel := ::getModel()
   
   local lRet := nil
   
   if oModel:seekByPk( { "0000000001" } )
      oModel:editRecord()

      oView := ::getPresentation( "FORM" )
      oView:activate()
      
      lRet := oView:getReturnCode()
   else
      bifwMsgStop( "Registro não localizado!" )
   endif

end command return (lRet)

//--------------------------------------------------------------------------------------
end controller
