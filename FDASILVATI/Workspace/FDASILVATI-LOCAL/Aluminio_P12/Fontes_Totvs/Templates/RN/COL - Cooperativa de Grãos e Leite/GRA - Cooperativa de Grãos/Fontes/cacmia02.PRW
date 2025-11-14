#INCLUDE "cacmia02.ch"
#include "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CACMIA02 ³ Autor ³MARCO AURELIO (TRT005) ³ Data ³ 25/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Entrada do Graos para Armazenamento  (Romaneio)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ T_CACMIA02()                             				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³COL_GRA - Template Cooperativa de Graos	 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR   ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Berti ³29/12/05³090360³Consistir PH >0 qdo. for TRIGO    	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ PLANO DE MELHORIA CONTINUA        ³Programa   CACMIA02.PRW ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ITEM PMC  ³ Responsavel              ³ Data                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      01  ³                          ³                                 ³±±
±±³      02  ³ Ricardo Berti            ³ 03/02/06                        ³±±
±±³      03  ³                          ³                                 ³±±
±±³      04  ³ Ricardo Berti            ³ 03/02/06                        ³±±
±±³      05  ³                          ³                                 ³±±
±±³      06  ³                          ³                                 ³±±
±±³      07  ³                          ³                                 ³±±
±±³      08  ³ Ricardo Berti            ³ 01/02/06                        ³±±
±±³      09  ³                          ³                                 ³±±
±±³      10  ³ Ricardo Berti            ³ 01/02/06                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CACMIA02()

Local cPerg      := "CACA02"
Local aAreaAtu   := GetArea()
Local aCampos    := {}
Local aCores :=	{{ "LBT_STATUS$'CF,EA,RM,EN'.And.LBT_PESO2==0", 'BR_MARROM'	},; //Rom.Entrada aguardando 2a.pesagem
				 { "LBT_STATUS$'DA,DF,RS'.And.LBT_PESO2==0", 'BR_LARANJA'},;  //Rom.Saida aguardando 2a.pesagem
				 { "LBT_STATUS=='EA'", 'BR_PRETO'	},; //ESTOQUE ANTERIOR
				 { "LBT_STATUS=='RM'", 'BR_CINZA'	},; //Romaneio de Entrada
				 { "LBT_STATUS=='EN'", 'ENABLE'		},; //Entrada com nota Cacretupi
				 { "LBT_STATUS=='CF'", 'BR_BRANCO'	},; //Compra a Fixar            
				 { "LBT_STATUS=='DA'", 'BR_AZUL'	},; //Devolução de Armazenamento
				 { "LBT_STATUS=='DF'", 'BR_AMARELO'	},; //Devolução para Fixar - Para cooperativa comprar
				 { "LBT_STATUS=='RS'", 'BR_VERMELHO'}}  //Romaneio de Saida
Local lRet := .T.

Private nReg, nOpc
Private cCadastro 
Private cDelFunc   := ".T."
Private cString    := "LBT"
Private bFiltraBrw := {}
Private aIndex     := {}
Private cFiltro    := ""
Private lVenda     := .F.
Private oBrowse
Private aRotina  :=	{{OemToAnsi(STR0001)	,"AxPesqui"		,0,1	},; //"Pesquisar"
					 {OemToAnsi(STR0002)	,"AxVisual"	 	,0,2	},; //"Visualizar"
					 {OemToAnsi(STR0003)	,"T_CacA02Inc" 	,0,3	},; //"Incluir"
					 {OemToAnsi(STR0004)	,"T_CacA02Alt"	,0,4	},; //"Alterar"
				     {OemToAnsi(STR0005)	,"T_CacA02Exc"	,0,5	},; //VALIDAR EXCLUSÃO DE ENTRADA COM NOTA DE ENTRADA //"Excluir"
					 {OemToAnsi(STR0006)	,"T_CacA02Rom"	,5,2	},; //"Imprimir Romaneio"
					 {OemToAnsi(STR0007)    ,"T_CacA02Leg" 	,0,5,2}}	//"Legenda"

ChkTemplate("COL")

AjustaSX3()
AjustaHelp()

// Determina se eh Romaneio de Entrada ou Saida
CriaSX1(cPerg)
lRet := Pergunte(cPerg,.T.)

If lRet

	cCadastro := OemToAnsi(If(MV_PAR01==1,STR0008,STR0009)+" - "+STR0023 ) //"Entrada de Grãos"###"Saída de Grãos" ### Romaneio
	
	SetKey(VK_F12, {|| Pergunte(cPerg,.T.), CAC02AtBr(@aCampos) })
	
	CAC02AtBr(@aCampos)
