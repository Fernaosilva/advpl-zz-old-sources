#include 'Protheus.ch'
#Include 'fwmvcdef.ch'
#include 'GPEA931.CH'

//IntegraГЦo com o TAF
Static lIntTAF		:= ((SuperGetMv("MV_RHTAF",, .F.) == .T.) .AND. Val(SuperGetMv("MV_FASESOC",/*lHelp*/,' ')) >= 1 )
Static cVersEnvio	:= ""
Static cVersGPE		:= ""


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFuncao    	Ё GPEA931    Ё Autor Ё Marcia Moura      		  	                Ё Data Ё 21/11/2016 Ё╠╠
╠╠цдддддддддддддеддддддддддддадддддддаддддддддддддддддддддддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescricao 	Ё Agentes Publicos                                                                    Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   	Ё GPEA931()                                                    	  		            Ё╠╠
╠╠цдддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       	Ё Menu SIGAGPE                                                                      Ё╠╠
╠╠цдддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.               			            Ё╠╠
╠╠цдддддддддддддбддддддддддбддддддддддддддддбдддддддддбддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAnalista     Ё Data     Ё ISSUE                    Ё  Motivo da Alteracao                        Ё╠╠
╠╠цдддддддддддддеддддддддддеддддддддддддддддедддддддддеддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁMarcia Moura Ё21/11/2016ЁMRH-2369      Ё Inclusao rotina.                                        Ё╠╠
╠╠ЁMarcia Moura Ё24/11/2016ЁMRH-19        ЁInclusao dos controles para  Audesp                      Ё╠╠
╠╠|Claudinei S. |19/09/2017|DRHESOCP-904  |Incluida validaГЦo do MV_AUDESP p/ liberaГЦo do cadastro.Ё╠╠
╠╠|Marcos Cout. |12/12/2017|DRHESOCP-2201 |Realizando ajustes no filtro do programa. Somente serА   Ё╠╠
╠╠|             |          |              |exibido os funcionАrios q se enquadrarem na config certa Ё╠╠
╠╠|             |          |              |Realizando a criaГЦo da funГЦo de Commit especifica para Ё╠╠
╠╠|             |          |              |o Model e integraГЦo do evento S-2200 e S-2206           Ё╠╠
╠╠|CecМlia C.   |21/12/2017|DRHESOCP-2463 |Ajuste no campo RS9_PROES para leiaute 2.4.              Ё╠╠
╠╠юдддддддддддддаддддддддддаддддддддддддддддадддддддддаддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function GPEA931 ()
	Local oMBrowse
	Local cFiltraRh
	private cTrabAgPubl := fCatTrabEFD("AGE")

	If !ChkFile("RS9")
		Help( " ", 1, OemToAnsi(STR0025),, OemToAnsi(STR0026) + CRLF + OemToAnsi(STR0032), 1, 0 )	//ATENCAO"###"Foram encontradas divergЙncias no dicionАrio de dados"
		Return 																								//"Tabela RS9 nЦo encontrada. Execute o UPDDISTR - atualizador de dicionАrio e base de dados."
	Else

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("SRA")
	oMBrowse:SetDescription(OemToAnsi(STR0001)) //Dados Agente Publico

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa o filtro utilizando a funcao FilBrowse                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cFiltraRh := " RA_CATEFD $ '" + cTrabAgPubl + "'"
	cFiltraRh += " .AND. RA_VIEMRAI $ '30|31|35'"
	cFiltraRh += " .AND. (Empty(RA_DEMISSA) .OR. DToC(RA_DEMISSA) >= '" + DToC(dDataBase) + "')"		

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa o filtro utilizando a funcao FilBrowse                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oMBrowse:SetFilterDefault( cFiltraRh )
	oMBrowse:SetLocate()
	GpLegMVC(@oMBrowse)

	oMBrowse:ExecuteFilter(.T.)

	oMBrowse:Activate()
Endif

