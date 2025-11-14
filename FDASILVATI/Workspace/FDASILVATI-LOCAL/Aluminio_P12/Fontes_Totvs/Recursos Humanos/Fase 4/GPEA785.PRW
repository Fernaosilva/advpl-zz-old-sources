#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "GPEA785.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GPEA785  ³ Autor ³ Marcos Kato 			³ Data ³ 02.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Parametro de Calculo Balanco Social 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³  Data  ³ FNC  ³         Motivo da alteracao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Emerson      ³30/06/11³012509³Atender a Nova Interface Totvs 11.5      ³±±
±±³Campos	    ³        ³ /2011³utilizando a funcao MsAdvSize( p/        ³±±
±±³             ³        ³	    ³flexibilidade  da tela de acordo         ³±±
±±³             ³        ³      ³com a resolucao).               	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/       

Function GPEA785()               
Local cAlias     := Alias()                  
Local oDlg
Local aButtons	:= {}
Local lTela		:= .T.	
Local bConf		:= {}
Local bCanc	 	:= {}               
Local cOS:=" ",cRT:=" "             
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aAdv1Size		:= {}
Local aInfo1AdvSize	:= {}
Local aObj1Size		:= {}	
Local aObj1Coords 	:= {}
	
Local aAdv2Size		:= {}
Local aInfo2AdvSize	:= {}
Local aObj2Size		:= {}	
Local aObj2Coords 	:= {}
	
Local aAdv3Size		:= {}
Local aInfo3AdvSize	:= {}
Local aObj3Size		:= {}	
Local aObj3Coords 	:= {}

Private oFont,oFont2,oCPES1,oCPES2,oCPESBtn1
Private lChkCPES1	:= .T.  ,lChkCPES2   := .F.
Private cCPES1		:= ""   ,cCPES2		 := "" , cCboCPES	:= ""	
Private aCPES1      := {}   ,aCPES2      := {} , aCboCPES	:= {}	
Private oCboCPES,oChkCPES1,oChkCPES2,oBtn1,oBtn2,oBmp	 		
DEFINE FONT oFont   NAME "Arial" SIZE 0,-13 BOLD
DEFINE FONT oFont2  NAME "Arial" SIZE 0,-13


bConf	 	:= { ||(MsgRun(STR0001,STR0002, {||GravParBS(aCPES1,aCPES2)}),Iif(MsgNoYes(STR0044,STR0045),;
(lTela:=.T.,IIF(lChkCPES1,MontComb("1"),MontComb("2")),MontaLbx(aCPES1,aCPES2,oCPES1,oCPES2,.T.)),(oDlg:End(),lTela:=.F.)))}//Deseja continuar parametrizacao#Atencao    

bCanc	 	:= { ||oDlg:End(),lTela:=.F.}

aCboCPES	 := {STR0003,STR0004,STR0005,STR0006,STR0007,STR0008,STR0009}
//#Selecione#1-Custos com o Pessoal#2-Amortizacoes do Exercicio#3-Provisoes do Exercicios#4-Custos e perdas financeiras"
//#5-Imposto sobre o Rendimento#6-Resultado Liquido do Exercicio

Aadd(aCPES1,{"","","",""})  
Aadd(aCPES2,{"","","",""})