/*	// Com base na operacao determina os campos que serao exibidos no browse
	aCampos := PCposBrw()
	
	cFiltro	:= "(LBT_FILIAL == '"+xFilial("LBT")+"') .And. "
	// Status Referentes a Entradas
	If MV_PAR01 == 1
		cFiltro += "(LBT_STATUS == 'CF' .Or. LBT_STATUS == 'EA' .Or. LBT_STATUS == 'RM' .Or. LBT_STATUS == 'EN')"
	Else   
		cFiltro += "(LBT_STATUS == 'DA' .Or. LBT_STATUS == 'DF' .Or. LBT_STATUS == 'RS') .And. "
		If lVenda
			cFiltro += "(LBT_CLIENT <> '"+Space( TamSX3("LBT_CLIENT")[1] )+"')"
		Else                                                                    
			cFiltro += "(LBT_FORNEC <> '"+Space( TamSX3("LBT_FORNEC")[1] )+"')"
		EndIf
	EndIf
	If ExistBlock("CACM2FIL")
		cFiltro += " .And. "+ExecBlock("CACM2FIL",.F.,.F.,{mv_par01,cFiltro})
	EndIf
	
	bFiltraBrw	:= { || FilBrowse( "LBT", @aIndex, @cFiltro ) }
	Eval( bFiltraBrw )
*/
	mBrowse(6, 1,22,75,cString,aCampos,,,,2,aCores,,,2) //,,"aCores configura a partir do LBT->LBT_STATUS"  
	EndFilBrw("LBT",aIndex)
	
	SetKey(VK_F12,Nil)

EndIf
RestArea(aAreaAtu)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CacA02Inc ³Autor  ³MARCO AURELIO (TRT005) ³ Data ³ 25/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chama Inclusão de Entrada de Grao e Impressão do Comprovante³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ T_CacA02Inc(ExpC1,ExpN1,ExpN2)            				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                    ³±±
±±³          ³ ExpN1 = Numero do registro                                  ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CacA02Inc(cString,nReg,nOpc)

Local aCposEnc	:= PCposEnc()
//1 original:Local nOpca    := AxInclui(cString,nReg,nOpc,aCposEnc,,,"T_Ca02VldRom()")
//2 Local nOpca    := AxInclui(cString,nReg,nOpc,,,aCposEnc,"T_Ca02VldRom(nOpc)")
Local nOpca    := AxInclui(cString,nReg,nOpc,aCposEnc,,aCposEnc,"T_Ca02VldRom(nOpc)")
Local cPrinter := GetMV("MV_IMPROMA" ,, "" )
Local nX	   := 0

If __lSX8 
	If nOpca == 1
		// Confirma o numero de romaneio obtido atraves do SXE ou do HardLock
		ConfirmSX8()               
	Else
		// Cancela o numero de romaneio obtido atraves do SXE ou do HardLock
		RollBackSx8()
	EndIf
EndIf

If !Empty(LBT->LBT_PESO2) .And. nOpca == 1

	// Grava KIT (cobraveis em NFE distintas)
	dbSelectArea("LKT")
	For nX := 1 To LBT->LBT_TOTKIT
		RecLock("LKT", .T.)
		LKT_FILIAL	:= xFilial('LKT')
		LKT_ROMANE	:= LBT->LBT_ROMANE
		LKT_FORNEC	:= LBT->LBT_FORNEC
		LKT_LOJA	:= LBT->LBT_LOJA
		LKT_PRODUT	:= LBT->LBT_PRODUT
		LKT_ITEM	:= STRZERO(nX,TamSX3("LKT_ITEM")[1])
		LKT_QKITAC	:= 1
		LKT_QKITPG	:= 0
		MsUnlock()
	Next	            
	
	// Executa recibo de Romaneio
	If !Empty( cPrinter ) .And. Existblock( cPrinter )
        //+--------------------------------------------------------------+
        //¦ Faz a chamada do relatorio de usuario                        ¦
        //+--------------------------------------------------------------+
        ExecBlock( cPrinter, .F., .F., { nReg, nOpc } )
	Else
		T_CACMIR02()   
	Endif
	Pergunte("CACA02",.F.)
Endif

// Atualiza o Browse
Eval( bFiltraBrw )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CacA02Exc ³Autor  ³Marcos Dias            ³ Data ³ 13/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao do Romaneio de Entrada de Graos/Sementes.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ T_CacA02Exc(ExpC1,ExpN1,ExpN2)            				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                    ³±±
±±³          ³ ExpN1 = Numero do registro                                  ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CacA02Exc(cAlias,nReg,nOpc)

