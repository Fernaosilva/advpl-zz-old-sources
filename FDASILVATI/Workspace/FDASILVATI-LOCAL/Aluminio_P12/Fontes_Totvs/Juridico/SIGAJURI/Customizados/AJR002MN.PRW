#include "protheus.ch"
#Include "RWMake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AJR002MN บAutor  ณAlexandre B. Silva  บ Data ณ 21/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Manutencao do cadastro de multiplos responsaveis do        บฑฑ
ฑฑบ          ณ processo                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AJUR001                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/    
User Function AJR002MN(lApaga)
Local aArea			:= GetArea()
Local oModel		:= FWModelActive()
Local oModelNSZ	:= oModel:GetModel('NSZMASTER')
Local cProcesso	:= ''

Local nOpca 	:= 0
Local oFolder
Local aPages    := {"HEADER"}
Local aTitles	:= {"Participantes"}

Local oDlgZB3
Local oGetZB3

Local aHeadZB3	:= {}
Local aColsZB3	:= {}
Local aRecsZB3	:= {}

Local bWhile	:= {||}
Local cSeek		:= ''
Local nPosRec	:= 0

Local nOpc		:= oModel:nOperation
Local lModifica	:= nOpc == 3 .Or. nOpc == 4

// Operacoes permitidas na getdados apenas para inclusao e alteracao
Local nTipoGD	:= If(lModifica,GD_INSERT + GD_DELETE + GD_UPDATE,0)

Local bBloco	:= { || .T. } 

Local cQuery	:= ''
Local lBkpInc	:= INCLUI

Local cTitulo	:= "Cadastro de M๚ltiplos Responsแveis"    
Local aAlter	:= {}                                   

Local aButtons	:= { { "HISTORIC", { || u_JR002HIS(oModelNSZ:GetValue('NSZ_COD')) },"Visualiza Hist๓ricos","Hist๓rico" } }  ///// flavio    Juri012   FwFldGet('NSZ_COD')

Private aColsBkp := {} //Armazena os dados do aCols para restaturar depois

DEFAULT lApaga := .F.                             



cProcesso := oModelNSZ:GetValue('NSZ_COD')

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImplementacao da FillGetDados para uso com Walk Thru          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู aButton
cSeek  := xFilial("ZB3")+cProcesso
bWhile := "ZB3->ZB3_FILIAL+ZB3->ZB3_CODPRO"

//Altero a nOpc se for o caso de inclusao, e ja existir o cadastro (segunda chamada da tela)
ZB3->(DbSetOrder(1))
If ZB3->(DbSeek(cSeek))
	nOpc := 4
EndIf
 
//Ajusto INCLUI para inicializar campos jแ existentes quando for inclusao
INCLUI := nOpc==3

FillGetDados(nOpc,"ZB3",1,cSeek,{ || &bWhile },{|| .T.},,,,,,nOpc == 3,aHeadZB3, aColsZB3,,,,)
			
If !Empty(aColsZB3[1][1]) .And. (nPosRec := GdFieldPos("ZB3_REC_WT",aHeadZB3)) > 0
 
	aEval(aColsZB3, { | _aC | aAdd(aRecsZB3,_aC[nPosRec]) } )
	
ElseIf Empty(aColsZB3[1][1])

	aColsZB3[1][1] := StrZero(1,TamSX3('ZB3_SEQUEN')[1])
	
EndIf   

//Guarda o Bkp do aCols
aColsBkp := aColsZB3
	
If !lApaga

	//Desativar inicializadores padrใo para nao ficar aparecendo "lixo" nas novas linhas
	If lModifica
		INCLUI := .T.
	ElseIf Type('INCLUI') == 'U'
		INCLUI := .F.
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Abertura dos Objetos                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DEFINE MSDIALOG oDlgZB3 TITLE cTitulo FROM 0, 0 TO 500, 600 of oMainWnd PIXEL
	oDlgZB3:lMaximized := .T.
	
	oFolder := TFolder():New(0,0,aTitles,aPages,oDlgZB3,,,, .T., .F.,0,0) // Folder para conter a GetDados
	
	oGetZB3 := MsNewGetDados():New(1,1,1,316,nTipoGD,,,'+ZB3_SEQUEN',,,9999,,,,oFolder:aDialogs[1],aHeadZB3,aColsZB3)
	