Do While lTela

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
	aAdd( aObjCoords , { 000 , 040 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )	
	aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
	aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )
	
	aAdv1Size    := aClone(aObjSize[1])
	
	aInfo1AdvSize    := { aAdv1Size[2] , aAdv1Size[1] , aAdv1Size[4] , aAdv1Size[3] , 2 , 2 }
	aAdd( aObj1Coords , { 030 , 000 , .T. , .T. } )
	aAdd( aObj1Coords , { 002 , 000 , .F. , .T. } )
	aAdd( aObj1Coords , { 070 , 000 , .T. , .T. } )
	aObj1Size := MsObjSize( aInfo1AdvSize , aObj1Coords, .T., .T. )

	aAdv2Size    := aClone(aObjSize[2])

	aInfo2AdvSize    := { aAdv2Size[2] , aAdv2Size[1] , aAdv2Size[4] , aAdv2Size[3] , 2 , 2 }
	aAdd( aObj2Coords , { 050 , 000 , .T. , .T. } )
	aAdd( aObj2Coords , { 020 , 000 , .F. , .T. } )
	aAdd( aObj2Coords , { 050 , 000 , .T. , .T. } )
	aObj2Size := MsObjSize( aInfo2AdvSize , aObj2Coords, .T., .T. )


	aAdv3Size    := aClone(aObjSize[3])

	aInfo3AdvSize    := { aAdv3Size[2] , aAdv3Size[1] , aAdv3Size[4] , aAdv3Size[3] , 2 , 2 }
	aAdd( aObj3Coords , { 050 , 000 , .T. , .T., .T. 	} )
	aAdd( aObj3Coords , { 020 , 000 , .F. , .T. 		} )
	aAdd( aObj3Coords , { 050 , 000 , .T. , .T., .T. 	} )
	aObj3Size := MsObjSize( aInfo3AdvSize , aObj3Coords, .T., .T. )


DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0010) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL//Definicao de Regras para Calculo do Balanco Social 
	//===============================================================================================================================================
	//Custos Gerais e Custos Pessoal
	//===============================================================================================================================================
	@ aObj1Size[1,1]   , aObj1Size[1,2] TO aObj1Size[1,3],aObj1Size[1,4] LABEL STR0011 PIXEL OF oDlg//Custos  
	@ aObj1Size[1,1]+10, aObj1Size[1,2] +15 CheckBox oChkCPES1 Var lChkCPES1 Prompt STR0012   Size 048,008   PIXEL OF oDlg ;//Custo Geral 
	ON CLICK(Iif(lChkCPES1,(lChkCPES2:=.F.,MontComb("1")),(lChkCPES2:=.T.,MontComb("2"))),oCboCPES:Refresh(),oChkCPES2:Refresh(),MontaLbx(aCPES1,aCPES2,oCPES1,oCPES2,.F.))
	@ aObj1Size[1,1]+20, aObj1Size[1,2] +15 CheckBox oChkCPES2 Var lChkCPES2 Prompt STR0013 Size 048,008   PIXEL OF oDlg ;//Custos Pessoal
	ON CLICK(Iif(lChkCPES2,(lChkCPES1:=.F.,MontComb("2")),(lChkCPES1:=.T.,MontComb("1"))),oCboCPES:Refresh(),oChkCPES1:Refresh(),MontaLbx(aCPES1,aCPES2,oCPES1,oCPES2,.F.))
	
	@ aObj1Size[3,1], aObj1Size[3,2] TO aObj1Size[3,3],aObj1Size[3,4] LABEL STR0014 PIXEL OF oDlg//Tipo de Custos
	@ aObj1Size[3,1]+10, aObj1Size[3,2]+10 ComboBox oCboCPES Var cCboCPES Items aCboCPES Size aObjSize[2,3]+10,010  PIXEL OF oDlg;  //257
	ON CHANGE MontaLbx(aCPES1,aCPES2,oCPES1,oCPES2,.F.)
	  
  	@ aObj2Size[1,1], aObj2Size[1,2] 	TO aObj2Size[1,3],aObj2Size[1,4] LABEL "" 	PIXEL OF oDlg
 	@ aObj2Size[3,1], aObj2Size[3,2] 	TO aObj2Size[3,3],aObj2Size[3,4] LABEL "" 	PIXEL OF oDlg
	
  	@ aObj2Size[1,1]+5, aObj2Size[1,2]+30 SAY OemToAnsi(STR0015) SIZE 150,07  PIXEL OF oDlg FONT oFont COLOR CLR_BLUE //##"Contas Contabeis Disponiveis Para Selecao"
	@ aObj2Size[3,1]+5, aObj2Size[3,2]+30 SAY OemToAnsi(STR0016) SIZE 150,07  PIXEL OF oDlg FONT oFont COLOR CLR_BLUE //##"Contas Contabeis Selecionadas Para Geracao"
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta ListBox aCPES1 e aCPES2 para selecao conta contabil    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ aObj3Size[1,1], aObj3Size[1,2] LISTBOX oCPES1 VAR cCPES1 FIELDS HEADER  OemtoAnsi(STR0017),;  //Conta Contabil
													  OemtoAnsi(STR0018);   //Descricao
 	COLSIZES 20,40;
   	SIZE aObj3Size[1,3], aObj3Size[1,4] PIXEL OF oDlg 
          
	oCPES1:SetArray(aCPES1)
	oCPES1:nFreeze := 1
	oCPES1:bLine   := { ||  {  aCPES1[oCPES1:nAt,3],aCPES1[oCPES1:nAt,4] }}
	
	@ aObj3Size[3,1], aObj3Size[3,2] LISTBOX oCPES2 VAR cCPES2 FIELDS HEADER STR0048,STR0049, OemtoAnsi(STR0017),; //Conta Contabil
	    										                  OemtoAnsi(STR0018);  //Descricao
 	COLSIZES 	03,03,20,40;
    SIZE aObj3Size[3,3],aObj3Size[3,4] ON DBLCLICK aCPES2:=SelItem(oCPES2:nAt,oCPES2:ColPos,aCPES2),oCPES2:Refresh() PIXEL OF oDlg 
	oCPES2:SetArray(aCPES2)              //160,70 
	oCPES2:bLine    := { || {LoadBitmap( GetResources(),aCPES2[oCPES2:nAt,1]),LoadBitmap( GetResources(),aCPES2[oCPES2:nAt,2]),aCPES2[oCPES2:nAt,3],aCPES2[oCPES2:nAt,4]}}
    
	//Mover a CC Selecionada para a Geracao
   	@ aObj3Size[2,3]+30,(aObj3Size[2,2]*2)+10  BTNBMP oBtn1 RESOURCE "NEXT"  SIZE 25,25 DESIGN ACTION MoveLbx(@aCPES1,@aCPES2,@oCPES1,@oCPES2,1,4) PIXEL OF oDlg
	oBtn1:CTOOLTIP := STR0019 
	//Mover a CC Selecionada para a Selecao
	@ aObj3Size[2,3]+60,(aObj3Size[2,2]*2)+10 BTNBMP oBtn2 RESOURCE "PREV"   SIZE 25,25 DESIGN ACTION MoveLbx(@aCPES2,@aCPES1,@oCPES2,@oCPES1,1,4) PIXEL OF oDlg
	oBtn2:CTOOLTIP := STR0020 
      
	//BR_VERDE                                                                              
	@ aObjSize[4,1],aObjSize[4,2] BITMAP oBmp RESOURCE STR0023 		SIZE 10,10 NOBORDER  PIXEL OF oDlg
	//BR_VERMELHO
	@ aObjSize[4,1]+10,aObjSize[4,2] BITMAP oBmp RESOURCE STR0024    	SIZE 10,10 NOBORDER  PIXEL OF oDlg

	//Habilitado   	
	@ aObjSize[4,1],aObjSize[4,2]+15  SAY OemToAnsi(STR0021)   SIZE 150,07  PIXEL OF oDlg FONT oFont2 COLOR CLR_BLACK 
	@ aObjSize[4,1],aObjSize[4,2]+120 SAY OemToAnsi(STR0048+"-"+STR0046+"("+STR0013+")")   			SIZE 150,08  PIXEL OF oDlg FONT oFont COLOR CLR_BLUE //Habilitado 
	//Desabilitado	
	@ aObjSize[4,1]+10,aObjSize[4,2]+15  SAY OemToAnsi(STR0022)   SIZE 150,07  PIXEL OF oDlg FONT oFont2 COLOR CLR_RED   
	@ aObjSize[4,1]+10,aObjSize[4,2]+120 SAY OemToAnsi(STR0049+"-"+STR0047+"("+STR0013+")")   	SIZE 150,08  PIXEL OF oDlg FONT oFont COLOR CLR_BLUE //Habilitado
            

ACTIVATE MSDIALOG oDlg CENTERED ON INIT ( EnchoiceBar(oDlg, bConf, bCanc, NIL , aButtons ) ) 
End

dbSelectArea(cAlias)

