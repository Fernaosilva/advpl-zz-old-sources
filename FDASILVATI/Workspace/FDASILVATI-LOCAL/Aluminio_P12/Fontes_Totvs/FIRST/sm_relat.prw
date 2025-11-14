#include "PROTHEUS.CH"
#include "sm_relat.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCar_LayoutบAutor  ณPaulo Carnelossi    บ Data ณ  05/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega Layout de Impressao SAE / SAF  e retorna um array   บฑฑ
ฑฑบ          ณcom sub-array contendo estrutura abaixo                     บฑฑ
ฑฑบ          ณLAYOUT_ALIAS 			  1                                   บฑฑ
ฑฑบ          ณLAYOUT_TIPO             2                                   บฑฑ
ฑฑบ          ณLAYOUT_CAMPO            3                                   บฑฑ
ฑฑบ          ณLAYOUT_LINHA_INICIAL    4                                   บฑฑ
ฑฑบ          ณLAYOUT_COLUNA_INICIAL   5                                   บฑฑ
ฑฑบ          ณLAYOUT_LINHA_FINAL      6                                   บฑฑ
ฑฑบ          ณLAYOUT_COLUNA_FINAL     7                                   บฑฑ
ฑฑบ          ณLAYOUT_EXPRESSAO        8                                   บฑฑ
ฑฑบ          ณLAYOUT_CONTEUDO		  9                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Car_Layout(cCodLayout)
Local cAlias  := ALIAS()
Local aArea   := GetArea()
Local aLayout := {}  
Local bSort
Local llayout
Local cFilSAF := xFilial("SAF")
Local cFilSAE := xFilial("SAF")

dbSelectArea("SAD")
dbSetOrder(1)
llayout := dbSeek(xFilial("SAD")+cCodLayout)

dbSelectArea("SAE")
dbSetOrder(1)

If llayout .And. dbSeek(cFilSAE+cCodLayout)
	While SAE->(! Eof() .And. SAE->AE_FILIAL == cFilSAE .And. AE_COD == cCodLayout)
		
		cChave := SAE->(SAD->AD_TLAYOUT+AE_ALIAS+AE_TIPO+AE_CAMPO)
		
		dbSelectArea("SAF")
		dbSetOrder(1)
		
		If dbSeek(cFilSAF+cChave) .And. SAE->AE_LINHA+SAE->AE_COLUNA > 0
			aAdd(aLayout, {	SAE->AE_ALIAS,;
							SAE->AE_TIPO,;
							SAE->AE_CAMPO,;
							SAE->AE_LINHA,;
							SAE->AE_COLUNA,;
							SAE->AE_LINFIM,;
							SAE->AE_COLFIM,;
							SAF->AF_EXPRES,;
							NIL,;
							SAE->AE_ORDEM;
						})
		EndIf   
		
		dbSelectArea("SAE")
		dbSkip()
		
   End
EndIf

RestArea(aArea)

If !Empty(aLayout)
	//ordena o array aLayout
	bSort := { |x, y| x[LAYOUT_ORDEM] < y[LAYOUT_ORDEM] }
	ASORT(aLayout,,,bSort)
EndIf

dbSelectArea(cAlias)

Return(aLayout)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออัอออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณProc_Exp_Layout บAutorณPaulo Carnelossi บ Data ณ 05/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออฯอออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa a Expressao contida no array aLayout (estrutura    บฑฑ
ฑฑบ          ณdocumentada na funcao acima) e armazena no elemento         บฑฑ
ฑฑบ          ณLAYOUT_CONTEUDO  (somente para tipo Cabecalho|Det|Rodape)   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Proc_Exp_Layout(aLayout, cTipo)
Local nX
Local cExpressao
Local bBlockOld :=ErrorBlock( { |e| LayoutErr(e,cExpressao) } )
Private lRet := .T.

