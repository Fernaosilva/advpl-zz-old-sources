#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FISA068.CH"
                                

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA068
Cadastro MVC da Tabela IBPT para uso no projeto Olho no Imposto

@author Mauro A. Goncalves
@since 08/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FISA068()
Local	oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001) //Cadastro da Tabela IBPT
oBrw:SetAlias('CG9')
oBrw:SetMenuDef('FISA068')
oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Mauro A. Goncalves
@since 08/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()   
Local aRotina := {}

	ADD OPTION aRotina Title 'Importar' 	ACTION 'ImpLC116()' 			OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Visualizar'	ACTION 'VIEWDEF.FISA068'	OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE 'Imprimir'		ACTION 'VIEWDEF.FISA068'	OPERATION 8 ACCESS 0
	
Return aRotina 

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mauro A. Goncalves
@since 08/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStru		:=	FWFormStruct(1, 'CG9')
Local oModel 	:=	MPFormModel():New('FISA068')

oModel:AddFields('MODELO', /*cOwner*/, oStru)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mauro A. Goncalves
@since 08/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local	oModel	:=	FWLoadModel('FISA068')
Local	oStru		:=	FWFormStruct(2, 'CG9')
Local	oView 	:=	FWFormView():New()

oView:SetModel(oModel)
oView:AddField('VIEW', oStru, 'MODELO')

oView:EnableTitleView('VIEW', STR0001) //Cadastro da Tabela IBPT
oView:CreateHorizontalBox('FIELDS', 100)
oView:SetOwnerView('VIEW', 'FIELDS')

Return oView

Static Function XFUNVldUni( cAlias , nOrder , cChave )
Local		cCmp		:= ReadVar()
Local		lOk		:=	.T.

Default	nOrder	:=	1
Default	cChave	:=	&( cCmp )	

lOk := ExistCpo( cAlias , Upper(cChave) , nOrder )

If lOk
	Help( ,,"JAGRAVADO",,, 1, 0 )
EndIf

Return !lOk                                                       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ImpLC116  ³       ³Fiscal                 ³ Data ³09.08.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³IMPORTACAO DA TABELA IBPT LC116                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ImpLC116()

Local bExec
Local oDlg
Local oRadio
Local nOpcf		:= 0
Local nRadio	:= 1
Local cFile		:= ""
Local cType		:= ""
Local nBcoHdl	:= 0

DEFINE MSDIALOG oDlg FROM  94,1 TO 223,293 TITLE OemToAnsi("Importacao da Tabela IBPT LC116") PIXEL 

@ 07,07 TO 38, 139 OF oDlg  PIXEL

@ 14,17 Say OemToAnsi("Carga Tributária para uso em Cupons") SIZE 150,7 OF oDlg PIXEL  // "Carga Tributária para uso em Cupons"
@ 22,17 Say OemToAnsi("e Notas Fiscais - Lei 12.741/2012.") SIZE 100,7 OF oDlg PIXEL  // "e Notas Fiscais - Lei 12.741/2012."

DEFINE SBUTTON FROM 45, 080 TYPE 1 ENABLE OF oDlg ACTION(ChangeFile(.T.,@cFile) , nOpcf := 1, oDlg:End()) Font oDlg:oFont 
DEFINE SBUTTON FROM 45, 113 TYPE 2 ENABLE OF oDlg ACTION(oDlg:End())  

ACTIVATE MSDIALOG oDlg CENTERED