Local aAreaLEW := {}
Local aAreaAtu := GetArea() 
Local aCposEnc := PCposEnc()

dbSelectArea("LEW") 
aAreaLEW := GetArea()
dbSetOrder(2)
If dbSeek(xFilial("LEW")+LBT->LBT_ROMANE)
	If !Empty(LEW_DOC)
		ApMsgInfo(OemToAnsi(STR0010+Iif(MV_PAR01==1,STR0011,STR0012)+STR0013),OemToAnsi(STR0014)) //"Romaneio com Nota Fiscal de "###"Entrada"###"Saída"###". Para excluir o Romaneio, exclua a NF."###"ATENCAO!"
	ElseIf !Empty(LEW_NUM) 
		ApMsgInfo(OemToAnsi(STR0015),OemToAnsi(STR0014))		 //"Romaneio com Pedido de Venda. Para excluir o Romaneio, exclua o Pedido."###"ATENCAO!"
	EndIf
Else     
	// Executa a exclusão do romaneio selecionado pelo usuario
	AxDeleta(cAlias,nReg,nOpc,"CA02DEL",aCposEnc)
	
	// Atualiza o Browse
	Eval( bFiltraBrw )
EndIf

RestArea(aAreaLEW)
                  
// Restaura area original
RestArea(aAreaAtu)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Ca02Del  ³Autor  ³Ricardo Berti          ³ Data ³ 04/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina p/atualizar Sd.KIT do Produtor(LKT) na Exclusao 	  ³±±
±±³          ³ do Romaneio                                      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca02Del()	                                      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ COL_GRA Template Cooperativa de Graos                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CA02Del()

Local cQuery := ""
Local lCA02Del := .T.
Local aAreaAtu := {}

If LBT->LBT_TOTKIT > 0 
	aAreaAtu := GetArea()

	cQuery := "SELECT "
	cQuery += "LKT_ROMANE,LKT_QKITAC,LKT_QKITPG,LKT_FORNEC,LKT_LOJA,LKT_PRODUT "
	cQuery += " FROM "
	cQuery += " "+RetSqlName("LKT")+" LKT "
	cQuery += " WHERE "
	cQuery += "(LKT_FILIAL = '"+xFilial("LKT")+"') AND "
	cQuery += "(LKT_FORNEC = '"+LBT->LBT_FORNEC+"') AND "
	cQuery += "(LKT_LOJA   = '"+LBT->LBT_LOJA  +"') AND "
	cQuery += "(LKT_ROMANE = '"+LBT->LBT_ROMANE+"') AND "
	cQuery += "(LKT_PRODUT = '"+LBT->LBT_PRODUT+"') AND "
	cQuery += "(LKT_QKITPG > 0 ) AND "
	cQuery += " LKT.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'KIT', .T., .T.) //"Seleccionado registros"
	TCSetField("KIT", "LKT_QKITAC"	, "N", TamSX3("LKT_QKITAC"	)[1], TamSX3("LKT_QKITAC")	[2])
	TCSetField("KIT", "LKT_QKITPG"	, "N", TamSX3("LKT_QKITPG"	)[1], TamSX3("LKT_QKITPG")	[2])

	dbGoTop()
	If !Eof()
		ApMsgInfo(OemToAnsi("Existe(m) KITS pago(s) para o romaneio. Exclusão inválida"), OemToAnsi(STR0014)) // ###"ATENCAO!"
		lCA02Del := .F.
	Else
		dbSelectArea("LKT") 
		dbSetOrder(2)
		dbSeek(xFilial("LKT")+LBT->LBT_FORNEC+LBT->LBT_LOJA+LBT->LBT_ROMANE)
		Do While !Eof() .And. LKT->LKT_FORNEC == LBT->LBT_FORNEC .And.;
		   LKT->LKT_LOJA == LBT->LBT_LOJA .And. LKT->LKT_ROMANE == LBT->LBT_ROMANE
			If LKT_PRODUT == LBT->LBT_PRODUT
				RecLock("LKT",.F.)
				dbDelete()
				MsUnLock()
			EndIf
			dbSkip()
		EndDo
		dbSetOrder(1)
	EndIf
EndIf
If !Empty(aAreaAtu)
	RestArea(aAreaAtu)
EndIf

Return(lCA02Del) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CacA02Leg³Autor  ³MARCO AURELIO (TRT005) ³ Data ³ 25/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra a Legenda do Browse                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ T_CacA02Leg()          		           				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CacA02Leg()