Return(.T.)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravParBS  ³ Autor ³ Marcos Kato           ³ Data ³ 03.09.08³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava conteudo do listboxda geracao e exclui o que esta no  ³±±
±±³          ³conteudo do listbox da selecao na tabala parametro BS.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Portugal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GravParBS(aLbx1,aLbx2)
Local nCont:=0     
Local cTipCus:="", cCodCus:="",cStatus:=""
cTipCus:=Iif(lChkCPes1,"G","P")
cCodCus:=Substr(oCboCPES:aItems[oCboCPES:nAt],1,1)

If cCodCus!="S"
	For nCont:=1 To LEn(aLbx2)        
		DbSelectArea("RGQ")
		RGQ->(dbsetOrder(1))
		RGQ->(dbGoTop())	
		If cTipCus=="G"
			If aLbx2[nCont][1]==STR0023//Habilitado
				cStatus:="3"
			ElseIf aLbx2[nCont][1]==STR0024 //Desabilitado
				cStatus:="4"
			Endif			
		Else
			If aLbx2[nCont][1]==STR0023.And. aLbx2[nCont][2]==STR0024//Orgao Social
				cStatus:="1"
			ElseIf aLbx2[nCont][1]==STR0024 .And. aLbx2[nCont][2]==STR0023//Restantes trabalhadores
				cStatus:="2"
			ElseIf aLbx2[nCont][1]==STR0023 .And. aLbx2[nCont][2]==STR0023//Ambos		
				cStatus:="3"
			ElseIf aLbx2[nCont][1]==STR0024 .And.aLbx2[nCont][2]==STR0024//Nenhum		
				cStatus:="4"
			Endif  
		Endif	             
		Begin Transaction		
		If DbSeek(xFilial("RGQ")+cTipCus+cCodCus+aLbx2[nCont][3])//RGQ_FILIAL+RGQ_ITEM+RGQ_TIPITE+RGQ_CODIGO
		    Reclock("RGQ",.F.)           
	    Else
	    	Reclock("RGQ",.T.)               
	   		RGQ->RGQ_FILIAL:=xFilial("RGQ")
			RGQ->RGQ_ITEM:=cTipCus
			RGQ->RGQ_TIPITE:=cCodCus
			RGQ->RGQ_CODIGO:=aLbx2[nCont][3]
	    Endif                               
		RGQ->RGQ_STAITE:=cStatus
		RGQ->(MsUnLock())
		End Transaction
	Next        
	
	For nCont:=1 To LEn(aLbx1) 
		DbSelectArea("RGQ")
		RGQ->(dbsetOrder(1))
		RGQ->(dbGoTop())	
	
		If DbSeek(xFilial("RGQ")+cTipCus+cCodCus+aLbx1[nCont][3])//RGQ_FILIAL+RGQ_ITEM+RGQ_TIPITE+RGQ_CODIGO
		Begin Transaction
		    Reclock("RGQ",.F.)           
		    DbDelete()
			RGQ->(MsUnLock())
		end Transaction	
		Endif	
	Next
Endif
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fMoveLbx ³ Autor ³ Emerson Rosa de Souza ³ Data ³ 12.03.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move verbas de um Listbox para o outro                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nLBx        - Indica o LisBox origem                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MoveLbx(aLbxOrig,aLbxDest,oLbxOrig,oLbxDest,nNroCpoInd,nLiLbx)
Local nPosCod, cCpoChave

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retornar se ListBox vazio  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aLbxOrig) == 0 .Or. (Len(aLbxOrig) == 1 .And. Empty(aLbxOrig[1,nNroCpoInd]))
	Return .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo chave para posicionar o elemento selecionado           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCpoChave := aLbxOrig[oLbxOrig:nAt,nNroCpoInd]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso a ListBox destino esteja vazia, exclui o elemento vazio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aLbxDest) == 1 .And. Empty(aLbxDest[1,nNroCpoInd])
	Adel(aLbxDest,1)
	ASize(aLbxDest,Len(aLbxDest)-1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui na ListBox destino e exclui da origem                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aLbxDest, aLbxOrig[oLbxOrig:nAt])
Adel(aLbxOrig,oLbxOrig:nAt)
ASize(aLbxOrig,Len(aLbxOrig)-1)