If nOpcf == 1  
	Processa({|| AtuCG9(cFile)},'Processando....')  
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuCG9    ³ Rev.  ³FISCAL                 ³ Data ³09.08.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impostacao da Tabela IBPT, LC116 para a tabela CG9          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ CFile - Nome do arquivo a ser importado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Lógico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function  AtuCG9(cFile)
Local aCSVFile 	:= {} 
Local cRootPath 	:= StrTran(GetSrvProfString("RootPath","")+IIf(!IsSrvUnix(),"\","/"),IIf(!IsSrvUnix(),"\\","//"),IIf(!IsSrvUnix(),"\","/"))
Local nX 			:= 0  
Local bOldError	:= ErrorBlock( {|x| VerErro(x) } ) // muda code-block de erro
Local cDescErro	:= ''   // Variavel para tratamento de erro
Local nRegs			:= 0 
Local cCodigo		:= '' 
Local cEx			:= '' 
Local cData			:= DTOS(CTOD("  /  /    "))

//Verifica se a tabela CG9 existe     
SX3->(dbSetOrder(1)) 
If !SX3->(dbSeek("CG9")) 
	MSGStop('Tabela do IBPT (CG9) ainda não foi criada, rodar o update UPDFIS' , ' Atualização IBPT LC116')
	Return .F.
EndIf	

//Grava o arquivo CSV em array
aCSVFile	:= CFG57Csv(cFile)
nRegs		:= Len(aCSVFile)
If nRegs == 0
	MSGStop('Arquivo com dados IBPT não encontrado!' , ' Atualização IBPT LC116')
	Return .F.
EndIf

If Len(aCSVFile[1]) <> 7
	MSGStop('Estrutura do Arquivo IBPT Incorreta!' , ' Atualização IBPT LC116')
	Return .F.
Endif

ProcRegua(nRegs)                

//Processa arquivo 
Begin Transaction
	Begin Sequence    
      cCodTab := Alltrim(aCSVFile[1][7]) //Codigo da tabela
		For nX := 2 to  Len(aCSVFile)     // comeca em 2 porque 1a linha eh cabecalho					
			IncProc("Processando Registro : "+  alltrim(str(nX)) + ' do arquivo '  + cFile)		
			If Val(aCSVFile[nX][3]) == 2
				cCodigo		:= Alltrim(aCSVFile[nX][1])
				cCodigo		+= Space(TamSX3("CG9_CODIGO")[1]-Len(cCodigo))
				cEx			:= IIf(Val(aCSVFile[nX][2])>0, Alltrim(Str(Val(aCSVFile[nX][2]))), '')
				cEx			+= Space(TamSX3("CG9_EX")[1]-Len(cEx))
				//Verifica se ja foi incluida nessa data                        
				//Se não foi, grava a data para manter historico e cria a tabela com a data em branco (vigente)
				//Se ja foi gravada, apenas atualiza os valores
				If !CG9->(dbSeek(xFilial("CG9") + cCodigo + cEx + DTOS(Date())))
					If CG9->(dbSeek(xFilial("CG9") + cCodigo + cEx + cData))		
						RecLock('CG9',.F.)
						CG9->CG9_VALIDA := Date()
						CG9->(MsUnlock())
					Endif
					RecLock('CG9',.T.)                             
					CG9->CG9_FILIAL	:= xFilial("CG9")
					CG9->CG9_CODIGO	:= cCodigo
					CG9->CG9_EX			:= cEx
					CG9->CG9_DESCR		:= aCSVFile[nX][4]		
					CG9->CG9_ALQNAC	:= Val(aCSVFile[nX][5])
					CG9->CG9_ALQIMP	:= Val(aCSVFile[nX][6])
					CG9->CG9_VERSAO	:= cCodTab
					CG9->(MsUnlock())	
				Else	
					If CG9->(dbSeek(xFilial("CG9") + cCodigo + cEx + cData))
						RecLock('CG9',.F.)
						CG9->CG9_ALQNAC	:= Val(aCSVFile[nX][5])
						CG9->CG9_ALQIMP	:= Val(aCSVFile[nX][6])
						CG9->(MsUnlock())
					Endif
				Endif	
			Endif					
		Next
		MSGINFO('Importação da Tabela concluída!' , ' Atualização IBPT LC116' )
		Recover		
		DisarmTransaction() //Caso tenha ocorrido erro a transaçao sera desfeita
		MSGStop('Ocorreu erro na transação de importação.' , ' Atualização IBPT LC116')
		Return .F.
	End Sequence
	ErrorBlock(bOldError)
End Transaction
// limpando Array
aCSVFile := aSize(aCSVFile,0)
aCSVFile := Nil

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VerErro     ³ Autor ³ Fiscal                ³ Data ³ 09/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerErro(e)
Local cDescErro := ""

IF e:gencode > 0  
	cDescErro := "DESCRIPTION: " + e:DESCRIPTION + Chr(10)+Chr(13)
  	cDescErro += "ERRORSTACK:"	+ Chr(10)+Chr(13)  
  	cDescErro += e:ERRORSTACK
	Alert(Alltrim(cDescErro))
  	Return .F.
EndIf

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChangeFile³ Autor ³ Fiscal                ³ Data ³ 09.08.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Escolhe arquivo                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ChangeFile(lOpen,cFile)
Local cFileChg       

DEFAULT lOpen := .T.

cType    := OemToAnsi("CSV|")+'*.CSV'
cFileChg	:= cGetFile(cType, OemToAnsi("Atualização IBPT LC116"), 1,, lOpen, 1+16+32, .T.) 

If  Empty(cFileChg)
	cFile := ""
	Return 
Endif

If "."$cFileChg
	cFileChg := Substr(cFileChg,1,rat(".", cFileChg)-1)
Endif

cFileChg    := alltrim(cFileChg)
cFile       := Alltrim(cFileChg+Right(cType,4))

Return