BrwLegenda(OemToAnsi(STR0008),OemToAnsi(STR0017),{; //"Entrada de Graos"###"Status"
	{"BR_PRETO"	 	, OemToAnsi("EA-"+OemToAnsi(STR0042) )},; //"Estoque Anterior"
	{"BR_CINZA"	 	, OemToAnsi("RM-"+OemToAnsi(STR0043) )},; //"Romaneio de Entrada"
	{"ENABLE"	 	, OemToAnsi("EN-"+OemToAnsi(STR0044) )},; //"Entrada Armazenamento"
	{"BR_BRANCO" 	, OemToAnsi("CF-"+OemToAnsi(STR0046) )},; //"Compra a Fixar"
	{"BR_MARROM"	, "    -"+OemToAnsi("Rom.Entrada aguardando 2a.pesagem") },; //"Rom.Entrada aguardando 2a.pesagem"
	{"BR_AZUL"	 	, OemToAnsi("DA-"+OemToAnsi(STR0045) )},; //"Devolucao Armazenamento"
	{"BR_AMARELO"	, OemToAnsi("DF-"+OemToAnsi(STR0047) )},; //"Devolucao para Fixar"
	{"BR_VERMELHO"	, OemToAnsi("RS-"+OemToAnsi(STR0016) )},; //"Romaneio de Saida"
	{"BR_LARANJA"	, "    -"+OemToAnsi("Rom.Saída aguardando 2a.pesagem") }}) //"Rom.Saída aguardando 2a.pesagem"

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GetTransp ³Autor  ³Microsiga              ³ Data ³ 10/12/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega dados da transportadora no romaneio de entrada      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ T_GetTransp()				            				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. / .F.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function GetTransp()

LOCAL aArea  := GetArea()
LOCAL lAchou := .F.

DbSelectArea("SA4")
DbSetOrder(1)
lAchou := DbSeek(xFilial("SA4")+M->LBT_CODTRA)
If lAchou
	M->LBT_TRANSP	:= SA4->A4_NOME
	M->LBT_PLACA	:= SA4->A4_PLACA
	M->LBT_CIDADE	:= SA4->A4_MUN
	M->LBT_ESTADO	:= SA4->A4_EST
EndIf

RestArea(aArea)

Return(lAchou)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CacA02Alt ³Autor  ³Julio Cesar            ³ Data ³ 09/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chama Alteracao de Entrada de Grao e emissao do Comprovante ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CacA02Alt(ExpC1,ExpN1,ExpN2)            				       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                    ³±±
±±³          ³ ExpN1 = Numero do registro                                  ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CacA02Alt(cAlias,nReg,nOpc)

Local aAreaAtu := GetArea() 
Local aCposEnc := PCposEnc()
Local nOpca    := AxAltera(cString,nReg,nOpc,aCposEnc,,,"T_Ca02VldRom(nOpc)")
Local cPrinter := GetMV("MV_IMPROMA" ,, "" )

If !Empty(LBT->LBT_PESO2) .And. nOpca == 1
	// Executa recibo de Romaneio
	If !Empty( cPrinter ) .And. Existblock( cPrinter )
        //+--------------------------------------------------------------+
        //¦ Faz a chamada do relatorio de usuario                        ¦
        //+--------------------------------------------------------------+
        ExecBlock( cPrinter, .F., .F., { cAlias, nReg, nOpc } )
	Else
		T_CACMIR02()   
	Endif	
	Pergunte("CACA02",.F.)
Endif

// Restaura area orginal
RestArea(aAreaAtu)

// Atualiza o Browse
Eval( bFiltraBrw )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Ca02VldRom³Autor  ³Julio Cesar            ³ Data ³ 09/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa a validacao dos dados obrigatorios do Romaneio      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ T_Ca02VldRom(ExpN1)                        				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = numero da opcao (1=inclusao, 2=alteracao)		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ .T. / .F.                              					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function Ca02VldRom(nOpc)

Local lRet		:= .T.
Local aAreaAtu  := GetArea()
Local aAreaLBT  := {}
Local cNumRom	:= M->LBT_ROMANE
Local cMay		:= ""
                                           
If (MV_PAR01 == 1) .Or. ( (MV_PAR01 == 2) .And. !lVenda )
	If Empty(M->LBT_FORNEC)
	   	MsgAlert(OemToAnsi(STR0048)) // "Informe o código do fornecedor."
    	lRet := .F.
   	EndIf