aSort(aLbxOrig,,,{|x,y| x[nNroCpoInd] < y[nNroCpoInd] })
aSort(aLbxDest,,,{|x,y| x[nNroCpoInd] < y[nNroCpoInd] })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o ListBox destino na verba movida a partir da orig.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCod := Ascan(aLbxDest, { |x| x[nNroCpoInd] == cCpoChave })
If nPosCod > 0
	oLbxDest:nAt     := nPosCod
	oLbxDest:nRowPos := nLiLbx  //Ultima linha da ListBox apresentada em tela
	oLbxOrig:nAt     := Min(oLbxOrig:nAt, Len(aLbxOrig))
	oLbxDest:nAt     := Min(oLbxDest:nAt, Len(aLbxDest))
EndIf

oLbxOrig:Refresh(.T.)
oLbxDest:Refresh(.T.)

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SELITEM  ³ Autor ³ marcos kato           ³ Data ³ 03.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca itens da ListBox						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Portugal                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SelItem(nAt,ColPos,aArray)
If lChkCPES1         
	aArray[nAt,1] := If(aArray[nAt,1] ==STR0023, STR0024,STR0023)
	aArray[nAt,2] := If(aArray[nAt,2] ==STR0023, STR0024,STR0023)
Else
	aArray[nAt,ColPos] := If(aArray[nAt,ColPos] ==STR0023, STR0024,STR0023)
Endif
Return aArray


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MONTAlbx ³ Autor ³ Marcos Kato           ³ Data ³ 03.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que atualiza o listbox da geracao e selecao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Portugal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaLbx(aLbx1,aLbx2,oLbx1,oLbx2,lNew)
Local cQuery:="",cTipCus:="",cCodCus:=""

cTipCus:=Iif(lChkCPES1,"G","P")
cCodCus:=Substr(oCboCPES:aItems[oCboCPES:nAt],1,1)
If cCodCus=="S" .Or. lNew
	aLbx1 := {}  
	aLbx2 := {}
	
	Aadd(aLbx1,{" "," "," "," "})
	Aadd(aLbx2,{" "," "," "," "})		
Else	
	cQuery:="SELECT COALESCE(RGQ_CODIGO,'')EXISTRGQ,COALESCE(RGQ_STAITE,'') CUSTO,CT1_CONTA CONTA,CT1_DESC01 DESCR "
	cQuery+="FROM "+RetSqlName("CT1")+" CT1 "
	cQuery+="LEFT JOIN "+RetSqlName("RGQ")+" RGQ ON "
	cQuery+="RGQ_CODIGO=CT1_CONTA " 
	cQuery+="AND RGQ_ITEM = '"+cTipCus+"' "
	cQuery+="AND RGQ_TIPITE = '"+cCodCus+"' "
	cQuery+="AND RGQ.D_E_L_E_T_='' 
	cQuery+="WHERE CT1.D_E_L_E_T_='' "
	cQuery+="AND CT1_FILIAL='"+xFilial("CT1")+"' "
	cQuery+="ORDER BY CT1_CONTA"
	
	aLbx1 := {}  
	aLbx2 := {}
		
	cQuery := ChangeQuery(cQuery)
		
	If Select("TRAB")>0
		DbSelectArea("TRAB")
		TRAB->(DbCloseArea())
	Endif
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRAB",.F.,.T.)
	DbSelectArea("TRAB")
	TRAB->(dbGoTop())
	If TRAB->(!Eof())
		Do While TRAB->(!Eof())
			If Empty(TRAB->EXISTRGQ) 
				Aadd(aLbx1,{STR0023,STR0023,TRAB->CONTA,TRAB->DESCR})  
			ElseIf lChkCPES1         
				If TRAB->CUSTO=='3'
					Aadd(aLbx2,{STR0023,STR0023,TRAB->CONTA,TRAB->DESCR})  			
				Else
					Aadd(aLbx2,{STR0024,STR0024,TRAB->CONTA,TRAB->DESCR})  			
				Endif
			Else     
				If TRAB->CUSTO=='1'
					Aadd(aLbx2,{STR0023,STR0024,TRAB->CONTA,TRAB->DESCR})  
				ElseIf TRAB->CUSTO=='2'
					Aadd(aLbx2,{STR0024,STR0023,TRAB->CONTA,TRAB->DESCR})  
				ElseIf TRAB->CUSTO=='3'
					Aadd(aLbx2,{STR0023,STR0023,TRAB->CONTA,TRAB->DESCR}) 
				ElseIf TRAB->CUSTO=='4'				 
					Aadd(aLbx2,{STR0024,STR0024,TRAB->CONTA,TRAB->DESCR})  				
				Endif			
			Endif	
			TRAB->(DbSkip())
		End  
	Endif	
