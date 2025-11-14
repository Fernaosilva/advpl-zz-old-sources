#include "biSecIncs.ch"

function biSecDMod( acId, acDescricao )

   local oModel := nil
   local oMProc := nil
   local oMOper := nil
   local oMOption := nil

   local lSave := .F.
   local lOk := .T.
   local cRet := ""
   
   acId := Upper( Alltrim( acId ) )
   
   oModel := biGetModel( "SecModule" )

   if oModel:getByPk({ upper( acId ) })
      lSave := !( Alltrim( acDescricao ) == Alltrim( oModel:getValue( "DESCR" ) ) )
   else 
      lSave := .T.
      oModel:newRecord() 
   endif

   if lOk .and. lSave
      oModel:beginEdit()

      oModel:setValue( "ID", acId )
      oModel:setValue( "DESCR", acDescricao )

      lOk := oModel:endEdit()

      lOk := lOk .and. oModel:doProcOper()
   endif

   if lOk
      oMProc := biGetModel( "SecProcess" )
      oMOper := biGetModel( "SecOperation" )      
      oMOption := biGetModel( "SecOption" )

      oMproc:setFilter( "ID_MODULE=='" + acId + "'" )
   endif

   while lOk .and. !oMproc:eof()
      oMOper:setFilter( "ID_PROCESS=='" + oMproc:getValue( "ID" ) + "'" )

      while lOk .and. !oMOper:eof()
         oMOption:setFilter( "ID_OPERATI=='" + oMOper:getValue( "ID" ) + "'" )

         while lOk .and. !oMOption:eof()
            oMOption:deleteRecord()
            lOk := oMOption:doProcOper() 

            oMOption:_next()
         enddo
         
         if lOk
            oMOper:deleteRecord()
            lOk := oMOper:doProcOper() 
         endif

         oMOption:clearFilter()

         oMOper:_next()
      enddo

      if lOk
         oMproc:deleteRecord()
         lOk := oMproc:doProcOper() 
      endif

      oMOper:clearFilter()

      oMproc:_next()
   enddo

   oMProc:clearFilter()

   if lOk
      cRet := acId
   endif

return cRet

function biSecDProc( acIdModule, acName, acDescr, acNameParent )
   local lOk := .T.
   local acId := "" 

   local acIdParent := ""

   local oModel := nil
   local oAuxModel := nil

   acName := Upper( acName )

   oModel := biGetModel( "SecProcess" )
   
   if !isNull( acNameParent )
      acNameParent := Upper( acNameParent )

      oAuxModel := biGetModel( "SecProcess", "_Aux" )
      oAuxModel:setFilter( "ID_MODULE=='" + acIdModule + "'" )

      while !oAuxModel:eof()
         if oAuxModel:getValue( "NAME" ) == acNameParent
            acIdParent := oAuxModel:getValue( "ID" )

            exit
         endif

         oAuxModel:_next()
      enddo
      
      oAuxModel:clearFilter()
      
      if Empty( acIdParent )
         lOk := .F.
      endif
   endif
   
   if lOk
      oModel:newRecord()
      oModel:beginEdit()

      oModel:setValue( "ID_MODULE", acIdModule )
      oModel:setValue( "NAME", Upper( acName ) )
      oModel:setValue( "DESCR", acDescr )

      if !Empty( acIdParent )
         oModel:setValue( "ID_PROCESS", acIdParent )
      endif

      lOk := oModel:endEdit()
      lOk := lOk .and. oModel:doProcOper()
   endif

   if lOk
      acId := oModel:getValue( "ID" )
   endif

return acId

function biSecDOper( acIdProc, acName, acDescr , aaOption )

   local lOk := .T.
   local acId := ""
   local oModel := nil 
   
   local nLen := 0
   local nInd := 0

   acName := Upper( acName )

   oModel := biGetModel( "SecOperation" )
   
   oModel:newRecord()
   oModel:beginEdit()

   oModel:setValue( "ID_PROCESS", acIdProc )
   oModel:setValue( "NAME", Upper( acName ) )
   oModel:setValue( "DESCR", acDescr )

   lOk := oModel:endEdit()
   lOk := lOk .and. oModel:doProcOper()

   if lOk
      acId := oModel:getValue( "ID" )
      
      if valtype( aaOption ) == "A"
         oModel := biGetModel( "SecOption" )
         nLen := len( aaOption )
         
         for nInd := 1 to nLen
            oModel:newRecord()
            oModel:beginEdit()
   
            oModel:setValue( "NAME", Upper( aaOption[nInd] ) )
            oModel:setValue( "ID_OPERATI", acId )

            lOk := oModel:endEdit()
            lOk := lOk .and. oModel:doProcOper()

            if !lOk
               exit
            endif
         next
      endif
   endif
   
   if !lOk
      acId := ""
   endif

return acId