ElseIf Empty(M->LBT_CLIENT)
   	MsgAlert(OemToAnsi(STR0048)) // "Informe o código do cliente."
   	lRet := .F.
EndIf
If !Empty(M->LBT_PESO2)
	If Empty(M->LBT_UMIDAD)
	   	MsgAlert(OemToAnsi(STR0018+; //"Por favor, para que o Romaneio possa ser finalizado, "
   	         STR0019+; //"necessário que seja informado o percentual de umidade do "
  	         STR0020)) //"Grão/Semente"
    	lRet := .F.
   	EndIf
Endif

dbSelectArea("SB1")
dbSetOrder(1)
If dbSeek(xFilial("SB1")+M->LBT_PRODUT)
	If SB1->B1_TRANSGE == "2" .And. ! M->LBT_TPTRAN $ "23"
    	MsgAlert(OemToAnsi('O produto é transgênico, indique no campo "Transgênico" se é DECLARADO ou TESTADO'))
   		lRet := .F.
	ElseIf SB1->B1_TRANSGE == "1" .And. M->LBT_TPTRAN $ "23"
    	MsgAlert(OemToAnsi('O produto nao é transgênico, corrija o campo "Transgênico"'))
   		lRet := .F.
	EndIf
EndIf

If nOpc == 3 // Inclusao
	dbSelectArea("SB1")
	dbSetOrder(1)
	If dbSeek(xFilial("SB1")+M->LBT_PRODUT)
		If SB1->B1_TRIGO == "S" .And. M->LBT_PH <= 0
	    	MsgAlert(OemToAnsi(STR0018+; //"Por favor, para que o Romaneio possa ser finalizado, "
    	         STR0021)) //"informe o PH do trigo."
    		lRet := .F.
  		EndIf
   	EndIf
	
	dbSelectArea("LBT")
	aAreaLBT := GetArea()
	dbSetOrder(6)                                                                         
	cMay := Alltrim(xFilial("LBT"))+cNumRom
	FreeUsedCode()	
	While LBT->(MsSeek(xFilial("LBT")+cNumRom)).Or. !MayIUseCode(cMay)
		ConfirmSx8()                                  
		cNumRom := CriaVar("LBT_ROMANE")
		FreeUsedCode()
		cMay := Alltrim(xFilial("LBT"))+cNumRom
	End         
	If __lSX8 
		// Confirma o numero de romaneio obtido atraves do SXE ou do HardLock
		ConfirmSX8()               
	EndIf
	M->LBT_ROMANE := cNumRom

	RestArea(aAreaLBT)
	RestArea(aAreaAtu)
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CriaSx1  ³ Autor ³Julio Cesar            ³ Data ³ 17/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria grupo de perguntas do Romaneio de Graos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSx1(cPerg)

PutSx1(	cPerg,"01","Romaneio de","Romaneio de","Romaneio de","mv_ch1",; 
		"N",1,0,1,"C","","","","","mv_par01","Entrada","Entrada","Entrada","","Saída","Saída","Saída","","","","","","",; 
		"","","",{},{},{})					

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CAC02AtBr³ Autor ³Julio Cesar            ³ Data ³ 17/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Remonta o Filtro do Browse, de acordo com o Tipo de        ³±±
±±³          ³ Romaneio selecionado pelo usuario.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CAC02AtBr(ExpA1)                   					 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = array com lista dos campos a exibir     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CAC02AtBr(aCampos)
                       
EndFilBrw("LBT",aIndex)

// Com base na operacao determina os campos que serao exibidos no browse
aCampos := PCposBrw()

cFiltro	:= "(LBT_FILIAL == '"+xFilial("LBT")+"') .And. "
// Status Referentes a Entradas
If MV_PAR01 == 1
	cFiltro += "(LBT_STATUS == 'CF' .Or. LBT_STATUS == 'EA' .Or. LBT_STATUS == 'RM' .Or. LBT_STATUS == 'EN')"
Else   
	cFiltro += "(LBT_STATUS == 'DA' .Or. LBT_STATUS == 'DF' .Or. LBT_STATUS == 'RS') .And. "
	If lVenda
		cFiltro += "(LBT_CLIENT <> '"+Space( TamSX3("LBT_CLIENT")[1] )+"')"
	Else                                                                    
		cFiltro += "(LBT_FORNEC <> '"+Space( TamSX3("LBT_FORNEC")[1] )+"')"
	EndIf
EndIf
If ExistBlock("CACM2FIL")
	cFiltro += " .And. "+ExecBlock("CACM2FIL",.F.,.F.,{mv_par01,cFiltro})
EndIf