For nX := 1 TO Len(aLayout)
	If aLayout[nX][LAYOUT_TIPO] == cTipo
		cExpressao 						:= aLayout[nX][LAYOUT_EXPRESSAO]
		BEGIN SEQUENCE
			aLayout[nX][LAYOUT_CONTEUDO] 	:= &cExpressao
		END SEQUENCE
	EndIf	
Next
ErrorBlock(bBlockOld)

Return lRet

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณLayoutErr ณ Autor ณ Wagner Xavier         ณ Data ณ 10/11/92 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณRotina analizadora do erro								  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณSigafin Advanced.											  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function LayoutErr(e,cForm)
If e:gencode > 0
	CONOUT("ERR_FORM_LAYOUT "+e:Description+" : "+Substr(cForm,1,20))
	lRet:=.F.
EndIf

Break

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrintL_Array บAutor ณPaulo Carnelossi  บ Data ณ  05/05/04   บฑฑ
ฑฑฬออออออออออุอออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณretorna array contendo sub-Array linha-coluna-expressao     บฑฑ
ฑฑบ          ณa ser impresso                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PrintL_Array(cExpressao, nLinIni, nColIni, nLinFim, nColFim, lDetalhe, nLinDet,nNumPag)
Local aPrint := {}
Local nTamanho := 0, nLinhas := 0
Local aExpressao
Local nX

DEFAULT lDetalhe := .F.
DEFAULT nLinDet  := 1 
Default nNumPag	:= 0 //Numero da pagina. Fluvio 13/05/09

If !Empty(cExpressao)
	nTamanho := (nColFim-nColIni)+1
	nLinhas  := If( lDetalhe, nLinDet, (nLinFim-nLinIni)+1 )
	
	If Len(cExpressao) <= nTamanho
		aAdd(aPrint, {nLinIni, nColIni, cExpressao,nNumPag} )
	Else
		If nLinhas == 1
			aAdd(aPrint, {nLinIni, nColIni, PadR(cExpressao,nTamanho),nNumPag} )
		Else	
			aExpressao := QuebraTexto(cExpressao, nTamanho, Space(1))
	   	For nX := 1 TO nLinhas
	   		If nX <= Len(aExpressao)
		 			aAdd(aPrint, {nLinIni, nColIni, aExpressao[nX],nNumPag} )
		 			nLinIni++
		 		EndIf	
	   	Next
	   EndIf
	EndIf
EndIf

Return(aPrint)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImp_LayoutบAutor  ณMicrosiga           บ Data ณ  05/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna array aPrint com Linha-Coluna-Expressao a ser       บฑฑ
ฑฑบ          ณimpresso                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Daniel A.M.Moreira - Reestruturacao para impressao de		  บฑฑ
ฑฑบ29/07/2008ณ servico e produto em posicoes de linhas distintas.  		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static nLinStep 	:= 0 //step para produtos
Static nLinStpSrv 	:= 0 //step para srvicos
Static lTroca   	:=.F. 
Static nNumPagSrv	:= 1 //pagina do campo servico

Function Imp_Layout(aLayout, cTipo, aPrint, nLinDet, nMaxPag)
Local nX
Local cTipReg:="" 

//Para que seja impresso produto e servico separadamente, deve existir o campo DESCR_SERVICO no layout
//[IMPORTANTE] Neste caso este campo no LAYOUT deverah ser inserido imediatamente apos o ultimo campo de produto
Local nPosServ := ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "SERV_DESC"})
DEFAULT nLinDet := 1

Proc_Exp_Layout(aLayout, cTipo)

