#include "protheus.ch"

Class TBPMUserTasks From TBIObject
	data fcSelectedFolder
	data faFolderOptions
	method new( oParent ) CONSTRUCTOR
	method newUserTasks( oParent )
	method selectFolder( cFolder )
	method selectedFolder()
	method getMenuOptions( cFolder )
endClass

method new( oParent ) class TBPMUserTasks
	::newObject()	
return ::newUserTasks( oParent )

method newUserTasks( oParent ) class TBPMUserTasks
	::foOwner := oParent
	::faFolderOptions := {}
	AAdd( ::faFolderOptions, "Todos" )
	AAdd( ::faFolderOptions, "Pendentes" )
	AAdd( ::faFolderOptions, "Finalizados" )
	AAdd( ::faFolderOptions, "Arquivados" )
	AAdd( ::faFolderOptions, "Iniciar Processo" )
	::fcSelectedFolder := ::faFolderOptions[ 1 ]
return

method selectFolder( cFolder ) class TBPMUserTasks
	default cFolder := ::fcSelectedFolder	
return ( ::fcSelectedFolder := if( ascan( ::faFolderOptions, cFolder ) > 0, cFolder, ::fcSelectedFolder ) )

method selectedFolder() class TBPMUserTasks
return ::fcSelectedFolder

method getMenuOptions( cFolder ) class TBPMUserTasks
	local nC
	local cHtml := '<table width="200" height="109" border="0" cellpadding="0" cellspacing="0" id="menuoptions">' + CRLF
	
	default cFolder := ::selectedFolder()
	
	for nC := 1 to len( ::faFolderOptions )
		cHtml += '<tr>' + CRLF
	
		if ( ::faFolderOptions[ nC ] == cFolder )
			cHtml += '<td width="10" height="22" background="themes/p10/bpm_mnu_bgd1.PNG">&nbsp;</td>' + CRLF
			cHtml += '<td width="180" height="22" background="themes/p10/bpm_mnu_bgd4.PNG"><strong><font size="2" face="Tahoma">'
			cHtml += ::faFolderOptions[ nC ]
			cHtml += '</font></strong></td>' + CRLF
			cHtml += '<td width="10" height="22" background="themes/p10/bpm_mnu_bgd4.PNG">&nbsp;</td>' + CRLF
		else
			cHtml += '<td width="10" height="22" background="themes/p10/bpm_mnu_bgd2.PNG">&nbsp;</td>' + CRLF
			cHtml += '<td width="180" height="22" background="themes/p10/bpm_mnu_bgd3.PNG"><strong><font size="2" face="Tahoma">'
			cHtml += '<a href="sigabpm.apw?selectfolder='
			cHtml += ::faFolderOptions[ nC ]
			cHtml += '">'
			cHtml += ::faFolderOptions[ nC ]
			cHtml += '</a></font></strong></td>' + CRLF
			cHtml += '<td width="10" height="22" background="themes/p10/bpm_mnu_bgd5.PNG">&nbsp;</td>' + CRLF
		endIf
		
	next
	
	cHtml += '</table>' + CRLF
return cHtml