//Tania - 25/07/2012 - SM-JURI038 - Nใo permite altera็ใo da primeira linha da GetDados
 	oGetZB3:bChange := {|| u_fNaoAlteraLinha1(oGetZb3,cProcesso) }

	If oGetZB3:aCols[oGetZB3:nAt][aScan(oGetZB3:aHeader,{|x|x[2] == "ZB3_SEQUEN"})] == StrZero(1,TamSX3("ZB3_SEQUEN")[1]) 
		oGetZb3:SetEditLine(.F.)
	Else
		oGetZb3:SetEditLine(.T.)
	EndIf		
//Tania - 25/07/2012 - SM-JURI038 - Nใo permite altera็ใo da primeira linha da GetDados

	oGetZB3:bLinhaOk := { || AJR002LOk(oGetZB3,cProcesso) }
	oGetZB3:bTudoOk := { || AJR002TOk(oGetZB3,cProcesso) }    ///// inclui parametro processo.
	
	AlignObject( oDlgZB3, { oFolder }, 1, 1, {100} ) 
	AlignObject( oFolder:aDialogs[1], {oGetZB3:oBrowse},1, ,{100} )

	ACTIVATE MSDIALOG oDlgZB3 ON INIT EnchoiceBar( oDlgZB3, { || If( oGetZB3:TudoOk(),;
																		 (aColsZB3 := oGetZB3:aCols,;
																		  nOpcA := 1,;
																		 oDlgZB3:End()),;
																	 nOpcA := 0) }, ;
															{ || nOpcA:=0, oDlgZB3:End() },,aButtons )
															
Else // Deleta

	lModifica := .T.
	nOpca := 1
	nOpc := 5
	
EndIf
	
INCLUI := lBkpInc

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Confirmou a Grava็ใo                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lModifica .And. nOpca == 1

	Begin Transaction

		If nOpc != 5

			bBloco := { || ZB3->ZB3_CODPRO := cProcesso }
			
		EndIf
		
		GavGaCols( aColsZB3, aHeadZB3, aRecsZB3,"ZB3",bBloco,Nil,nOpc )
				
	End Transaction
	
EndIf

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAJR002LOK บAutor  ณAlexandre B. Silva  บ Data ณ 21/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao de linha da getdados                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AJUR002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AJR002LOK(oGet,cProcesso)
Local lRet	:= .T.                  

//Tania - 25/07/2012 - SM-JURI038 - Nใo permite altera็ใo da primeira linha da GetDados
u_fNaoAlteraLinha1(oGet,cProcesso)                   

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAJR002TOK บAutor  ณAlexandre B. Silva  บ Data ณ 21/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao global da getdados                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AJUR002                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/    
Static Function AJR002TOK(oGet,cProcesso)

Local lRet := .T.
Local nLoop	:= 0

For nLoop := 1 to Len(oGet:aCols)

	If !aTail(oGet:aCols[nLoop])

		oGet:oBrowse:nAt := nLoop
		If !(lRet := oGet:LinhaOk())
		
			oGet:oBrowse:SetFocus()
			Exit
			
		EndIf
		
	Else
	
		//Tania - 31/07/2012 - SM-JURI038 - Nใo permite exclusใo da primeira linha da GetDados
		If oGet:aCols[1][Len(oGet:aCols[1])]	//Verifica se a primeira linha foi deletada
			Aviso(OemToAnsi("Aten็ใo!"), OemToAnsi("S๓cio e Executor foram criados no Cadastro de Casos. Nใo podem ser excluํdos nesta tela."),;
				   {"Ok"}, 2, OemToAnsi("Exclusใo de S๓cio e Executor"))
			oGet:aCols[1][Len(oGet:aCols[1])]	:= .F.
			oGet:ForceRefresh() 
		EndIf
		//Tania - 31/07/2012 - Fim da Altera็ใo
			
	EndIf
	
Next nLoop     

   //// Flavio ::: chamada para a func็ใo de gravar o hist๓rico das altera็๕es.  JURI012
	If lRet
		lRet := u_GrvHstMult(oGet,cProcesso)
	EndIf
	