Return

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё MenuDef		ЁAutorЁ  Glaucia M.       Ё Data Ё16/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCriacao do Menu do Browse.                                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title OemToAnsi(STR0002)  Action 'PesqBrw'			OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina Title OemToAnsi(STR0003)  Action 'VIEWDEF.GPEA931'	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina Title OemToAnsi(STR0004)  Action 'VIEWDEF.GPEA931'	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina Title OemToAnsi(STR0005)  Action 'VIEWDEF.GPEA931'	OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ModelDef		ЁAutorЁ  Glaucia M.       Ё Data Ё16/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Modelagem da gravacao.                            Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁModel em uso.												Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function ModelDef()

Local oModel		:= Nil
Local oStruSRA 		:= FWFormStruct( 1, 'SRA')
Local oStruRS9		:= FWFormStruct(1, 'RS9')
Local bPosValid 	:= { |oModel| Gp931PosVal( oModel )}
Local bCommit		:= {|oModel| Gp931Com(oModel)}

oModel     	:= MPFormModel():New('GPEA931', /*bPreValid*/, bPosValid, bCommit, /*bCancel*/ )
oStruSRA	:= FWFormStruct(1,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})
oModel:AddFields( 'SRATITLE',				, oStruSRA )
oModel:AddFields( 'RS9MASTER', 'SRATITLE', oStruRS9,,)

oModel:GetModel( 'RS9MASTER' ):SetDescription(OemToAnsi(STR0001)) //Agente Publico   

oModel:SetRelation('RS9MASTER', {{'RS9_FILIAL', 'xFilial("RS9")'}, {'RS9_MAT', 'RA_MAT'}}, RS9->(IndexKey(1)))

oModel:GetModel( "SRATITLE" ):SetOnlyQuery(.T.)

Return( oModel )
/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё ViewDef		ЁAutorЁ  Glaucia M.       Ё Data Ё16/09/2013Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRegras de Interface com o Usuario                           Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA922                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁView em uso.    											Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function ViewDef()
Local oView		:= NIL
Local oModel	:= FWLoadModel('GPEA931')
Local oStruSRA	:= FWFormStruct(2, 'SRA')
Local oStruRS9	:= FWFormStruct(2, 'RS9')
Local lAudesp	:= SuperGetMv('MV_AUDESP',, .F.)

oStruSRA		:= FWFormStruct(2,"SRA",{|cCampo|  AllTrim(cCampo) $ "|RA_MAT|RA_NOME|RA_ADMISSA|"})

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_SRA",oStruSRA,"SRATITLE")
oView:AddField("VIEW_RS9", oStruRS9, 'RS9MASTER')

oStruSRA:RemoveField("RA_FILIAL")
oStruRS9:RemoveField( 'RS9_MAT' )

If !lAudesp
	oStruRS9:RemoveField( 'RS9_APESC' )
	oStruRS9:RemoveField( 'RS9_APESP' )
	oStruRS9:RemoveField( 'RS9_APFPRO' )
	oStruRS9:RemoveField( 'RS9_APEXER' )
	oStruRS9:RemoveField( 'RS9_APATIV' )
	oStruRS9:RemoveField( 'RS9_APFUN' )
	oStruRS9:RemoveField( 'RS9_MUNLOT' )
	oStruRS9:RemoveField( 'RS9_ENTLOT' )
	oStruRS9:RemoveField( 'RS9_CARGOP' )
	oStruRS9:RemoveField( 'RS9_REGJUR' )
	oStruRS9:RemoveField( 'RS9_AUTETO' )
	oStruRS9:RemoveField( 'RS9_NUPROC' )
	oStruRS9:RemoveField( 'RS9_SITUAC' )