For nX := 1 TO Len(aLayout)
	If aLayout[nX][LAYOUT_TIPO] == cTipo
			
		//Verifica separadamente as paginas de produto e servico	
		If cTipo=="2" .And. nLinStep > nMaxPag-1 
			nNumPag++
			nLinStep 	:= 0			
		ElseIf cTipo=="2" .And. nLinStpSrv > nMaxPag-1    
			nNumPagSrv++
			nLinStpSrv 	:= 0
		EndIf
		
		If cTipo=="2"
			//Existindo o campo
			If nPosServ > 0
				//E existindo conteudo, eh um servico
				//[IMPORTANTE] Neste caso o servico deverah ser informado antes do produto nos itens da NF
				If !Empty(aLayout[nPosServ][LAYOUT_CONTEUDO])
					cTipReg:="SERV"
				//Nao existindo conteudo, eh um produto
				Else
					cTipReg:="PROD"
					If !lTroca
						//Zero a variavel contadora para imprimir na devida linha os produtos
						nLinStep:=0 
						nLinStpSrv 	:= 0
						lTroca  :=.T.
					EndIf
				EndIf
			Else
				cTipReg:="PROD"
			EndIf
		Else
			cTipReg:="CABROD"
		EndIf

		//Qdo produto e existe servico, soh	eh adicionado ao array os campos de produto
		If cTipReg=="PROD" .And. nX < nPosServ
			Imp_Array(aPrint,aLayout,nx,cTipo,nLinStep,nLinDet,If(cTipo=="2",If(SB1->B1_TIPO == "7", nNumPagSrv, nNumPag),nNumPag))															
		//Qdo servico, soh	eh adicionado ao array os campos de servico
		ElseIf cTipReg=="SERV" .And. nX >= nPosServ
			Imp_Array(aPrint,aLayout,nx,cTipo,nLinStep,nLinDet,If(cTipo=="2",If(SB1->B1_TIPO == "7", nNumPagSrv, nNumPag),nNumPag))
		//Qdo cabecalho e rodape ou nao possui servico adiciona todos os campos	
		ElseIf cTipReg=="CABROD" .Or. nPosServ == 0
			Imp_Array(aPrint,aLayout,nx,cTipo,nLinStep,nLinDet,If(cTipo=="2",If(SB1->B1_TIPO == "7", nNumPagSrv, nNumPag),nNumPag))
		EndIf			
	EndIf	
Next
		
If cTipo == "2"  //se for detalhe (2) aumentar linha. Nใo diferenciar servi็o dos demais produtos.
	nLinStep += nLinDet
EndIf

Return

//-------------------------------------------------------//

Function Imp_Array(aPrint,aLayout,nx,cTipo,nLinStep,nLinDet,nNumPag)

Local aAuxPrint:={}
Local nZ:=0                                                        
Default nNumPag := 0 // Numero da pagina. Fluvio Nunes 13/05/09

aAuxPrint := PrintL_Array(	aLayout[nX][LAYOUT_CONTEUDO], ;
									aLayout[nX][LAYOUT_LINHA_INICIAL]+If(cTipo=="2",nLinStep,0),;
									aLayout[nX][LAYOUT_COLUNA_INICIAL], ;
									aLayout[nX][LAYOUT_LINHA_FINAL], ;
									aLayout[nX][LAYOUT_COLUNA_FINAL], ;
									(cTipo=="2"), ;  //ctipo="2" significa detalhe 
									nLinDet,;
									nNumPag)	
For nZ := 1 TO Len(aAuxPrint)									
	aAdd(aPrint, aAuxPrint[nZ])