Return lRet

          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ                         
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ GrvHstMult ณ Autor ณ                             ณ Data ณ 23/07/2013 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao permite gravar historico de altera็oes Mult. Responsveis   .  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ GrvHstMult(oGet,cProcesso)				                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ oGetDados = Nome do Objeto GetDados editado.                         ณฑฑ
ฑฑณ          ณ cProcesso = C๓digo do Processo corrente.                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ JURA162 - Pesquisa Processos - Multiplos Responsaveis.               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/    
// JURI012
User Function GrvHstMult(oGet,cProcesso)
Local lRet 		:= .t.   
Local cAlias   := GetNextAlias() 
Local aArea    := GetArea()
Local aColsZb3	:= oGet:aCols  
Local nPosSeque := GdFieldPos("ZB3_Sequen",oGet:aHeader)
Local nPosSoc 	:= GdFieldPos("ZB3_CODSOC",oGet:aHeader)
Local nPosSSoc	:= GdFieldPos("ZB3_SIGSOC",oGet:aHeader)   
Local nPosNSoc	:= GdFieldPos("ZB3_NOMSOC",oGet:aHeader)   
Local nPosExc	:= GdFieldPos("ZB3_CODEXE",oGet:aHeader)
Local nPosSExc	:= GdFieldPos("ZB3_SIGEXE",oGet:aHeader)   
Local nPosNExc	:= GdFieldPos("ZB3_NOMEXE",oGet:aHeader)
Local nPosEst	:= GdFieldPos("ZB3_CODEST",oGet:aHeader)
Local nPosPar	:= GdFieldPos("ZB3_CODPAR",oGet:aHeader) // codigo paraLegal
Local nPosSec	:= GdFieldPos("ZB3__RSIG2",oGet:aHeader) // codigo secretaria
Local nRet		:= 0

Local nLoop	:= 0
Private cCodPro :=''
Private cSequen :=''     
Private cCodSoc :=''   
Private cCodExe := ''
Private cCodEst := ''      
Private cCodPar := ''
Private cCodSec := ''
Private cUser	 := __cUserID
Private dDTalt  := ''           

For nLoop := 1 to Len(oGet:aCols)       

   cCodPro := cProcesso
   cSequen := aColsZb3[nLoop][nPosSeque]   
   cCodSoc := aColsZb3[nLoop][nPosSoc]   
   cCodExe := aColsZb3[nLoop][nPosExc]  
   cCodEst := aColsZb3[nLoop][nPosEst]  
   cCodPar := aColsZb3[nLoop][nPosPar]  
   cCodSec := aColsZb3[nLoop][nPosSec]  
   
	BeginSql Alias cAlias
	   		 
	  SELECT ZB3_CODSOC, ZB3_CODEXE, ZB3_CODEST, ZB3_CODPAR, ZB3__RSIG2 	           
	    FROM %Table:ZB3% ZB3
	   WHERE ZB3.ZB3_SEQUEN  = %Exp:cSequen%
	     AND ZB3.ZB3_CODPRO  = %Exp:cCodPro%
	     AND ZB3.ZB3_FILIAL  = %xFilial:ZB3%
	     AND ZB3.%notDEL%                                
	   		    		    		 		
	EndSql
	dbSelectArea(cAlias) 
	If !(cAlias)->(Eof())
		If (cAlias)->ZB3_CODSOC <> cCodSoc .OR. (cAlias)->ZB3_CODEXE <> cCodExe .OR. (cAlias)->ZB3_CODEST <> cCodEst  .OR.  (cAlias)->ZB3_CODPAR <> cCodPar  .OR.  (cAlias)->ZB3__RSIG2 <> cCodSec  
		  	cCodSoc 	:= (cAlias)->ZB3_CODSOC   
			cCodExe 	:= (cAlias)->ZB3_CODEXE  
			cCodEst 	:= (cAlias)->ZB3_CODEST   
			cCodPar 	:= (cAlias)->ZB3_CODPAR   
			cCodSec	:= (cAlias)->ZB3__RSIG2   
			dDTalt   := Date()
			
			If ApMsgYesNo("Multiplos Responsแveis foi Alterado, ้ necessแrio preencher as informa็๕es de hist๓rico. Confirma Opera็ใo?") 
				MsgRun("Carregando...","Pesquisa de Processos",{|| nRet:= FWExecView("Historico..",'JR002HIS', 3,,{||lRet := .T., lRet},,,)}) //"Carregando..." e "Pesquisa de Processos"						
				If nRet == 1
			    	JurMsgErro("Opera็ใo Cancelada e altera็ใo nใo confirmada") //Opera็ใo Cancelada	  	
			   	lRet := .F.							                                                
				Endif 
			Else	  
				JurMsgErro("Opera็ใo Cancelada e altera็ใo nใo confirmada") //Opera็ใo Cancelada	  	
				lRet := .F.
			Endif
		Endif
	Endif
			
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
Next nLoop     

if !lRet
	RestCols(oGet)
Endif

