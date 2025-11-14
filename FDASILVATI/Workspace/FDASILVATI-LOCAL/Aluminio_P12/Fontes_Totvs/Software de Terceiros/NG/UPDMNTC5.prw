#Include 'Protheus.ch'
#Include "UPDMNTCH.ch"

#Define UPDVERSAO 2

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC5()

Programa(s) : UPDMNTC5 – Criação do campo TT8_TIPO.
Tabela(s)	: TT8 - Tabela De Tanque do Bem.
Definição	: Criar o campo Tipo de Produto.

@author Rodrigo Luan Backes
@since 01/06/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTC5()

	Local cModulo := "MNT"
	Local nVersao := UPDVERSAO
	Local bPrepar := {|| UPDMNTC5INI()}
	Local bFinish := {|| UPDMNTC5FIM()}
	Local bVerEmp := {|| UPDMNTC5VER()}

	NGCRIAUPD(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC5INI
Função que carrega as variáveis para alteração do dicionario.

@author Rodrigo Luan Backes
@since 01/06/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC5INI()

	nTamSB1 := TamSX3('B1_COD')[1]

	aHelp     := {}
	aSX2      := {{"TT8"}}
	aSX3      := {}
	aSX3Alter := {}
	aSX7      := {}
	aSXB      := {}


	/*---------------------------------------------------------------------
	PREPARANDO SX2
	---------------------------------------------------------------------*/
	aAdd(aSX2,{'TT8',Nil,,,,,'TT8_FILIAL+TT8_CODBEM+TT8_CODCOM+TT8_TPCONT+TT8_TIPO'})

	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_VALID"  ,"MNT080TT8V()"})
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_GRPSXG" ,"030"})
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_TAMANHO",nTamSB1})
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_F3"     ,"TQMTZZ"})
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_TITULO" ,STR0512}) //"Produto"
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_TITSPA" ,STR0512})
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_TITENG" ,STR0512})
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_DESCRIC",STR0619}) //"Código do Produto"
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_DESCSPA",STR0619})
	aAdd(aSx3Alter,{"TT8","TT8_CODCOM","X3_DESCENG",STR0619})

	aAdd(aSx3Alter,{"TT8","TT8_NOMCOM","X3_RELACAO","MNT080TT8G(2)"})

	aAdd(aSX3,{"TT8",Nil,"TT8_TIPO","C",1,0,;			//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0010,STR0010,STR0010,;				//"Tipo"
				STR0613,STR0613,STR0613,;				//"Tipo de Produto"
				"@!",;									//Picture
				"Pertence('12') .And. MNT080TT8T()",;	//Valid
				X3_EMUSO_USADO,;						//Usado
				"",;									//Relacao
				"",1,X3_OBRIGAT_RESERV,"","N",;			//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;		//Propri,Browse,Visual,Context,Obrigat
				"",;									//VldUser
				STR0615,STR0615,STR0615,;				//Box Port.,Box Esp.,Box Ing.
				"","","","","",;						//PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "})					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aHelp,{"TT8_TIPO",STR0614+STR0615,Nil,Nil})	//"Tipo do Produto. Informe: "##"1=Combustível;2=Aditivo/Lubrificante"

	/*---------------------------------------------------------------------
	PREPARANDO SX7
	---------------------------------------------------------------------*/
	aAdd(aSX7Alter,{"TT8_CODCOM", "001", "X7_REGRA", "MNT080TT8G(1)"})
	aAdd(aSX7Alter,{"TT8_CODCOM", "001", "X7_CHAVE", "xFilial('TQM')+AllTrim(M->TT8_CODCOM)"})

	/*---------------------------------------------------------------------
	PREPARANDO SXB
	---------------------------------------------------------------------*/
	aAdd(aSXB,{"TQMTZZ","1","01","RE","Combustível/Aditivo" ,"Combustível/Aditivo" ,"Combustível/Aditivo" ,"TQM"})
	aAdd(aSXB,{"TQMTZZ","2","01","01",""                    ,""                    ,""                    ,"MNT080TT8()"})
	aAdd(aSXB,{"TQMTZZ","5","01",""  ,""                    ,""                    ,""                    ,"MNT080TT8R()"})

	/*---------------------------------------------------------------------
	PREPARANDO SIX
	---------------------------------------------------------------------*/
	aAdd(aSix,{"TT8","1","TT8_FILIAL+TT8_CODBEM+TT8_CODCOM+TT8_TPCONT+TT8_TIPO",STR0618,STR0618,STR0618,"S","S"}) //"Bem + Combustivel + Tip.Contador + Tipo "
	aAdd(aSix,{"TT8","2","TT8_FILIAL+TT8_CODBEM+TT8_TIPO+TT8_CODCOM"           ,STR0617,STR0617,STR0617,"S","S"}) //"Bem + Tipo + Combustivel "

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC5VER
Funcao que valida se precisa executar o update.

@author Rodrigo Luan Backes
@since 01/06/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC5VER()

	Local lOkTZZ := NGCADICBASE('TZZ_PRODUT','A','TZZ',.F.)
	Local lOkTT8 := NGCADICBASE('TT8_TPCONT','A','TT8',.F.)

	If IsInCallStack("NGCRIAUPD") .and. !lOkTT8
		NGUpdObserv( STR0620 , .F. ) //"Antes deste update ser aplicado, deverá ser executado o UPDMNT02. Para mais informações consulte o boletim técnico de código SCOCQR."
	EndIf

	If IsInCallStack("NGCRIAUPD") .and. !lOkTZZ
		NGUpdObserv( STR0616 , .F. ) //"Antes deste update ser aplicado, deverá ser executado o UPDMNT97. Para mais informações consulte o boletim técnico de código TQHGCQ."
	EndIf

Return lOkTZZ .And. lOkTT8

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC5FIM
Efetua atualização na base de acordo com alterações efetuadas no início
do update.

@author Rodrigo Luan Backes
@since 01/06/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC5FIM()
	DbSelectArea("TT8")
    DbSetOrder(1)
    DbGoTop()
    While !EoF()
    	If Empty(TT8->TT8_TIPO)
    		RecLock("TT8",.F.)
    		TT8->TT8_TIPO := '1'
    		MsUnlock("TT8")
    	EndIf
    	DbSkip()
    End While

    NGSX3ORDER("TT8_TIPO"  ,"TT8","TT8_CODBEM",,.T.)
    NGSX3ORDER("TT8_CODCOM","TT8","TT8_TIPO"  ,,.T.)
    NGSX3ORDER("TT8_NOMCOM","TT8","TT8_CODCOM",,.T.)
    NGSX3ORDER("TT8_CAPMAX","TT8","TT8_NOMCOM",,.T.)
    NGSX3ORDER("TT8_MEDIA" ,"TT8","TT8_CAPMAX",,.T.)
    NGSX3ORDER("TT8_MEDMIN","TT8","TT8_MEDIA" ,,.T.)
    NGSX3ORDER("TT8_TPCONT","TT8","TT8_MEDMIN",,.T.)

Return
