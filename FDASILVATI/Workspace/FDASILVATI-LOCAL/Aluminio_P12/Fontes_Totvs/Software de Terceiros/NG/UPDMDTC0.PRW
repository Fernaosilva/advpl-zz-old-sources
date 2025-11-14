#Include "Protheus.ch"
#Include "UPDMDTCH2.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC0
CRIAÇÃO CAMPO TMK RESPONSÁVEL AMBIENTAL

@author Guilherme Benkendorf
@since 27/07/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDTC0()

	Local cModulo := "MDT"
	Local bPrepar := { || fInicio () }
	Local bFinish := { || fFinal() } 
	Local nVersao := 1
	
	NGCriaUpd( cModulo , bPrepar , nVersao , bFinish )
		
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variáveis para alteração do dicionário.

@author Guilherme Bekendorf
@since 27/08/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fInicio()

	aSX2 := { { "TMK" } }

	aAdd( aSX3 , { "TMK" , Nil , "TMK_RESAMB" , "C" , 1 , 0 , ;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0196 ,STR0196 ,STR0196 ,;//Tit. Port.,Tit.Esp.,Tit.Ing. // "Saida Logix" 
					STR0197 ,STR0197 ,STR0197 ,;	//Desc. Port.,Desc.Esp.,Desc.Ing. // "Código de Saida Logix"
					"@!",;//Picture
					"" ,;	//Valid
					X3_EMUSO_USADO,;//Usado
					"'2'" ,;//Relacao
					" ",1,X3_USADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;	//VldUser
					STR0155,STR0155,STR0155,;	//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Não"
					" ",""," "," "," "	})//PictVar,When,Ini BRW,GRP SXG,Folder
					
	aAdd( aHelp , { "TMK_RESAMB" , STR0198  } ) // "Indica se é responsável pelos registros ambientais da empresa. Opções: 1=Sim ou 2=Não."
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao para popular o campo TMK_RESAMB para sim em todos os Engenheiros
de Segurança

@author Guilherme Bekendorf
@since 27/08/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fFinal()
	
	dbSelectArea( "TMK" )
	dbSetOrder( 1 )
	dbGotop()
	
	While TMK->( !Eof() )
		RecLock( "TMK" , .F. )
			If TMK->TMK_INDFUN == "4"
				TMK->TMK_RESAMB := "1" //Sim
			Else
				TMK->TMK_RESAMB := "2" //Não
			EndIf
		MsUnLock()
		TMK->( dbSkip() )
	End

	NGSX3ORDER( "TMK_RESAMB" , "TMK" , "TMK_MONBIO" )
	
Return .T.