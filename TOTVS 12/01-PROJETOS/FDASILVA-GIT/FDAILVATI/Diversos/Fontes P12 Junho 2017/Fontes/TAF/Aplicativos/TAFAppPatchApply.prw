#include 'Protheus.ch'
#include 'apwizard.ch'
#include 'fileIO.ch'
#include "fwbrowse.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFAppPatchApply
Monta interface do app de aplicação de pacotes

@author Fabio V Santana / Luccas Curcio
@since 21/02/2017
@version 1.0 

@aParam 

@return Nil
/*/
//-------------------------------------------------------------------
function TAFAppPatchApply( oWizard , lRet , aIniSessions , cFile , nLargLin )

Local 	cMaskPatch	as character
Local  cAmbiente	as character

Local	nLinha		as numeric
Local	nColuna	as numeric
Local	nAltLinha	as numeric
Local	nX			as numeric

Local aOpcao as array

Local	oPnl1	as object

cMaskPatch	:= "Patch" + " (*.ptm) |*.ptm|"
cAmbiente 	:= ""

nLinha		:=	13
nColuna	:=	14
nAltLinha	:=	10
nX			:=	0	

oPnl1	:= Nil
aOpcao := {}

Define WIZARD oWizard;
	TITLE 'Assistente de aplicação de patch...';
	HEADER 'T A F';
	MESSAGE "TOTVS Automação Fiscal";			
	TEXT "Este assistente o auxiliará na aplicação de patchs nos ambientes do <b>TAF</b><br>" + ;
	"Basta selecionar o <b>ambiente</b> onde deseja aplicar a patch, e informar o <b>caminho</b> onde a patch está localizada.<br><br>" + ;
	"Na wizard a seguir, preencha os dados conforme solicitado.<br>" ;		 	
	NEXT { || .T. };
	FINISH { || lRet := .T.  };
	NOTESC

CREATE PANEL oWizard;
	HEADER "T A F - TOTVS Automação Fiscal";
	MESSAGE "Preencha corretamente as informações solicitadas...";
	BACK { || .T. };
	NEXT { || .T.};
	FINISH { || lRet := .T. }

	nLinha		:=	13
	nColuna		:=	14
	nAltLinha	:=	10	
	oPnl1		:= 	TPanel():New( 0, 0, , oWizard:oMPanel[ 2 ],, .F., .F.,,, nLargLin, 100, .T., .F. )
	
	//Carrego a lista de ambientes
	For nX := 1 to Len(aIniSessions)
		If Len(GetPvProfString( aIniSessions[nX], "SourcePath", "", getAdv97())) > 0
			If aIniSessions[nX] <> "PATCH"  
				aAdd(aOpcao,aIniSessions[nX])
			EndIf	
		EndIf
	Next nX

	TSay():New( nLinha, nColuna, { || 'Informar o <b>Ambiente</b>:' }, oPnl1,,,,,, .T., /*CLR_BLUE*/,, nLargLin , nAltLinha,,,,,,.T. )
	nLinha	+=	nAltLinha

	TCombobox():New(nLinha,nColuna,{|u| if( PCount()>0, cAmbiente:=u, cAmbiente )},aOpcao,nLargLin-15,nAltLinha,oPnl1,,,,,,.T.,,,,)			

	nLinha		+=	15
	TSay():New( nLinha, nColuna, { || 'Informe o caminho da <b>patch:</b>' }, oPnl1,,,,,, .T., /*CLR_BLUE*/,, nLargLin, nAltLinha,,,,,,.T. )

	nLinha		+=	nAltLinha
	TButton():New( nLinha,nColuna,"Buscar",oPnl1,{||cFile:=cGetFile(cMaskPatch,""),.T.},30,nAltLinha + 2,,,,.T.,.F.,,.T., ,, .F.)			
	TGet():New( nLinha, nColuna + 32, {|u| if( PCount()>0, cFile:=u, cFile )}, oPnl1, nLargLin - 47, nAltLinha, "@",, 0,,, .F.,, .T.,, .F.,, .F., .F.,, .F., .F.,, cFile,,,, )			
									
Activate WIZARD oWizard Centered

return

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFPatchApplier
Cria o arquivo .bat que vai aplicar as patch selecionadas

@author Fabio V Santana
@since 21/02/2017
@version 1.0 

@aParam 

@return Nil
/*/
//-------------------------------------------------------------------
Function TAFPatchApplier(cAmbiente as character , cFile as character)

Local cString   as character
Local cRootPath as character
Local cServer   as character
Local cBuild 	  as character
Local cPathTDS  as character

Local nHdPatch  as numeric
Local nPorta	  as numeric

cString 	:= ""
cRootPath 	:= AllTrim(GetSrvProfString("RootPath",""))
cServer 	:= GetProfString( "TCP", "Server", "", .T. )
cBuild		:= Substr(GetBuild(.F.),1,At(("-"),GetBuild(.F.))-1)
cPathTDS 	:= cRootPath + "TOTVS Developer Studio"

nHdPatch 	:= FCreate(cRootPath+ "Install\Patch.bat")
nPorta		:= GetPvProfileInt("TCP", "Port", 5999, GetRemoteIniName() )	

//--------------------------------------------------------------------------------------------------------------------//
//                                                     Cria o patch.bat                                              //
//--------------------------------------------------------------------------------------------------------------------//

//Seto o TDS_APPRE
cString +="SET TDS_APPRE=" + cPathTDS + "\" 

//Monto a String de aplicação de patch
cString += CRLF
cString += "java -jar tdscli.jar patchapply serverType=AdvPL"
cString += " server=" 	+ AllTrim(cServer)
cString += " build=" 	+ AllTrim(cBuild)
cString += " port=" 		+ AllTrim(Str(nPorta))
cString += " user=admin"
cString += " psw= "
cString += " environment=" 	+ AllTrim(cAmbiente)
cString += " localPatch=T"
cString += " patchFile=" 	+ AllTrim(cFile)
cString += " applyOldProgram=T"

If nHdPatch <> -1
    FWrite(nHdPatch, cString)
    FClose(nHdPatch)

	//Executa a bat para aplicar a patch
	ShellExecute("Open", cRootPath + "Install\Patch.bat", "", cRootPath + "TOTVS Developer Studio\", 1 )
	Sleep(3000)
	FErase(cRootPath + "Install\Patch.bat")
Else
	MsgInfo("Não foi possível criar o arquivo facilitador para aplicação de patchs. Verifique suas permissões de gravação em disco.", "Falha!")	
Endif

Return