RestArea( aArea )
Return lRet
                              
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ fNaoAlteraLinha1 ณ Autor ณ Tania Bronzeri        ณ Data ณ 26/07/2012 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao para nao permitir alterar sequencia 0001 da GetDados da ZB3.  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ fNaoAlteraLinha1(oGetDados,cProcesso)                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ oGetDados = Nome do Objeto GetDados editado.                         ณฑฑ
ฑฑณ          ณ cProcesso = C๓digo do Processo corrente.                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ JURA162 - Pesquisa Processos - Multiplos Responsaveis.               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function fNaoAlteraLinha1(oGetDados,cProcesso)
Local aColsZb3	:= oGetDados:aCols  
Local nPosSoc 	:= GdFieldPos("ZB3_CODSOC",oGetDados:aHeader)
Local nPosSSoc	:= GdFieldPos("ZB3_SIGSOC",oGetDados:aHeader)   
Local nPosNSoc	:= GdFieldPos("ZB3_NOMSOC",oGetDados:aHeader)   
Local nPosExc	:= GdFieldPos("ZB3_CODEXE",oGetDados:aHeader)
Local nPosSExc	:= GdFieldPos("ZB3_SIGEXE",oGetDados:aHeader)   
Local nPosNExc	:= GdFieldPos("ZB3_NOMEXE",oGetDados:aHeader)
  
If oGetDados:nAt == 1
	If ZB3->(DbSeek(xFilial("ZB3")+cProcesso+StrZero(1,TamSX3("ZB3_SEQUEN")[1])))
		If aColsZb3[1][nPosSoc]	<> ZB3->ZB3_CODSOC .Or. aColsZb3[1][nPosExc] <> ZB3->ZB3_CODEXE
			Aviso(OemToAnsi("Aten็ใo!"), OemToAnsi("S๓cio e Executor foram criados no Cadastro de Casos. Nใo podem ser alterados por esta tela. ") +;
				  OemToAnsi("Para alterar estas informa็๕es, proceda a altera็ใo na tela de Casos!"), {"Ok"}, 2, OemToAnsi("Altera็ใo de S๓cio e Executor")) 
		EndIf
		aColsZb3[1][nPosSoc]	:= ZB3->ZB3_CODSOC
		aColsZb3[1][nPosExc]	:= ZB3->ZB3_CODEXE
		aColsZb3[1][nPosSSoc]	:= Posicione("RD0", 1, xFilial("RD0") + ZB3->ZB3_CODSOC, "RD0_SIGLA")
		aColsZb3[1][nPosSExc]	:= Posicione("RD0", 1, xFilial("RD0") + ZB3->ZB3_CODEXE, "RD0_SIGLA")
		aColsZb3[1][nPosNSoc]	:= Posicione("RD0", 1, xFilial("RD0") + ZB3->ZB3_CODSOC, "RD0_NOME" )
		aColsZb3[1][nPosNExc]	:= Posicione("RD0", 1, xFilial("RD0") + ZB3->ZB3_CODEXE, "RD0_NOME" )
	EndIf
EndIf
If aColsZb3[1][Len(oGetDados:aCols[1])]	//Verifica se a primeira linha foi deletada
	Aviso(OemToAnsi("Aten็ใo!"), OemToAnsi("S๓cio e Executor foram criados no Cadastro de Casos. Nใo podem ser excluํdos nesta tela."),;
		   {"Ok"}, 2, OemToAnsi("Exclusใo de S๓cio e Executor"))
	aColsZb3[1][Len(oGetDados:aCols[1])]	:= .F.
	oGetDados:ForceRefresh() 
EndIf
                        
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  | RestCols บAutor  ณRodrigo Guerato     บ Data ณ  24/09/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Restaura o aCols no momento de cancelar a operacao         บฑฑ
ฑฑบ          ณ de Multiplos correspondentes                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RestCols( oGetDados )
	Local nX := 0
	Local nY := 0   
	Local aHead := oGetDados:aHeader
	                         
	//Limpa o aCols
	aSize(oGetDados:aCols,0)
	
	For nX := 1 To Len(aColsBkp)
		aAdd( oGetDados:aCols, Array( Len(aHead)+1 ) ) 
	
		For nY := 1 to Len( aColsBkp[nX] )
			oGetDados:aCols[nX][nY] := aColsBkp[nX][nY]
		Next nY
		
	Next nX 
	
	N := 1
	oGetDados:nAt := 1
		
	oGetDados:oBrowse:Refresh()  
	oGetDados:Refresh()

Return Nil

