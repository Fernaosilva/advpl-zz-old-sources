#include "protheus.ch"

Function TListObjects( )
return TListObjects():new()
                                
Class TListObjects From TBIObject
 	data faObjects
 		
	method new() CONSTRUCTOR
	method listObjects()
	method addObject( oObject )
	method delObject( nIndex )
	method insObject( nPosition, oObject )
	method indexOf( nIndex )
	method sort( bCondition )
	method length()
	method free()
endclass

method new() Class TListObjects
	::listObjects()
return

method listObjects() Class TListObjects
	::newObject()
	::faObjects := {}
return

method addObject( oObject ) Class TListObjects
	Aadd( ::faObjects, oObject )
return ::indexOf( ::length() )

method delObject( nIndex ) Class TListObjects
	if nIndex > 0 .and. nIndex <= len( ::faObjects )
		ADel( ::faObjects, nIndex )
		ASize( ::faObjects, len( ::faObjects ) -1 )
	else
		return .f.
	end
return .t.

method indexOf( nIndex ) Class TListObjects
	if valtype( nIndex ) == "N"
		if nIndex > 0 .and. nIndex <= len( ::faObjects )
			return ::faObjects[ nIndex ]
		end
	elseif valtype( nIndex ) == "C"
		return ::indexOf( AScan( ::faObjects, { |x| lower( x:getID() ) == lower( nIndex ) } ) )
	elseif valtype( nIndex ) == "O"
		return ::indexOf( AScan( ::faObjects, { |o| o == nIndex } ) )
	end
return nil

method insObject( nPosition, oObject ) Class TListObjects
	if nPosition > 0 .and. nPosition <= len( ::faObjects )
		ASize( ::faObjects, len( ::faObjects ) +1 )
		AIns( ::faObjects, oObject )
	else
		return .f.
	end
return .t.

method sort( bCondition ) Class TListObjects
	if valtype( bCondition ) == "B"
		::faObjects := ASort( ::faObjects,,, bCondition )
	else
		return .f.
	end
return .t.

method length() Class TListObjects
return len( ::faObjects )

method free() Class TListObjects
	AEval( ::faObjects, { |o| o:free() } )
	::faObjects := {}
return