Next

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัอออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณImprCabItem บAutorณPaulo Carnelossi     บ Data ณ 05/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯอออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega o Array aPrint com arrays cabecalho-Detalhe-Rodape  บฑฑ
ฑฑบ          ณde acordo com blocos de codigos passado como parametro para บฑฑ
ฑฑบ          ณaPrint --> array a ser carregado com 3 elementos arrays     บฑฑ
ฑฑบ          ณ           exemplo:aPrint := {{},{},{}} elem 1 - cabecalho  บฑฑ
ฑฑบ          ณ           				elem 2 - Detalhe elem 3 - Rodape  บฑฑ
ฑฑบ          ณcChave --> chave de pesquisa para o arquivo de cabecalho    บฑฑ
ฑฑบ          ณcAlias --> Alias do arquivo de cabecalho                    บฑฑ
ฑฑบ          ณcAliasDet --> alias do arquivo de itens (detalhe)           บฑฑ
ฑฑบ          ณbChave --> chave de pesquisa para o arquivo itens (detalhe) บฑฑ
ฑฑบ          ณbCondic --> Bloco de Condicao para While (laco) do Detalhe  บฑฑ
ฑฑบ          ณbAvancReg --> Bloco de Codigo para avancar registro Detalhe บฑฑ
ฑฑบ          ณaLayout --> Array com Layout de Impressao (SAD/SAE)         บฑฑ
ฑฑบ          ณbPosiciona --> Bloco p/posicionar (no caso NF SF4)          บฑฑ
ฑฑบ          ณbProcCab --> Bloco p/processar apos layout de  Cabecalho    บฑฑ
ฑฑบ          ณbProcDet --> Bloco p/processar apos layout de  Detalhe      บฑฑ
ฑฑบ          ณbProcRoda --> Bloco p/processar apos layout de  Rodape      บฑฑ
ฑฑบ          ณnLinDet --> Quantas linhas possuem cada detalhe             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ImprCabItem(aPrint, cChave, cAlias, cAliasDet, bChave, bCondic, bAvancReg, aLayout, bPosiciona, bProcCab, bProcDet, bProcRoda, nLinDet, nMaxPag)

Local aPrintItens := {}
Local aRefNCM := {"A","B","C","D","E","F","G"}
Local aNCM := {}
Local cCodClFis := ""  // Codigo da Classifica็ใo Fiscal do Produto
Local cNCMSB1 := ""
Local nValTotProd := 0
Local nValTotServ := 0
Local cObsAux := ""

Private nNumPag := 1

//Reinicia controle de linha dos detalhes
nLinStep := 0  
nLinStpSrv 	:= 0 
lTroca:=.F.

DEFAULT bPosiciona 	:= {||.T.}
DEFAULT bProcCab		:= {||.T.}
DEFAULT bProcDet		:= {||.T.}
DEFAULT bProcRoda		:= {||.T.}
DEFAULT nLinDet 		:= 1
DEFAULT nMaxPag 		:= 99

If nMaxPag==0
	nMaxPag:=99
EndIf

dbSelectArea(cAlias)