Else
	oStruRS9:AddGroup( 'Grupo00', OemToAnsi(STR0030) , '', 2 )   	//'AUDESP'
	oStruRS9:SetProperty( "RS9_APESC"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_APESP"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_APFPRO"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_APEXER"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_APATIV"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_APFUN"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_MUNLOT"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_ENTLOT"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_CARGOP"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_REGJUR"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_AUTETO"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_NUPROC"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStruRS9:SetProperty( "RS9_SITUAC"	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
Endif

If RS9->( ColumnPos( "RS9_CAR" ) # 0 )
	oStruRS9:AddGroup( 'Grupo01', OemToAnsi(STR0031) , '', 2 )       //'eSocial'
	oStruRS9:SetProperty( "RS9_PROES"	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_TPPROV"	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_DTNOM" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_DTPOSS"	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_DTEX" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_SEG" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_CAR" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_DTCAR" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStruRS9:SetProperty( "RS9_PROC" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
Endif

oStruSRA:SetNoFolder()

oView:SetOnlyView('VIEW_SRA')
oView:CreateHorizontalBox( 'SUPERIOR', 12 )
oView:CreateHorizontalBox( 'INFERIOR', 88 )

oView:SetOwnerView('VIEW_SRA', 'SUPERIOR')
oView:SetOwnerView('VIEW_RS9', 'INFERIOR')

oView:EnableTitleView('VIEW_SRA', OemToAnsi(STR0006)) // "FuncionАrio"
oView:EnableTitleView('VIEW_RS9', OemToAnsi(STR0001)) // "Fatos Relevantes"

Return oView

/*/{Protheus.doc}fGpa931Sit()
- FunГЦo responsАvel por exibir os cСdigos dos tipo de situaГУes do agente pЗblico

@author: 	Claudinei Soares
@since:	31/03/2017
@version: 	1.0
/*/

Function fGpa931Sit()
Local cTitulo  		:= OemToAnsi(STR0021) // "SituaГУes"
Local MvPar    		:= &(ReadVar())
Local MvParDef 		:= "" 
Local MvStrRet		:= ""
Local lRet     		:= .T. 
Local l1Elem   		:= .F.  
Local nGrupo		:= 0
Local aArea			:= GetArea()
Local aContPr			:= {}

Private aGrpVerba	:= {}

VAR_IXB := MvPar

aContPr := {;                  
OemToAnsi(STR0007),; //"0 - NЦo Informado"
OemToAnsi(STR0008),; //"1 - Ativo"
OemToAnsi(STR0009),; //"2 - Aposentado"
OemToAnsi(STR0010),; //"3 - Cedido de"
OemToAnsi(STR0011),; //"4 - Cedido para"
OemToAnsi(STR0012),; //"5 - Demitido"
OemToAnsi(STR0013),; //"6 - Encerramento de LotaГЦo"
OemToAnsi(STR0014),; //"7 - Exonerado"
OemToAnsi(STR0015),; //"8 - Falecido"
OemToAnsi(STR0016),; //"9 - Fim de cessЦo"
OemToAnsi(STR0017),; //"A - LicenГa sem vencimento"
OemToAnsi(STR0018),; //"B - LicenГa saЗde superior a 15 dias"
OemToAnsi(STR0019),; //"C - Reformado"
OemToAnsi(STR0020)}  //"D - Transferido para Reserva"

MvParDef := "0123456789ABCD"

If f_Opcoes(@MvPar,cTitulo,aContPr,MvParDef,,,l1Elem)
	For nGrupo := 1 To Len(MvPar)
		If (SubStr(MvPar, nGrupo, 1) # "*")
			MvStrRet += SubStr(mvpar, nGrupo, 1)
		Else
			MvStrRet += Space(1)
		Endif
	Next nGrupo
	VAR_IXB := AllTrim(MvStrRet)
EndIf

RestArea(aArea)
Return(lRet)


/*/{Protheus.doc}VldRS9Sit()
- FunГЦo responsАvel por validar os codigos do campo RS9_SITUAC

@author: 	Claudinei Soares
@since:	31/03/2017
@version: 	1.0
/*/


Function VldRS9Sit()(cCodigos)
Local lRet	:= .T.
Local nX	:= 0

cCodigos := StrTran(cCodigos, " ","")
For nx := 0 To Len(cCodigos)
	If !(SUBSTR(cCodigos, nx, 1) $ "0123456789ABCD")
		lRet := .F. 
	EndIf
Next nx

Return lRet

/*/{Protheus.doc}Gp931PosVal()
- FunГЦo responsАvel por realizar a validaГЦo dos campos do cadastro (TUDOOK)
@author: 	Claudinei Soares
@since:	24/11/2017
@version: 	1.0
/*/

Static Function Gp931PosVal( oModel )

Local lRetorno      := .T.
Local nOperation
Local oModelRS9		:= oModel:GetModel('RS9MASTER')

nOperation := oModelRS9:GetOperation()

If (nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_INSERT)
	If RS9->( ColumnPos( "RS9_CAR")) > 0 .And. RS9->( ColumnPos( "RS9_DTCAR")) > 0 
		If !Empty(oModelRS9:GetValue('RS9_CAR')) .And. Empty(oModelRS9:GetValue('RS9_DTCAR'))
			Help( " ", 1, OemToAnsi(STR0025),, OemToAnsi(STR0028), 1, 0 )	//ATENCAO"###"и necessАrio o preenchimento do campo Dt.Ing.Car (RS9_DTCAR), quando o campo CСd Carreira (RS9_CAR) estiver preenchido."	
			lRetorno := .F.
		Endif
	Endif
	
	If lRetorno .And. RS9->( ColumnPos( "RS9_PROC")) > 0 .And. RS9->( ColumnPos( "RS9_PROES")) > 0
		If Empty(oModelRS9:GetValue('RS9_PROC')) .And. oModelRS9:GetValue('RS9_PROES') == "2"
			Help( " ", 1, OemToAnsi(STR0025),, OemToAnsi(STR0029), 1, 0 )	//ATENCAO"###"и necessАrio o preenchimento do campo Processo (RS9_PROC), quando o campo Indic Provim (RS9_PROES) for preenchido com '2'."	
			lRetorno := .F.
		Endif
	Endif

	If lRetorno .And. RS9->( ColumnPos( "RS9_PROES")) > 0
		If oModelRS9:GetValue('RS9_PROES') == "3"
			Help( " ", 1, OemToAnsi(STR0025),, OemToAnsi(STR0033), 1, 0 )	//ATENCAO"###"OpГЦo invАlida a partir do leiaute 2.4 do eSocial."	
			lRetorno := .F.
		Endif
	Endif
Endif


Return lRetorno

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё Gp931Com   	ЁAutorЁ  Marcos Coutinho.  Ё Data Ё05/12/2017Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддаддддддддддЁ
ЁDescri┤└o ЁCommit do Model Trabalhadores Agentes Publicos              Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
ЁSintaxe   ЁGp931Com(oModel)                                            Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGPEA931 - Verifica o valor do parametro MV_RHTAF e se neces_Ё
Ё          Ёsario realiza a integraГЦo com o TAF                        Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
Ё Retorno  ЁBoolean                                                     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
ЁParametrosЁO Model para "commit" dos dados                             Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function Gp931Com(oModel)
Local aArea	:= GetArea()
Local lRet		:= .F.
Local cStatus	:= ""
Local cCPF		:= ""
Local cCateg	:= ""
Local aTpAlt	:= {.F., .F., .F., .F.}
Local lTpAge	:= .F.
Local oMdlRS9	:= oModel:GetModel("RS9MASTER")
Local aErros	:= {}
Local nOpc		:= oModel:GetOperation()

cCPF	:= SRA->RA_CIC
cCateg	:= SRA->RA_CATEFD 

Iif( FindFunction( 'fVersEsoc' ), fVersEsoc("S2200", .F., /*@aRetGPE*/, /*@aRetTAF*/, @cVersEnvio,@cVersGPE), cVersEnvio := "2.2" )

//--------------------------------
//| Verifica se existe integraГЦo
//--------------------------------
If lIntTAF .AND. FunName() != "GPEM035"
	If cCateg $ cTrabAgPubl

		cStatus := TAFGetStat( "S-2200", AllTrim(SRA->RA_CIC) + ";" + ALLTRIM(SRA->RA_CODUNIC) )
		cCPF := AllTrim(SRA->RA_CIC) + ";" + ALLTRIM(SRA->RA_CODUNIC)
		
		//VerificaГЦo de qual o tipo de alteraГЦo foi realizada - RS9
		fVerAltAge(@lTpAge, oMdlRS9)
		
		//VerificaГЦo de qual o tipo de alteraГЦo foi realizada - SRA 
		lRet := fVerTpAlt(@aTpAlt,lRet,lTpAge)
		
		If lRet
			//Carregando valores na memСria
			RegToMemory("SRA")
			
			//---------------------------------------
			//| Verifica existencia ou Status <> "4"
			//| Se status <> "4" ou nЦo existir, cria reg
			//--------------------------------------------
			If ( aTpAlt[1] .OR. aTpAlt[2] )
				lRet := fIntAdmiss("SRA",/*lAltCad*/,nOpc,"S2200",/*cTFilial*/,/*aDep*/,/*cCodUnico*/,/*oModel*/, "ADM", @aErros, cVersEnvio,/*oMdlRFZ*/,/*aFilial*/,oMdlRS9)
			Else
				//-----------------------------------------
				//| Registro Status == "4" e tem alteraГЦo
				//| Verifica se foi alteraГЦo cadastral ou contratual
				//| Faz uma analise dentro da SRA (Cad/Con) e RFS (Con)
				//------------------------------------------------------
				If aTpAlt[3]
					lRet := fIntAdmiss("SRA",,4,"S2205",,,)
				EndIf	
				
				If aTpAlt[4]
					lRet := fInt2206("SRA", /*lAltCad*/, nOpc,"S2206",/*cTFilial*/,/*dtEf*/,/*cTurno*/,/*cRegra*/,/*cSeqT*/,/*oModel*/, cVersEnvio,oMdlRS9) 
				EndIf
			Endif

			If lRet
				FWFormCommit(oModel)	
				
				//Envia mensagem de integraГЦo
				If aTpAlt[1] .OR. aTpAlt[2] .OR. aTpAlt[3] .OR. aTpAlt[4]
				  	IF FindFunction("fEFDMsg")
						fEFDMsg()
					EndIf
				Endif
			EndIf
			
		Endif
	Endif
Else
	//Se nЦo tiver integraГЦo com o TAF, Salva registro diretamente
	FWFormCommit(oModel)
	lRet := .T.	
Endif

RestArea(aArea)
Return lRet

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFuncao    Ё fVerAltAge   	ЁAutorЁ  Marcos Coutinho   Ё Data Ё06/12/2017Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддаддддддддддЁ
ЁDescricao ЁRealizar a verificacao das alteracoes do Agente Publico     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
ЁSintaxe   ЁfVerAltAge( lTpAge )          						         	Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
Ё Uso      ЁGPEA931 - Verifica se houve alguma alteraГЦo no registro    Ё
Ё          Ёcorrente do agente publico                                  Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
Ё Retorno  ЁBoolean													            	Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддЁ
ЁParametrosЁ Uma variavel lСgica base para retorno             			Ё
юддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function fVerAltAge( lTpAge, oMdl )
Local aCpos := {"RS9_SEG", "RS9_CAR", "RS9_DTCAR"}
Local nI := 0
Local cTrabAgePub := fCatTrabEFD("AGE")
Default lTpAge := .F.

If cPaisLoc == "BRA" 
	If SRA->RA_CATEFD $ cTrabAgePub
		For nI := 1 To Len(aCpos)
			If &('RS9->' + aCpos[nI]) <> oMdl:GetValue(aCpos[nI])
				lTpAge := .T.	 
			Endif
		neXT nI				
	EndIf				 
EndIf
Return