Endif
If Len(aLbx1)==0          
	Aadd(aLbx1,{" "," "," "," "})
Endif	

If Len(aLbx2)==0          
	Aadd(aLbx2,{" "," "," "," "})
	oLbx1:nAt:=1
Endif	

oLbx1:SetArray(aLbx1)
oLbx1:nFreeze := 1
If oLbx1:nAt==0
	oLbx1:nAt:=1   
Endif
oLbx1:bLine   := { ||  {  aLbx1[oLbx1:nAt,3],aLbx1[oLbx1:nAt,4] }}
oLbx1:Refresh()

oLbx2:SetArray(aLbx2)
oLbx2:nFreeze := 1
If oLbx2:nAt==0
	oLbx2:nAt:=1   
Endif
oLbx2:bLine   := { ||  { aLbx2[oLbx2:nAt,1],aLbx2[oLbx2:nAt,2],aLbx2[oLbx2:nAt,3],aLbx2[oLbx2:nAt,4] }}
oLbx2:Refresh()
    

Return Nil
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MONTCOMB   ³ Autor ³ Marcos Kato           ³ Data ³ 03.09.08³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que monta o combobox que contem os tipos do custo    ³±±
±±³          ³geral ou do custo pessoal       							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Portugal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MontComb(cOpc)
If cOpc=="1"
	oCboCPes:aItems:={STR0003,STR0004,STR0005,STR0006,STR0007,STR0008,STR0009}
	//#Selecione#1-Custos com o Pessoal#2-Amortizacoes do Exercicio#3-Provisoes do Exercicios#4-Custos e perdas financeiras"
	//#5-Imposto sobre o Rendimento#6-Resultado Liquido do Exercicio
Else  
    oCboCPes:aItems:={STR0003,STR0025,STR0026,STR0027,STR0028,STR0029,STR0030,STR0031,STR0032}
    //Selecione#1-Salario Base#2-Subsidios e Premios Regulares#3-Subsidios e Premios Irregulares
	//#4-Pagamentos em Generos#5-Encargos Legais,Convencionais e Facultativo#6-Outros Custos de Carater Social
	//#4-Pagamentos em Generos#5-Encargos Legais,Convencionais e Facultativo#6-Outros Custos de Carater Social
	//#7-Custos com a Formacao Profissional#8-Outros Custos com o pessoal
Endif              

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ENCSOCBS   ³ Autor ³ Marcos Kato           ³ Data ³ 04.09.08³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que seleciona os Tipos de encargos de protecao social³±±
±±³          ³de uma derteminada verba.       							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Portugal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function EncSocBS()
Local n
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0033//"Encargos Protecao Social"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "LBOK" )
Local oNo      := LoadBitmap( GetResources(), "LBNO" )
Local oChk     := Nil
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Private oESCDSE ,oESCNAE
Private lChk     := .F.

Private aESCDSE := {},aESCNAE := {}
Private cRet:=""

aAdd( aESCDSE, { lMark,"A-"+STR0034})//Complementos de Subsidio por Doenca Profissional
aAdd( aESCDSE, { lMark,"B-"+STR0035})//Complementos de Pensoes de Velhice, de invalidez e de Sobrevivencia
aAdd( aESCDSE, { lMark,"C-"+STR0036})//Complementos deOutras Prestacoes de Seguranca Social

