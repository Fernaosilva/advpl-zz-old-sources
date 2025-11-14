#INCLUDE "PONA430.CH"
#INCLUDE "PROTHEUS.CH"

Static lPort1510 	:= Port1510() 	//Verifica se Portaria 1510/2009 esta em vigor.
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PONA430  Ё Autor Ё Leandro Drumond       Ё Data Ё 28/10/09 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Cadastro de Motivos para Desconsideracao                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PONA430()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico 												  Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.             Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё FNC  Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁLeandro Dr. Ё15.12.09Ё 29661ЁAjuste na funcao GeraRFD para setar indiceЁ╠╠
╠╠Ё            Ё        Ё      Ёcorreto antes do seek.                    Ё╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function PONA430

Local aArea			:= GetArea()

Private cCadastro := OemToAnsi( STR0009 ) // "Cadastro de Motivos"

//Verifica se Portaria esta ativada e se base esta OK
If !lPort1510 .or. !fVerBasePort()
	Return
EndIf

//--Inclui registros padroes na RFD
GeraRFD()

//Ajuste de dicionario
AjusteSX3()

/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё So Executa se os Modos de Acesso dos Arquivos Relacionados esЁ
Ё tiverm OK.											  	   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
IF ValidArqPon()

	Private aRotina := MenuDef()
	
	/*
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Endereca a funcao de BROWSE                                  Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	dbSelectArea ( "RFD" )
	dbGoTop()
	mBrowse( 6 , 1 , 22 ,75 , "RFD")
	
EndIF
	
RestArea( aArea )

Return( NIL )

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁPona430Inc		ЁAutorЁLeandro Drumond    Ё Data Ё28/10/2009Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁChamada a AxInclui com Validacao no TudoOk                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONA430                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁNIL															Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function Pona430Inc( cAlias , nReg , nOpcx )
Return( AxInclui( cAlias , nReg , nOpcx , NIL , NIL , NIL , "Pona430TudOk()" ) )

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁPona430Alt		ЁAutorЁLeandro Drumond    Ё Data Ё28/10/2009Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁChamada a AxAltera com Validacao no TudoOk                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONA430                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁNIL															Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function Pona430Alt( cAlias , nReg , nOpcx )

Local aAlter := NIL

If RFD->RFD_SISTEM == '1'
	aAlter := {"RFD_DESC"}
EndIf

Return( AxAltera( cAlias , nReg , nOpcx , NIL , aAlter , NIL , NIL , NIL ) ) 

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁPona430Del		ЁAutorЁLeandro Drumond    Ё Data Ё06/11/2009Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁChamada a AxDeleta com Validacao no TudoOk                  Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONA430                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁNIL															Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function Pona430Del( cAlias , nReg , nOpcx )

IF RFD->RFD_SISTEM == '1'
	MsgAlert( STR0010 , STR0011 ) //"Registros de uso exclusivo do sistema nЦo podem ser deletados." # "AtenГЦo"
	Return(.F.)
EndIf

Return( AxDeleta( cAlias , nReg , nOpcx  ) )

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁPona430TudOk	ЁAutorЁLeandro Drumond    Ё Data Ё28/10/2009Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁValida o Conteudo da Enchoice                               Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONA430                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁNIL															Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Function Pona430TudOk()

Local lTudoOk	:= .T.

Return( lTudoOk )

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё GeraRFD  Ё Autor Ё Leandro Drumond       Ё Data Ё 04/11/09 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Funcao de processamento da gravacao do RFD                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Processamento do Compatibilizador                          Ё╠╠
╠╠юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function GeraRFD()

Local aRFD   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Preencha a matriz aRCB com os relacionamentos a serem criados. Utilize a mesma ordem indicada na  Ё
//Ё matriz aEstrut                                                             		                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				
If (cPaisLoc == "BRA")

	aEstrut := {"RFD_FILIAL","RFD_CODIGO","RFD_APLIC","RFD_TIPO","RFD_DESC","RFD_SISTEM"}
	
	Aadd(aRFD,{xFilial("RFD"),"01","1","1","INCLUSAO MANUAL"	,"1"})
	Aadd(aRFD,{xFilial("RFD"),"02","1","2","EXCLUSAO MANUAL"	,"1"})
	Aadd(aRFD,{xFilial("RFD"),"03","1","3","REJEICAO AUTOMATICA","1"})
	Aadd(aRFD,{xFilial("RFD"),"04","1","4","INCLUSAO AUTOMATICA","1"})

	dbSelectArea("RFD")
	RFD->( dbSetOrder( RetOrdem( "RFD" , "RFD_FILIAL+RFD_CODIGO+RFD_APLIC+RFD_TIPO" ) ) )

	For i:= 1 To Len(aRFD)
		If !Empty(aRFD[i][2])
			If !RFD->( dbSeek(aRFD[i,1]+aRFD[i,2]+aRFD[i,3]+aRFD[i,4] ) )
				RecLock("RFD",.T.)
				
				For j:=1 To Len(aRFD[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aRFD[i,j])
					EndIf
				Next j
				
				MsUnLock("RFD")
				dbCommit()
			EndIf
		EndIf
	Next i

EndIf

Return(Nil)

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё MenuDef		ЁAutorЁ  Leandro Drumond  Ё Data Ё28/10/2009Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁIsola opcoes de menu para que as opcoes da rotina possam    Ё
Ё          Ёser lidas pelas bibliotecas Framework da Versao 9.12 .      Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONA430                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

Static Function MenuDef()
 
 Local aRotina := {;
							{ STR0004	, "PesqBrw"			, 0 , 1, ,.F. } ,; // "Pesquisar"
	                    	{ STR0005	, "AxVisual"		, 0 , 2 } ,; // "Visualizar"  
	                    	{ STR0006	, "Pona430Inc"		, 0 , 3 } ,; // "Incluir" 
	                     	{ STR0007	, "Pona430Alt"		, 0 , 4 } ,; // "Alterar"     
	                     	{ STR0008	, "Pona430Del"		, 0 , 5 }  ; // "Excluir"
	                    }  
	                    
Return aRotina

/*
зддддддддддбддддддддддддддддбдддддбдддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    Ё AjusteSX3		ЁAutorЁ  Igor Franzoi	  Ё Data Ё01/06/2010Ё
цддддддддддеддддддддддддддддадддддадддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁAjuste os campos do SX3										Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё< Vide Parametros Formais >									Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONA430                                                     Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Retorno  ЁaRotina														Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ< Vide Parametros Formais >									Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function AjusteSX3()

Local aArea := GetArea()

Local i      	:= 0
Local j      	:= 0

Local aSX3Cpos	:= {}
Local aSX3Estr	:= {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}

dbSelectArea("SX3")
dbSetOrder(2)

aAdd(aSX3Cpos,{"RFD","01","RFD_FILIAL" ,"C",FWGETTAMFILIAL,0,"Filial"     ,"Filial"     ,"Filial"     ,"Filial"                  ,"Filial"                  ,"Filial"                  ,"@!",""			 ,"───────────────",""   ,"",1,"──","","","","N","A","R","","","","","","","","","","","S","",""})
aAdd(aSX3Cpos,{"RFD","02","RFD_CODIGO" ,"C",2             ,0,"Motivo"     ,"Motivo"     ,"Motivo"     ,"CСdigo do Motivo"        ,"CСdigo do Motivo"        ,"CСdigo do Motivo"        ,"@!",'NaoVazio() .and. ExistChav("RFD") .and. FreeForUse("RFD",xFilial("RFD")+M->RFD_CODIGO)',"──────────────═",""  	      ,"",1,"иг","","","","S","A","R","","","","","","","","","","","S","",""})
aAdd(aSX3Cpos,{"RFD","03","RFD_APLIC"  ,"C",1             ,0,"AplicaГЦo"  ,"AplicaГЦo"  ,"AplicaГЦo"  ,"AplicaГЦo do Motivo"     ,"AplicaГЦo do Motivo"     ,"AplicaГЦo do Motivo"     ,"@!",""			 ,"──────────────═",""   ,"",1,"иг","","","","S","A","R","","","1=MarcaГУes","1=MarcaГУes","1=MarcaГУes","","","","","","S","",""})
aAdd(aSX3Cpos,{"RFD","04","RFD_TIPO"   ,"C",1             ,0,"Tipo"       ,"Tipo"       ,"Tipo"       ,"Tipo do Motivo"          ,"Tipo do Motivo"          ,"Tipo do Motivo"          ,"@!",""			 ,"──────────────═",""   ,"",1,"иг","","","","S","A","R","","","1=InclusЦo;2=RejeiГЦo;3=RejeГЦo automАtica;4=InclusЦo automАtica","1=InclusЦo;2=RejeiГЦo;3=RejeГЦo automАtica;4=InclusЦo automАtica","1=InclusЦo;2=RejeiГЦo;3=RejeГЦo automАtica;4=InclusЦo automАtica","","","","","","S","",""})
aAdd(aSX3Cpos,{"RFD","05","RFD_DESC"   ,"C",100           ,0,"DescriГЦo"  ,"Descricao"  ,"Descricao"  ,"DescriГЦo do Motivo"     ,"Descricao do Motivo"     ,"Descricao do Motivo"     ,"@!","NaoVazio()","──────────────═",""   ,"",1,"Ъг","","","","S","A","R","","","","","","","","","","","S","",""})
aAdd(aSX3Cpos,{"RFD","06","RFD_SISTEM" ,"C",1             ,0,"Uso"        ,"Uso"        ,"Uso"        ,"Uso do Motivo"           ,"Uso do Motivo"           ,"Uso do Motivo"           ,"@!",""			 ,"──────────────═",""   ,"",1,"иг","","","","S","A","R","","","1=Uso pelo Sistema;2=Uso Livre","1=Uso pelo Sistema;2=Uso Livre","1=Uso pelo Sistema;2=Uso Livre","","","","","","S","",""})

For i:= 1 To Len(aSX3Cpos)
	If !Empty(aSX3Cpos[i][1])
		If !dbSeek(aSX3Cpos[i,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		Endif
		For j:=1 To Len(aSX3Cpos[i])
			If FieldPos(aSX3Estr[j])>0
				FieldPut(FieldPos(aSX3Estr[j]),aSX3Cpos[i,j])
			EndIf
		Next j
		MsUnLock("SX3")
		dbCommit()

	EndIf
Next i

RestArea(aArea)
					
Return (NIL)					