If dbSeek(xFilial(cAlias)+cChave)

	Eval(bPosiciona)     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ cCFOPNF e cCFOPNFd - Seleciona os CFOPs dos itens da nota       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	

	If !Empty(cAliasDet)
		dbSelectArea(cAliasDet)
		
		If bChave != NIL .And. ValType(bChave) == "B" .And. ;
			bCondic != NIL .And. ValType(bCondic) == "B"
			dbSeek(xFilial(cAlias)+Eval(bChave))
			
			While &((cAlias)+"->"+(SubStr(cAlias,2,2)+"_FILIAL")) == xFilial(cAlias) .And. Eval(bCondic)
			
				If cCFOPNF == ""
					cCFOPNF := Eval(bCFOPItm)
					cCFOPNFd := AllTrim(Posicione("SFF",1,Eval(bCFOPItm),"FF_DESCRI"))
				Else	
	 				If !Eval(bCFOPItm) $ cCFOPNF
						cCFOPNF += "/" + Eval(bCFOPItm)
						cCFOPNFd += " / " + AllTrim(Posicione("SFF",1,Eval(bCFOPItm),"FF_DESCRI"))
					EndIf
				EndIf
				
				//Totais para produto e servi็o - por Daniel Matos - 29/05/08
				If Posicione("SB1",1,&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CODPROD")),"B1_TIPO") $ "6|7" //Servi็o
					nValTotServ += &((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_TOTAL"))
				Else
					nValTotProd += &((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_TOTAL"))
				EndIf
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ cCLFISCAL - Seleciona a Classificacao Fiscal dos itens da nota.    ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

				If cCLFISCAL == ""
					cCLFISCAL := Posicione("SB1",1,&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CODPROD")),"B1_CLFISC")
					cCodClFis := PadR(Posicione("SB1",1,&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CODPROD")),"B1_CLFISC"),2)
				Else
					// A comparacao se a Situa็ใo Tributaria do produto ja existe e realizada apenas com os dois primeiros digitos.
					// A legislacao diz que a Situacao Tributaria possui apenas 2 digitos
 					If !(PadR(Posicione("SB1",1,&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CODPROD")),"B1_CLFISC"),2)) $ cCodClFis
						cCLFISCAL += " " + Posicione("SB1",1,&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CODPROD")),"B1_CLFISC")
						cCodClFis += "/" + PadR(Posicione("SB1",1,&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CODPROD")),"B1_CLFISC"),2)
					EndIf
				EndIf

				//Somente para o Pedido de Compra
				If Type("cObsIte") <> "U"
					cObsAux:=&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_OBS"))
					cObsIte+="It"+&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_ITEM"))+"-"+AllTRIM(cObsAux)+" "
				EndIf
				
				Eval(bAvancReg)
				
			End
		EndIf
			
	EndIf
	
	AADD(aValTotServ,{nValTotServ})
	AADD(aValTotProd,{nValTotProd})

	Imp_Layout(aLayout, "1", aPrint[1], nLinDet)  //Cabecalho
	
	Eval(bProcCab)
	                       
	If !Empty(cAliasDet)
		dbSelectArea(cAliasDet)
		
		If bChave != NIL .And. ValType(bChave) == "B" .And. ;
			bCondic != NIL .And. ValType(bCondic) == "B"
			dbSeek(xFilial(cAlias)+Eval(bChave))
			
			While &((cAlias)+"->"+(SubStr(cAlias,2,2)+"_FILIAL")) == xFilial(cAlias) .And. Eval(bCondic)

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica o codigo da NCM para impressao              ณ
				//ณ por Daniel Matos 24/07/2008                          ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cNCMSB1:=Posicione("SB1",1,&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CODPROD")),"B1_NCM")
				If !Empty(cNCMSB1)
					If (nz := aScan(aNCM,{|x|x[2]==cNCMSB1})) > 0
						cCodNCM := aNCM[nz][1]
					Else
						If Len(aNCM) < 7
							cCodNCM := aRefNCM[Len(aNCM)+1]
							aAdd(aNCM,{cCodNCM,cNCMSB1})
						EndIf
					EndIf
				Else
					cCodNCM	:= " "
				EndIf
			
				Imp_Layout(aLayout, "2", aPrintItens, nLinDet, nMaxPag) //Detalhe
			
				Eval(bProcDet)
				
				Eval(bAvancReg)
				
			End
		EndIf
			
	EndIf
	
	If !Empty(aPrintItens)
		aAdd(aPrint[2], aPrintItens)
	EndIf
	
	dbSelectArea(cAlias)
	
	Imp_Layout(aLayout, "3", aPrint[3], nLinDet)  //Rodape
	
	Eval(bProcRoda)
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImprime_RelบAutor ณPaulo Carnelossi    บ Data ณ  10/05/04   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime relatorio a partir do array aPritn de acordo com    บฑฑ
ฑฑบ          ณnumero de linhas por pagina                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Imprime_Rel(aPrint, nLinPag)
Local aCabeca
Local aDetalhe
Local aRodape
Local nX, nZ
Local nLin := 0
Local nCol := 0
Local cExpressao := ""
Local bSort := { |x, y| 	StrZero(x[1],3)+StrZero(x[2],3) < ;
							StrZero(y[1],3)+StrZero(y[2],3) }

aCabeca := aPrint[1]
If ! Empty(aCabeca) 
	ASORT(aCabeca,,,bSort)
	For nX := 1 TO Len(aCabeca)
		nLin := aCabeca[nX][1]
		nCol := aCabeca[nX][2]
		cExpressao := aCabeca[nX][3]
		@ nLin, nCol pSay cExpressao  
	Next
Endif

If ! Empty(aPrint[2]) 
	aDetalhe := aPrint[2][1]
	If ! Empty(aDetalhe) 
		ASORT(aDetalhe,,,bSort)
		For nX := 1 TO Len(aDetalhe)
			nLin 		:= aDetalhe[nX][1]
			nCol 		:= aDetalhe[nX][2]
			cExpressao 	:= aDetalhe[nX][3]
			@ nLin, nCol pSay cExpressao  
		Next
	Endif
EndIf
	
aRodape := aPrint[3]
If ! Empty(aRodape) 
	ASORT(aRodape,,,bSort)
	For nX := 1 TO Len(aRodape)
		nLin := aRodape[nX][1]
		nCol := aRodape[nX][2]
		cExpressao := aRodape[nX][3]
		@ nLin, nCol pSay cExpressao  
	Next
Endif

//somente para imprimir todo o numero de linhas por pagina
@ nLinPag, nCol+Iif(cExpressao!=NIL,Len(cExpressao)+1,1) pSay ""

Return( NIL )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImprime_RelบAutor ณPaulo Carnelossi    บ Data ณ  10/05/04   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime relatorio a partir do array aPritn de acordo com    บฑฑ
ฑฑบ          ณnumero de linhas por pagina                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Imp_Rel_Pag(aPrint, nLinPag)
Local aCabeca
Local aDetalhe
Local aRodape
Local nX, nZ
Local nLin := 0, nLinAux := 0, nLinCab := 0, nColCab := 0
Local nCol := 0
Local nLinSoma := 0
Local cExpressao := "", cExpresCab := ""

Local bSort := { |x, y| 	StrZero(x[1],5)+StrZero(x[2],5) < ;
							StrZero(y[1],5)+StrZero(y[2],5) }							
Local lProxLin := .F.							

aCabeca := aPrint[1]
If ! Empty(aCabeca) 
	ASORT(aCabeca,,,bSort)
	For nX := 1 TO Len(aCabeca)
		nLin := aCabeca[nX][1]
		nCol := aCabeca[nX][2]
		cExpressao := aCabeca[nX][3]
		@ nLin+nLinSoma, nCol pSay cExpressao  
	Next
EndIf

If ! Empty(aPrint[2]) 
	aDetalhe := aPrint[2][1]
	If ! Empty(aDetalhe) 
		//ASORT(aDetalhe,,,bSort)
		//Fundamental para ordenar o aDetralhe e organizar o salto de pagina de acordo com o parametro do layout
 	    aSort(aDetalhe,,,{ |x, y|StrZero(x[4],5)+StrZero(x[1],5)+StrZero(x[2],5) < StrZero(y[4],5)+StrZero(y[1],5)+StrZero(y[2],5) })
		nLinAux := aDetalhe[1][1]
		For nX := 1 TO Len(aDetalhe)

			nLin 		:= aDetalhe[nX][1]
			nCol 		:= aDetalhe[nX][2]
			cExpressao 	:= aDetalhe[nX][3]			

			If nLinAux <> nLin
				lProxLin := .T.			
			EndIf
												
			//Pagina็ใo
			If lProxLin .And. nLin == nLinAux
				nLinSoma += nLinPag
				If ! Empty(aCabeca) 
					ASORT(aCabeca,,,bSort)
					For nZ := 1 TO Len(aCabeca)
						nLinCab := aCabeca[nZ][1]
						nColCab := aCabeca[nZ][2]
						cExpresCab := aCabeca[nZ][3]
						@ nLinCab+nLinSoma, nColCab pSay cExpresCab  
					Next
				EndIf
				lProxLin:=.F.
			EndIf
			
			@ nLin+nLinSoma, nCol pSay cExpressao
					
		Next
	Endif
EndIf
	
aRodape := aPrint[3]
If ! Empty(aRodape) 
	ASORT(aRodape,,,bSort)
	For nX := 1 TO Len(aRodape)
		nLin := aRodape[nX][1]
		nCol := aRodape[nX][2]
		cExpressao := aRodape[nX][3]
		@ nLin+nLinSoma, nCol pSay cExpressao  
	Next
Endif

//somente para imprimir todo o numero de linhas por pagina
@ nLinPag+nLinSoma, nCol+Iif(cExpressao!=NIL,Len(cExpressao)+1,1) pSay ""

Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProc_Rel   บAutor ณPaulo Carnelossi    บ Data ณ  23/09/03   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime detalhe do relatorio quando existir agrupamentos    บฑฑ
ฑฑบ          ณde acordo com aCond (array contendo blocos de codigos)      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Proc_Rel(aCond, nNivel)

AEVAL(aCond, {|cX, nX| Eval(aCond[nX][ANTES_LACO],nX) } ,  1,  nNivel)

//zerar contador
aCond[nNivel][6] := 0

While AvaliaCondicao(aCond, nNivel)

		Eval(aCond[nNivel][PROC_LACO], nNivel)
		
		If nNivel < Len(aCond)  // avanca para proximo nivel
			Proc_Rel(aCond, nNivel+1)
		EndIf	
	   
End

Eval(aCond[nNivel][DEPOIS_LACO],nNivel)

If nNivel > 1
	aCond[nNivel-1][6] += aCond[nNivel][6]
EndIf
						
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหออออออัออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณAvaliaCondicaoบAutor ณPaulo Carnelossi    บ Data ณ 23/09/03 บฑฑ
ฑฑฬออออออออออุออออออออออออออสออออออฯออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDesc.     ณavalia condicao while (auxiliar a funcao Proc_Rel()         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AvaliaCondicao(aCond, nNivel)
Local aAux := {}, lCond := .T., lRet := .T., nY

AEVAL(aCond,{|cX, nX| aAdd(aAux,lCond:=Eval(aCond[nX][COND_LACO], nX))}, 1, nNivel) 

For nY := 1 TO Len(aAux)
    If ! aAux[nY]
    	 lRet := .F.
    	 Exit
    EndIf
Next    

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpr_SubTot บAutor ณPaulo Carnelossi   บ Data ณ  23/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime linha de sub-total/total geral                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Impr_SubTot(nCol,cTexto,lAlinDir, cSinal, lImprTot, lImprLinSep, aQuant, aPict)
Local cString, cPict, nZ
nCol := If(nCol == NIL, 000, nCol)
lAlinDir := If(lAlinDir == NIL, .T., lAlinDir)
cTexto := If(cTexto == NIL, "Total", cTexto)
cSinal := If(cSinal == NIL, "-", cSinal)
lImprTot := If(lImprTot == NIL, .T., lImprTot)

If lImprTot
	li++
	cString  := Padr(cTexto,35,".")+": "
	For nZ := 1 TO Len(aQuant)
	    cPict  := Alltrim(If(Empty(aPict[nZ]), "@E 999,999,999.99", aPict[nZ]))
		cString += Transform(aQuant[nZ], cPict)+Space(2)
	Next
			
	If lAlinDir
		@ li, nCol Psay PadR(cString, 220-nCol)
	Else
		@ li, nCol Psay PadL(cString, 220-nCol)
	EndIf
	li++
EndIf	

If lImprLinSep
	@ li, nCol Psay Repl(cSinal,220-nCol)
	li++
EndIf	

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณQuebraTexto บAutor ณPaulo Carnelossi   บ Data ณ  02/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณQuebra o Texto de acordo com tamnho e separador informado   บฑฑ
ฑฑบ          ณdevolvendo um array com a string quebrada                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function QuebraTexto(cTexto, nTamanho, cSeparador, lMEN)
Local aString := {}
Local nTamAux
Local nPos
Local nCtd
Local nTamOri
Local cAuxTexto
Local nCtdAux
Local cVarAux
Local nVarAux
Local nI
Local lOK

Default cTexto := ""
Default nTamanho := 0
Default lMEN := .F.

nTamOri := Len(cTexto)
nTamAux := nTamanho

If Len(Trim(cTexto)) > 0

   If Len(Trim(cTexto)) <= nTamanho

      If Len(Trim(cTexto)) > 0
	      aAdd(aString, AllTrim(cTexto) )
      EndIf

   Else
	
		If (nPos := At(cSeparador, cTexto)) != 0 //Localiza o cSeparador e retorna o seu ํndice dentro de cTexto
		   
			For nCtd := 1 TO nTamOri STEP nTamAux
		
				cAuxTexto := Subs(cTexto, nCtd, nTamanho)
			
			   If nCtd+nTamanho < nTamOri
				   While Len(Subs(cAuxTexto, Len(cAuxTexto), 1)) > 0 .And. ;
				   				Subs(cAuxTexto, Len(cAuxTexto), 1) <> cSeparador
				   
			   		cAuxTexto := Subs(cAuxTexto, 1, Len(cAuxTexto)-1)
			   		
			      End
			   EndIf
			      
		      If Len(cAuxTexto) > 0
			      cAuxTexto 	:= Subs(cTexto, nCtd, Len(cAuxTexto))
			      nTamAux 		:= Len(cAuxTexto)
		      Else
		      	cAuxTexto := Subs(cTexto, nCtd, nTamanho)
			      nTamAux 		:= nTamanho
		      EndIf
		
		      If Len(Trim(cAuxTexto)) > 0
		      		If !lMEN
		      			aAdd(aString, AllTrim(cAuxTexto))
		      		Else
			      		nVarAux	:= Bin2W(Subs(cAuxTexto, 1, 1) + " ")
			      		If (nPosi := At(cSeparador, cAuxTexto)) > 1 .And. nVarAux != 8205 .And. nVarAux != 8202
			      			 aAdd(aString, AllTrim(cAuxTexto))
			      		Else //Valida็ใo para Enter nas mensagens
			      			For nCtdAux := nCtd TO nTamOri
			      				cAuxTexto 	:= Subs(cTexto, nCtdAux, nTamOri)
			      				cVarAux	:= Subs(cAuxTexto, 1, 1)
			      				nVarAux	:= Bin2W(cVarAux + " ")
			      				If cVarAux != " " .And. nVarAux != 8205 .And. nVarAux != 8202 // != de espa็o, [CR] e [LF]
			      					For nI := 1 TO Len(AllTrim(cAuxTexto)) - 1
			      						nVarAux	:= Bin2W(Subs(cAuxTexto, nI, 1) + " ")
			      						If nVarAux == 8205 // == เ [CR]
			      							lOK := .T.
			      							Exit
			      						Else
			      							lOK := .F.
			      						EndIf
			      					Next
			      					If lOK
			      						aAdd(aString, AllTrim(Subs(cAuxTexto, 1, nI - 1)))
			      						nCtdAux	+= nI
			      					Else
			      						aAdd(aString, AllTrim(cAuxTexto))
			      						nCtd 	:= nCtdAux + Len(Alltrim(cAuxTexto)) - 1
			      						Exit		      						
			      					EndIf
			      				EndIf
			      			Next
			      		EndIf
			      	EndIf
		      EndIf
		   Next
		
		Else
		
			For nCtd := 1 TO nTamOri STEP nTamanho
			   If Len(Subs(cTexto, nCtd, nTamanho)) > 0 
			      If Len(Trim(Subs(cTexto, nCtd, nTamanho))) > 0
						aAdd(aString, AllTrim(Subs(cTexto, nCtd, nTamanho)))
					EndIf	
				EndIf	
			Next
		
		EndIf
		
	EndIf
Else
	aAdd(aString, Space(nTamanho))	
EndIf

Return aString