aAdd( aESCNAE, { lMark,"D-"+STR0034})//Complementos de Subsidio por Doenca Profissional
aAdd( aESCNAE, { lMark,"E-"+STR0035})//Complementos de Pensoes de Velhice, de invalidez e de Sobrevivencia
aAdd( aESCNAE, { lMark,"F-"+STR0036})//Complementos deOutras Prestacoes de Seguranca Social

aAdvSize	:= MsAdvSize( , .T., 390)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
aAdd( aObjCoords , { 000 , 050 , .T. , .T., .T. } )
aAdd( aObjCoords , { 000 , 050 , .T. , .T., .T. } )
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )

DEFINE MSDIALOG oDlg TITLE cTitulo FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] PIXEL
   
@ aObjSize[1,1],aObjSize[1,2] LISTBOX oESCDSE VAR cVar FIELDS HEADER ;
   " ", STR0037 ;//Diretamente Suportados pela Empresa
   SIZE aObjSize[1,3],aObjSize[1,4] OF oDlg PIXEL ON dblClick(aESCDSE[oESCDSE:nAt,1] := !aESCDSE[oESCDSE:nAt,1],oESCDSE:Refresh())
oESCDSE:Lhscroll:=.F.//Desabilita o scroll horizontal    
oESCDSE:LVscroll:=.F.//Desabilita o scroll Vertical 
oESCDSE:SetArray( aESCDSE )
oESCDSE:bLine := {|| {Iif(aESCDSE[oESCDSE:nAt,1],oOk,oNo),;
                          aESCDSE[oESCDSE:nAt,2]}}


@ aObjSize[2,1],aObjSize[2,2] LISTBOX oESCNAE VAR cVar FIELDS HEADER ;
   " ", STR0038 ;//Nao Administrados pela Empresa
   SIZE aObjSize[2,3],aObjSize[2,4] OF oDlg PIXEL ON dblClick(aESCNAE[oESCNAE:nAt,1] := !aESCNAE[oESCNAE:nAt,1],oESCNAE:Refresh())
oESCNAE:Lhscroll:=.F.//Desabilita o scroll horizontal    
oESCNAE:LVscroll:=.F.//Desabilita o scroll Vertical 
oESCNAE:SetArray( aESCNAE )
oESCNAE:bLine := {|| {Iif(aESCNAE[oESCNAE:nAt,1],oOk,oNo),;
                       aESCNAE[oESCNAE:nAt,2]}}
	 
@ aObjSize[3,1],aObjSize[3,2] CHECKBOX oChk VAR lChk PROMPT STR0039 SIZE 60,007 PIXEL OF oDlg ;//Marca/Desmarca  
         ON CLICK(aEval(aESCDSE,{|x| x[1]:=lChk}),aEval(aESCNAE,{|x| x[1]:=lChk}),oESCNAE:Refresh(),oESCDSE:Refresh())

DEFINE SBUTTON FROM aObjSize[3,1],aObjSize[3,4]-25 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER

For n:=1 To Len(aESCDSE)
	If aESCDSE[n][1]
		cRet+=Substr(aESCDSE[n][2],1,1)        
	Endif	
Next    

For n:=1 To Len(aESCNAE)
	If aESCNAE[n][1]
		cRet+=Substr(aESCNAE[n][2],1,1)        
	Endif	
Next    



M->RV_ESOCBS:=cRet
Return  
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CONTIDO   ³ Autor ³ Marcos Kato           ³ Data ³ 04.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que efetua validacao do conteudo do Valor passado com³±±
±±³          ³o valor que foi definido        							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Funcao Generica                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CONTIDO(cValor,cConteudo)
Local lRet:=.T.
Local nCont:=0 
Local cValCont:=""
If !Empty(cValor)
	For nCont:=1 To Len(Alltrim(cValor))
		If Substr(Alltrim(cValor),nCont,1)$cConteudo
			lRet:=.T.
		Else              
			cValCont:=Substr(Alltrim(cValor),nCont,1)
			If Empty(cValCont)
            	cValCont:=STR0040//Vazio
			Endif
			MsgAlert(STR0041+" "+cValCont+" "+STR0042+cConteudo,STR0043)//Valor#nao esta contido nos Valores#Verifique!!!
			lRet:=.F.
			Exit
		Endif
	Next
Endif	
Return lRet