bFiltraBrw	:= { || FilBrowse( "LBT", @aIndex, @cFiltro ) }
Eval( bFiltraBrw )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PCposEnc ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta lista dos campos a serem exibidos                	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpA1 = PCposEnc()                     					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpA1 = array com lista dos campos a exibir     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCposEnc()

Local aCposEnc := {}

SX3->( dbSetOrder(1) )
SX3->( MsSeek("LBT") )
While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == "LBT"
	If X3USO(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		If !AllTrim(SX3->X3_CAMPO) $ "LBT_FORNEC|LBT_CLIENT|LBT_NFFORN"
			AAdd(aCposEnc, SX3->X3_CAMPO)
		Else 
			If ( (AllTrim(SX3->X3_CAMPO) == "LBT_FORNEC") .And. (MV_PAR01 == 1) ) .Or.;
               ( (AllTrim(SX3->X3_CAMPO) == "LBT_FORNEC") .And. (MV_PAR01 == 2) .And. !lVenda )			
				AAdd(aCposEnc, SX3->X3_CAMPO)
			Else
				If (AllTrim(SX3->X3_CAMPO) == "LBT_CLIENT") .And. (MV_PAR01 == 2) .And. lVenda
					AAdd(aCposEnc, SX3->X3_CAMPO)			 
				Else
					If (AllTrim(SX3->X3_CAMPO) == "LBT_NFFORN") .And. (MV_PAR01 == 1)
						AAdd(aCposEnc, SX3->X3_CAMPO)
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	SX3->( dbSkip() )
End

Return(aCposEnc)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PCposBrw ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Com base na operacao determina os campos que serao exibidos³±±
±±³			 ³ no browse												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpA1 = PCposBrw()                     					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpA1 = array com lista dos campos 		    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCposBrw()

Local aCampos := {}

If MV_PAR01 == 2
	lVenda := MsgYesNo(OemToAnsi(STR0022)) //"Trata-se de uma operação de venda de Grãos/Sementes?"
EndIf 

dbSelectArea("LBT")
dbSetOrder(1)

AAdd(aCampos,{OemToAnsi(STR0023)	,"LBT_ROMANE"}) //"Romaneio"
AAdd(aCampos,{OemToAnsi(STR0024)   ,"LBT_PLACA" }) //"Placa"

If (MV_PAR01 == 1) .Or. ( (MV_PAR01 == 2) .And. !lVenda ) 			
	AAdd(aCampos,{OemToAnsi(STR0025)	,"LBT_FORNEC"}) //"Codigo"
	AAdd(aCampos,{OemToAnsi(STR0026)	,{|| POSICIONE("SA2",1,xFilial("SA2")+LBT->LBT_FORNEC+LBT->LBT_LOJA,"A2_NOME") }} ) //"Fornecedor"
Else
	AAdd(aCampos,{OemToAnsi(STR0025)	,"LBT_CLIENT"}) //"Codigo"
	AAdd(aCampos,{OemToAnsi(STR0027	),{|| POSICIONE("SA1",1,xFilial("SA1")+LBT->LBT_CLIENT+LBT->LBT_LOJA,"A1_NOME") }} ) //"Cliente"
EndIf

AAdd(aCampos,{OemToAnsi(STR0028)   ,"LBT_PROPRI"}) //"Propriedade"
AAdd(aCampos,{OemToAnsi(STR0029)   ,"LBT_DATA"  }) //"Data"
AAdd(aCampos,{OemToAnsi(STR0030)   ,"LBT_HORA"  }) //"Hora"
AAdd(aCampos,{OemToAnsi(STR0031)   ,"LBT_QTDTOT"}) //"Qtd Tot"
AAdd(aCampos,{OemToAnsi(STR0032)   ,"LBT_UMIDAD"}) //"Umidade"
AAdd(aCampos,{OemToAnsi(STR0033)   ,"LBT_DESCUM"}) //"Desc Um"
AAdd(aCampos,{OemToAnsi(STR0034)   ,"LBT_SECAGE"}) //"Secagem"
AAdd(aCampos,{OemToAnsi(STR0035)   ,"LBT_IMPURE"}) //"Impurezas"
AAdd(aCampos,{OemToAnsi(STR0036)   ,"LBT_AVARIA"}) //"Avariados"
AAdd(aCampos,{OemToAnsi(STR0037)   ,"LBT_OUTROS"}) //"Outros"
AAdd(aCampos,{OemToAnsi(STR0038)	,"LBT_QTDREA"}) //"Qtd Armazenada"
AAdd(aCampos,{OemToAnsi(STR0039)   ,"LBT_QTDSAI"}) //"Qtd Saida"
AAdd(aCampos,{OemToAnsi(STR0040)   ,"LBT_NUMNOT"}) //"NF Entrada"
AAdd(aCampos,{OemToAnsi(STR0041)   ,"LBT_NFSAID"}) //"NF Saida"

Return(aCampos)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CacA02Rom ³Autor  ³Ricardo Berti			 ³ Data ³ 03/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz a chamada a impressao do romaneio					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum 						                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CacA02Rom()

Local cPrinter := GetMV("MV_IMPROMA" ,, "" )

If !Empty( cPrinter ) .And. Existblock( cPrinter )
	//+--------------------------------------------------------------+
	//¦ Faz a chamada do relatorio de usuario                        ¦
	//+--------------------------------------------------------------+
	ExecBlock( cPrinter, .F., .F., { nReg, nOpc } )
Else
	T_CACMIR02()   
Endif
Pergunte("CACA02",.F.)
Return Nil


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AjustaSX3 ³ Autor ³ Ricardo Berti		    ³ Data ³ 04/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Complementa validacoes de campos para tabela LBT            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSX3()                                         		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template COL_GRA	 	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AJUSTASX3()

Local cAlias  := Alias()
Local aAreaSX3:= GetArea("SX3")

DbSelectArea("SX3")
dbSetOrder(2)  // Campo

If DbSeek("LBT_SAFRA")
  	If !("GATCOL001" $ UPPER(X3_VLDUSER))
		RecLock("SX3")
		If Empty(X3_VLDUSER)
			Replace X3_VLDUSER WITH "T_GatCOL001()"
		Else
			Replace X3_VLDUSER WITH AllTrim(X3_VLDUSER)+".And.T_GatCOL001()"
 		EndIf
		MSUnlock()
	Endif
Endif
If DbSeek("LBT_TPTRAN")
  	If !("GATCOL001" $ UPPER(X3_VLDUSER))
		RecLock("SX3")
		If Empty(X3_VLDUSER)
			Replace X3_VLDUSER WITH "T_GatCOL001()"
		Else
			Replace X3_VLDUSER WITH AllTrim(X3_VLDUSER)+".And.T_GatCOL001()"
 		EndIf
		MSUnlock()
	Endif
Endif
If DbSeek("LBT_UMIDAD")
  	If ("GATCOL001" $ UPPER(X3_VLDUSER))
		RecLock("SX3")
		If UPPER(TRIM(X3_VLDUSER)) == "T_GATCOL001()"
			Replace X3_VLDUSER WITH " "
		EndIf
		If !"T_GATCOL001()" $ UPPER(X3_VALID)
			Replace X3_VALID WITH 'ExistCpo("LBS",M->LBT_TIPOGR+STRZERO(M->LBT_UMIDAD,5,2),2).And.T_GatCOL001()'
		EndIf
		MSUnlock()
	Endif
	If UPPER(TRIM(X3_WHEN)) == "M->LBT_PESO2>0"
		RecLock("SX3")
		Replace X3_WHEN WITH " "
		MSUnlock()
	Endif
Endif

RestArea(aAreaSX3)
DbSelectArea(cAlias)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaHelp   ³ Autor ³ Ricardo Berti 	   	³ Data ³ 23/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta Helps para campos do Template        		     		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum	  										      	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CACMIA02                                                  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaHelp()

Local aHelpPor :={}
Local aHelpEng :={" "}
Local aHelpSpa :={" "}  

aHelpPor	:=	{"Neste campo é informada a placa do      ",;
				 "veículo referente à carga do romaneio.  ",;
				 "Esta placa deve estar previamente       ",;
				 "cadastrada para uma transportadora."}
PutHelp("PLBT_PLACA",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Neste campo é informado o código da     ",;
				 "transportadora."}
PutHelp("PLBT_CODTRA",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Razao social da transportadora."}
PutHelp("PLBT_TRANSP",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Cidade da transportadora."}
PutHelp("PLBT_CIDADE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"UF da transportadora."}
PutHelp("PLBT_ESTADO",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Neste campo é informado o código do     ",;
				 "fornecedor."}
PutHelp("PLBT_FORNEC",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Neste campo é informado o código do     ",;
				 "cliente."}
PutHelp("PLBT_CLIENT",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Neste campo é informado o código do     ",;
				 "produto (grão)."}
PutHelp("PLBT_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Neste campo é informado o código de     ",;
				 "TES (entrada/saída) específico para     ",;
				 "operações com grãos, conforme cadastrado",;
				 ' na tabela genérica "IO" (SX5).'}
PutHelp("PLBT_CODOP",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Neste campo é informado o código da     ",;
				 "Safra relacionada ao grupo do produto   ",;
				 "(grão)."}
PutHelp("PLBT_SAFRA",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Para romaneios de entrada, a primeira   ",;
				 "pesagem deve ser superior à segunda     ",;
				 "pesagem. Para romaneios de saída, a     ",;
				 "primeira deve ser menor que a segunda."}
PutHelp("PLBT_PESO1",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Para romaneios de entrada, a segunda    ",;
				 "pesagem deve ser menor que a primeira   ",;
				 "pesagem. Para romaneios de saída, a     ",;
				 "segunda deve ser superior à primeira."}
PutHelp("PLBT_PESO2",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Percentual de desconto concedido de     ",;
				 "acordo com a impureza encontrada."}
PutHelp("PLBT_IMPURE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Umidade encontrada de acordo com a      ",;
				 "análise efetuada do produto. Pressione  ",;
				 "F3 ou informe a umidade conforme        ",;
				 "informada na Tabela de Umidade para o   ",;
				 "grão."}
PutHelp("PLBT_UMIDAD",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Percentual de outros descontos          ",;
				 "concedidos."}
PutHelp("PLBT_OUTROS",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Percentual de desconto concedido de     ",;
				 "acordo com avarias encontradas."}
PutHelp("PLBT_AVARIA",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Numero da nota fiscal do produtor."}
PutHelp("PLBT_NFFORN",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Campo apenas informativo. Indica  ",;
				 "se o produto é original ou não."}
PutHelp("PLBT_ORIPRO",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Serie do Documento de entrada onde o kit",;
				 " p/ teste de transgeníase foi pago pelo ",;
				 "fornecedor."}
PutHelp("PLBT_ROMANE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Indica o tipo de grão do romaneio, se   ",;
				 "transgênico (declarado/testado) ou não. "}		 
PutHelp("PLBT_TPTRAN",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Quantidade de kits utilizados em testes ",;
				 "para análise de transgeníase."}
PutHelp("PLBT_TOTKIT",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Percentual de royalty aplicado ao       ",;
				 "romaneio."}
PutHelp("PLBT_PROYAL",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Campo apenas informativo. É o saldo     ",;
				 "digitado pelo usuário, informado pelo   ",;
				 "fornecedor de transgênicos."}
PutHelp("PF1_SFORNTR",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Qtde. de kits pagos pelo fornecedor     ",;
				 "na nota de complemento."}
PutHelp("PF1_QTKITPG",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Valor unitário do kit, na moeda 1,      ",;
				 "utilizado na nota de complemento."}
PutHelp("PF1_VUKITPG",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Qtde. utilizada do saldo do fornecedor  ",;
				 "de transgênico."}
PutHelp("PD1_SFORNTR",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Valor do royalty calculado do item."}
PutHelp("PD1_VROYALT",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"No. do Documento de entrada onde o kit  ",;
				 "p/ teste de transgeníase foi pago pelo  ",;
				 "fornecedor. Caso esteja em branco,      ",;
				 "Caso esteja em branco, significa que ",;
				 "o kit ainda não foi pago por ele."}
PutHelp("PLKT_DOC",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Serie do Documento de entrada onde o kit",;
				 " p/ teste de transgeníase foi pago pelo ",;
				 "fornecedor."}
PutHelp("PLKT_SERIE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Código do fornecedor ref. ao kit."}
PutHelp("PLKT_FORNEC",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Loja do fornecedor ref. ao kit."}
PutHelp("PLKT_LOJA",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"No.do romaneio ref. ao kit."}
PutHelp("PLKT_ROMANE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Código do produto (grão) ref. ao        ",;
				 "romaneio onde o kit de transgeníase foi ",;
				 "aplicado."}
PutHelp("PLKT_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Sequencial. Cada item indica uma unidade",;
				 " de kit que deverá ser cobrada do       ",;
				 "fornecedor."}
PutHelp("PLKT_ITEM",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Quantidade de kits a cobrar. Contém     ",;
				 "sempre a quantidade de uma unidade, para",;
				 "permitir a cobrança apenas alguns kits  ",;
				 "por vez."}
PutHelp("PLKT_QKITAC",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Quantidade de kits pagos.  No caso,     ",;
				 "grava 1, quando o kit for pago."}
PutHelp("PLKT_QKITPG",aHelpPor,aHelpEng,aHelpSpa,.F.)

Return Nil