#INCLUDE "PROTHEUS.CH"  
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWMSA003   บAutor  ณRobson William      บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonitor do processo de embalagem                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Etilux                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function WMSA003()
Local 	aCores 	:= {{	'PCA->PCA_STATUS=="1"', 'BR_VERMELHO'  ,"Nใo Iniciado"},;
					{ 	'PCA->PCA_STATUS=="2"', 'BR_AMARELO' 	,"Em Andamento"},;
					{ 	'PCA->PCA_STATUS=="3"', 'BR_VERDE' 		,"Finalizado"}} 
Private aRotina  := {	{"Pesquisa" ,"AxPesqui"	,0,1},;
						{"Monitor"	,"U_WMSA03BMon",0,2},;
						{"Legenda"	,"U_WMSA03BLeg",0,2},;
						{"Relatorio","U_WMSA03",0,2}}


DbSelectArea("PCA")                                                                                                                                                                                                                                    
PCA->(DbGoTop())
mBrowse( 6,1,22,75,"PCA",,,,,, aCores, , , ,{|x|TimerBrw(x)})      	    
Return

Static Function TimerBrw(oMBrowse)
Local oTimer
DEFINE TIMER oTimer INTERVAL 1000 ACTION TmBrowse(GetObjBrow(),oTimer) OF oMBrowse
oTimer:Activate()
Return .T.

Static Function TmBrowse(oObjBrow,oTimer)
oTimer:Deactivate()
oObjBrow:Refresh()
oTimer:Activate()
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWMSA03BMonบAutor  ณFabrica de Software บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonitor do processo de embalagem                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function WMSA03BMon()
Local aAdvSize	:= MsAdvSize( NIL , .f.) 
Local nSerie1	:= 0               
Local nSerie2	:= 0
Local aButtons	:= {}
Local oDlg, oGetDados, oTimer

Private nLbx	:= 0
Private aLbx	:= {} 
Private nLbx1	:= 0
Private aLbx1	:= {}
Private nLbx2	:= 0
Private nTQtde	:= 0
Private nTEmb	:= 0                     
Private nTPed	:= 0
Private nTAnd	:= 0
Private nTEnc	:= 0
Private nLbx3	:= 0
Private aLbx3	:= {}
Private oPasta, oLbx, oLbx1, oLbx2,aLbx2, oLbx3
Private lPrimeiraVez := .T.

DEFINE MSDIALOG oDlg TITLE "Monitor de Embalagens" FROM aAdvSize[7],0 To aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 
	oPasta			:= TFolder():New(000,000,{"Embalagem","Volumes"},{},oDlg,,,,.T.,.F.,392,244,)
	oPasta:align 	:= CONTROL_ALIGN_ALLCLIENT  
	oPasta:bSetOption := {|nAtu| MudaPasta(oTimer,@nSerie1,nAtu)}

	aAdd(aButtons, {'AVGBOX1', {|| fEstEmb()    } , "Estornar Embalagem","Est.Conf."  } )
	aAdd(aButtons, {'ALT_CAD', {|| fEstEnd()    } , "Estornar Endere็amento","Est.End."  } )
    aAdd(aButtons, {'NCO'    , {|| fExcProd()   } , "Excluir Produto da Embalagem","Exc.Produto"  } )
    aAdd(aButtons, {'ESTOMOVI',{|| fEstVolu()   } , "Estonar a Conferencia de Embarque","Est.Conf.Volume"  } )
    aAdd(aButtons, {'DEVOLNF', {|| fEstTotEmb() } , "Estorno Total das Embalagens","Est.Emb.Total"   } )
    aAdd(aButtons, {'DESTINOS',{|| fEstTotEnd() } , "Estorno Total dos Enderecamentos","Est.End.Total."  } )
    
	EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons)
	
   //PASTA 1 
	RegToMemory( "PCA",.F.)   
	oEnc01:= MsMGet():New("PCA"  ,,2 , , , ,/*aCpoEnch*/ ,{0,0,40,117},/*aAlterEnch*/,/*nModelo*/ 3,/*nColMens*/,/*cMensagem*/,/*cTudoOk*/,oPasta:aDialogs[1],/*lF3*/,/*lMemoria*/, ,,/*lNoFolder*/,/*lProperty*/)			
	oEnc01:oBox:align := CONTROL_ALIGN_TOP 
	//LISTA CARGAS/PEDIDOS
	@ 28,10 LISTBOX oLbx FIELDS HEADER " ","Produto","Qtde. Original","Qtde. Embalada","Lote","Dt.Validade","Nr.Nota" SIZES {10,15,20,20,10,15,10} SIZE 490,095 OF oPasta:aDialogs[1] PIXEL	
	oLbx:align := CONTROL_ALIGN_ALLCLIENT     
	//PASTA 2
	//LISTA DOS VOLUMES
	@ 28,10 LISTBOX oLbx1 FIELDS HEADER "Pedido","Volume","Oper.Embalagem","Armaz้m","Endere็o","Oper.Endere็amento","Conf.Volume","Nr.Nota" SIZES {50,50,50,50,50} SIZE 490,095 OF oPasta:aDialogs[2] PIXEL	
	oLbx1:align := CONTROL_ALIGN_TOP        
	oLbx1:bChange := {|| MontaaLbx2()}         
 	//LISTA DOS ITENS DO VOLUME		
	@ 135,10 LISTBOX oLbx2 FIELDS HEADER "Volume","Produto","Descri็ใo","Quantidade","Lote","Dt.Validade","" SIZES {14,10,100,40,10,15,10} SIZE 490,070 OF oPasta:aDialogs[2] PIXEL	
	oLbx2:align := CONTROL_ALIGN_ALLCLIENT  
	
   DEFINE TIMER oTimer INTERVAL 3000 ACTION MudaPasta(oTimer,@nSerie1,oPasta:nOption) OF oDlg
	oTimer:Activate()
	MontaaLbx()
	MontaaLbx1()  
	MontaaLbx2()
	ACTIVATE MSDIALOG oDlg CENTERED  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMudaPasta บAutor  ณFabrica de Software บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista dos pedido                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MudaPasta(oTimer,nSerie1,nPasta)
oTimer:DeActivate()
If nPasta == 1
	MontaaLbx()
ElseIf nPasta == 2
	MontaaLbx1()  
	MontaaLbx2()
EndIf 
oTimer:Activate()
Return
                                         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaaLbx บAutor  ณFabrica de Software บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem da primeira pasta                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaaLbx()
Local aAux   := {LoadBitmap( GetResources(), "BR_VERMELHO"),LoadBitmap( GetResources(), "BR_AMARELO"),LoadBitmap( GetResources(), "BR_VERDE")}
aLbx:= {}
PCB->(DbSetORder(1))//Filial+Pedido
PCB->(DbSeek(xFilial('PCB')+PCA->PCA_PEDIDO+PCA->PCA_NFATUR)) 
nTQtde := 0
nTEmb  := 0                     
While PCB->(!Eof() .and. PCB_FILIAL+PCB_PEDIDO+PCB->PCB_NFATUR == xFilial("PCA")+PCA->PCA_PEDIDO+PCA->PCA_NFATUR)
    IF Empty(PCB->PCB_NFATUR) .And. lPrimeiraVez
       U_fCalcQtde()  	
    Endif   
  	//               1                                                       2       3          4          5          6                7
  	PCB->(Aadd(aLbx,{If(PCB_QTDORI==PCB_QTEMBA,"3",If(PCB_QTEMBA>0,"2","1")),PCB_COD,PCB_QTDORI,PCB_QTEMBA,PCB_LOTECT,DtoC(PCB_DTVALI),PCB_NFATUR}))
	nTQtde += PCB->PCB_QTDORI
	nTEmb  += PCB->PCB_QTEMBA
   	PCB->(dbSkip())
EndDo         
lPrimeiraVez := .F.
If Empty(aLbx)                                    
	aLbx:={{"1",Space(30),Space(20),Space(20),Space(15),Space(10),Space(10)}}
EndIf
oLbx:SetArray( aLbx ); oLbx:bLine := {|| {aAux[val(aLbx[oLbx:nAt,1])],aLbx[oLbx:nAt,2],aLbx[oLbx:nAt,3],aLbx[oLbx:nAt,4],aLbx[oLbx:nAt,5],aLbx[oLbx:nAt,6],aLbx[oLbx:nAt,7]} }; oLbx:Refresh()
oEnc01:oBox:Refresh()
Return                                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaaLbx1บAutor  ณFabrica de Software บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista dos volumes                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaaLbx1()
aLbx1:= {}
PCC->(DbSetORder(1))//Filial+Pedido+Package
PCC->(DbSeek(xFilial('PCC')+PCA->PCA_PEDIDO+PCA->PCA_NFATUR)) 
While PCC->(!Eof() .and. PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR == xFilial("PCC")+PCA->PCA_PEDIDO+PCA->PCA_NFATUR)
	PCC->(Aadd(aLbx1,{PCC_PEDIDO,PCC_CODPAC,PCC_NOMOPE,PCC_ARM,PCC_LOCALI,PCC_NOMEND,PCC_VOLUME ,PCC_NFATUR}))
	PCC->(dbSkip())
EndDo         
If Empty(aLbx1)                                    
	aLbx1:={{Space(10),Space(10),Space(10),Space(10),Space(10),Space(10),Space(10),Space(10),Space(10)}}
EndIf
oLbx1:SetArray( aLbx1 ); oLbx1:bLine := {|| {aLbx1[oLbx1:nAt,1],aLbx1[oLbx1:nAt,2],aLbx1[oLbx1:nAt,3],aLbx1[oLbx1:nAt,4],aLbx1[oLbx1:nAt,5],aLbx1[oLbx1:nAt,6],aLbx1[oLbx1:nAt,7],aLbx1[oLbx1:nAt,8]} }; oLbx1:Refresh()	
Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaaLbx2บAutor  ณFabrica de Software บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista dos itens do volume                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaaLbx2()  
Local cVolume := aLbx1[oLbx1:nAt,2]
aLbx2:={}
SB1->(DbSetOrder(1))
PCD->(DbSetORder(1))//Filial+Package+Produto
PCD->(DbSeek(xFilial('PCD')+cVolume ))          
While PCD->(!Eof() .and. PCD_FILIAL+PCD_CODPAC== xFilial("PCC")+cVolume)										 
	SB1->(Dbseek(xFilial("SB1")+PCD->PCD_PRODUT))
	PCD->(Aadd(aLbx2,{PCD_CODPAC,PCD_PRODUT,SB1->B1_DESC,PCD_QUANT,PCD_LOTECT,DtoC(PCD_DTVALI),""}))
	PCD->(dbSkip())
EndDo                                             
If Empty(aLbx2)  
	aLbx2:={{Space(14),Space(15),Space(100),Space(15),Space(15),Space(10),""}}
EndIf
oLbx2:SetArray( aLbx2); oLbx2:bLine := {|| {aLbx2[oLbx2:nAt,1],aLbx2[oLbx2:nAt,2],aLbx2[oLbx2:nAt,3],aLbx2[oLbx2:nAt,4],aLbx2[oLbx2:nAt,5],aLbx2[oLbx2:nAt,6],aLbx2[oLbx2:nAt,7]} }; oLbx2:Refresh()	
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWMSA03BLegบAutor  ณFabrica de Software บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Etilux                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function WMSA03BLeg()
Local 	aCores 	:= {	{	'PCA->PCA_STATUS=="1"', 'BR_VERMELHO'  ,"Nใo Iniciado"},;
								{ 	'PCA->PCA_STATUS=="2"', 'BR_AMARELO' 	,"Em Andamento"},;
								{ 	'PCA->PCA_STATUS=="3"', 'BR_VERDE' 		,"Finalizado"}} 
Local aLegenda:= {}
Local i       := 0

For i:= 1 To Len(aCores)
	Aadd(aLegenda,{aCores[i,2],aCores[i,3]})
Next i

BrwLegenda("Monitor de Embalagem","Legenda",aLegenda) 
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfEstEmb   บAutor  ณMicrosiga           บ Data ณ  02/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para estorno dos itens embalados                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fEstEmb()
Local aPCBArea	:= PCB->(GetArea())
Local aPCCArea	:= PCC->(GetArea())
Local aPCDArea	:= PCD->(GetArea())
Local cPedAtu	:= aLbx1[oLbx1:nAt,1]
Local cPackAtu	:= aLbx1[oLbx1:nAt,2]
Local cEndAtu	:= aLbx1[oLbx1:nAt,5]
Local cFatAtu 	:= aLbx1[oLbx1:nAt,8]
Local aItens	:= {}
Local cStatus	:= "2"
Local nPos		:= 0
Local nI

If oPasta:nOption <> 2
	oPasta:aDialogs[1]:lVisible := .F.
	oPasta:aDialogs[2]:lVisible := .T.
	oPasta:nOption := 2
	MsgInfo("Selecione o volume a ser estornado")
	Return
Endif

If (Aviso("Estorno Embalagem","Deseja estornar os itens embalados no volume " +cPackAtu + " ?" ,{"Sim","Nใo"})) == 1
	If !Empty(cEndAtu)
		MsgStop("Esse item jแ foi endere็ado. Estorne o endere็amento para depois estornar o volume.")
	Else
		Begin Transaction
		PCC->(DbSetOrder(1)) //PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR+PCC_CODPAC
		If PCC->(DbSeek(xFilial("PCC")+cPedAtu+cFatAtu+cPackAtu))
			PCD->(DbSetOrder(1)) //PCD_FILIAL+PCD_CODPAC+PCD_PRODUT
			While PCD->(DbSeek(xFilial("PCD")+cPackAtu))
				If (nPos := Ascan(aItens,{|x|x[1]==PCD->PCD_PRODUT})) = 0
					PCD->(Aadd(aItens,{PCD_PRODUT,PCD_QUANT}))
				Else
					PCD->(aItens[nPos,2] += PCD_QUANT)
				Endif
				
				PCD->(RecLock("PCD",.F.))
				PCD->(DbDelete())
				PCD->(MsUnlock())
			End
			PCC->(RecLock("PCC",.F.))
			PCC->(DbDelete())
			PCC->(MsUnlock())
		Endif
		
		//Ajuste do status geral
		If !PCC->(DbSeek(xFilial("PCC")+cPedAtu+cFatAtu))
			cStatus := "1"
		Endif
		PCA->(RecLock("PCA",.F.))
		PCA->PCA_STATUS := cStatus
		PCA->(MsUnlock())
		
		//Ajuste do status dos itens
		PCB->(DbSetOrder(1)) //PCB_FILIAL+PCB_PEDIDO+PCB_NFATUR+PCB_COD
		For nI:=1 to len(aItens)
			If PCB->(DbSeek(xFilial("PCB")+cPedAtu+cFatAtu+aItens[nI,1]))
				PCB->(RecLock("PCB",.F.))
				PCB->PCB_QTEMBA -= aItens[nI,2]
                IF PCB->PCB_QTEMBA < 0
                   PCB->PCB_QTEMBA := 0
                Endif
				PCB->(MsUnlock())
			Endif
		Next

		End Transaction
	Endif
Endif
RestArea(aPCDArea)
RestArea(aPCCArea)
RestArea(aPCBArea)

MontaaLbx()
MontaaLbx1()  
MontaaLbx2()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfEstTotEmbบAutor  ณMicrosiga           บ Data ณ  02/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para estorno dos itens embalados                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fEstTotEmb()
Local aPCBArea	:= PCB->(GetArea())
Local aPCCArea	:= PCC->(GetArea())
Local aPCDArea	:= PCD->(GetArea())
Local cPackAtu	:= aLbx1[oLbx1:nAt,2]
Local cPedAtu	:= aLbx1[oLbx1:nAt,1]  
Local cEndAtu	:= aLbx1[oLbx1:nAt,5]
Local cFatAtu 	:= aLbx1[oLbx1:nAt,8]
Local aItens	:= {}           	
Local cStatus	:= "2"
Local nPos		:= 0
Local nI

If oPasta:nOption <> 2
	oPasta:aDialogs[1]:lVisible := .F.
	oPasta:aDialogs[2]:lVisible := .T.
	oPasta:nOption := 2
Endif

If (Aviso("Estorno Embalagem","Deseja estornar todos os itens embalados de todos os Volumes do Pedido ?" ,{"Sim","Nใo"})) == 1
	If !Empty(cEndAtu)
		MsgStop("Esse item jแ foi endere็ado. Estorne o endere็amento para depois estornar o volume.")
	Else
		Begin Transaction
		PCC->(DbSetOrder(1)) //PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR+PCC_CODPAC
		If PCC->(DbSeek(xFilial("PCC")+cPedAtu+cFatAtu))
			While PCC->PCC_FILIAL+PCC->PCC_PEDIDO+PCC->PCC_NFATUR==xFilial("PCC")+cPedAtu+cFatAtu
				PCD->(DbSetOrder(1)) //PCD_FILIAL+PCD_CODPAC+PCD_PRODUT
				While PCD->(DbSeek(xFilial("PCD")+PCC->PCC_CODPAC))
					If (nPos := Ascan(aItens,{|x|x[1]==PCD->PCD_PRODUT})) = 0
						PCD->(Aadd(aItens,{PCD_PRODUT,PCD_QUANT}))
					Else
						PCD->(aItens[nPos,2] += PCD_QUANT)
					Endif
					PCD->(RecLock("PCD",.F.))
					PCD->(DbDelete())
					PCD->(MsUnlock())
					PCD->(DBSKIP())
				End
				PCC->(RecLock("PCC",.F.))
				PCC->(DbDelete())
				PCC->(MsUnlock())
				PCC->(Dbskip())
			End
		Endif
		//Ajuste do status geral
		If !PCC->(DbSeek(xFilial("PCC")+cPedAtu+cFatAtu))
			cStatus := "1"
		Endif
		PCA->(RecLock("PCA",.F.))
		PCA->PCA_STATUS := cStatus
		PCA->(MsUnlock())
		//Ajuste do status dos itens
		PCB->(DbSetOrder(1)) //PCB_FILIAL+PCB_PEDIDO+PCB_NFATUR+PCB_COD
		For nI:=1 to len(aItens)
			If PCB->(DbSeek(xFilial("PCB")+cPedAtu+cFatAtu+aItens[nI,1]))
				PCB->(RecLock("PCB",.F.))
				PCB->PCB_QTEMBA -= aItens[nI,2]
	            IF PCB->PCB_QTEMBA < 0
                   PCB->PCB_QTEMBA := 0
                Endif
		        PCB->(MsUnlock())
			Endif
		Next
		End Transaction
	Endif
Endif
RestArea(aPCDArea)
RestArea(aPCCArea)
RestArea(aPCBArea)

MontaaLbx()
MontaaLbx1()  
MontaaLbx2()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfEstEnd   บAutor  ณMicrosiga           บ Data ณ  02/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de estorno de enderecamento                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fEstEnd()
Local aSBEArea := SBE->(GetArea())
Local aPCCArea := PCC->(GetArea())
Local cPedAtu  := aLbx1[oLbx1:nAt,1]  
Local cPackAtu := aLbx1[oLbx1:nAt,2]
Local cLocAtu  := aLbx1[oLbx1:nAt,4]
Local cEndAtu  := aLbx1[oLbx1:nAt,5]
Local cFatAtu  := aLbx1[oLbx1:nAt,8]

If oPasta:nOption <> 2
	oPasta:aDialogs[1]:lVisible := .F.
	oPasta:aDialogs[2]:lVisible := .T.
	oPasta:nOption := 2
	MsgInfo("Selecione o volume a ser estornado")
	Return
Endif

If (Aviso("Estorno Endere็amento","Deseja estornar o enderecamento do volume " +aLbx1[oLbx1:nAt,2] ,{"Sim","Nใo"})) == 1
	If Empty(aLbx1[oLbx1:nAt,5])
		MsgStop("Esse item nใo foi endere็ado!")
	Else
		Begin Transaction
		PCC->(DbSetOrder(1)) //PCC_FILIAL+PCC_PEDIDO+PCC_NFAFUR+PCC_CODPAC
		If PCC->(DbSeek(xFilial("PCC")+cPedAtu+cFatAtu+cPackAtu))
			SBE->(DbSetOrder(1)) //BE_FILIAL+BE_LOCAL+BE_LOCALIZ
			If SBE->(DbSeek(xFilial("SBE")+cLocAtu+cEndAtu))
				SBE->(RecLock("SBE",.F.))
				SBE->BE_STATUS := "1"
				SBE->(MsUnlock())
			Endif
			PCC->(RecLock("PCC",.F.))
			PCC->PCC_ARM	:= ""
			PCC->PCC_LOCALI	:= ""
			PCC->PCC_NOMEND	:= ""			
			PCC->(MsUnlock())
		Endif
		End Transaction		
	Endif
Endif

RestArea(aPCCArea)
RestArea(aSBEArea)

MontaaLbx()
MontaaLbx1()  
MontaaLbx2()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfEstTotEndบAutor  ณMicrosiga           บ Data ณ  02/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de estorno de enderecamento                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fEstTotEnd()
Local aSBEArea := SBE->(GetArea())
Local aPCCArea := PCC->(GetArea())
Local lEndereco:=.F.
Local cPedAtu  := aLbx1[oLbx1:nAt,1]  
Local cLocAtu  := aLbx1[oLbx1:nAt,4]
Local cEndAtu  := aLbx1[oLbx1:nAt,5]
Local cFatAtu  := aLbx1[oLbx1:nAt,8]


If oPasta:nOption <> 2
	oPasta:aDialogs[1]:lVisible := .F.
	oPasta:aDialogs[2]:lVisible := .T.
	oPasta:nOption := 2
Endif

If (Aviso("Estorno Endere็amento","Deseja estornar o enderecamento de Todos os Volumes ?",{"Sim","Nใo"})) == 1
    lEndereco:=.F.
	Begin Transaction
	PCC->(DbSetOrder(1)) //PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR+PCC_CODPAC
	If PCC->(DbSeek(xFilial("PCC")+cPedAtu+cFatAtu))
	   While PCC->PCC_FILIAL+PCC->PCC_PEDIDO+PCC->PCC_NFATUR==xFilial("PCC")+cPedAtu+cFatAtu
		   SBE->(DbSetOrder(1)) //BE_FILIAL+BE_LOCAL+BE_LOCALIZ
		   If SBE->(DbSeek(xFilial("SBE")+cLocAtu+cEndAtu))
			  SBE->(RecLock("SBE",.F.))
			  SBE->BE_STATUS := "1"
			  SBE->(MsUnlock())
			  lEndereco := .T.
		   Endif
		   PCC->(RecLock("PCC",.F.))
		   PCC->PCC_ARM	:= ""
		   PCC->PCC_LOCALI	:= ""
		   PCC->PCC_NOMEND	:= ""			
		   PCC->(MsUnlock())	   
		   PCC->(Dbskip())
	   Enddo	   
	Endif
	End Transaction			
	If !lEndereco
	   MsgStop("Nใo ha Volumes Endere็ados!")
	Endif
Endif

RestArea(aPCCArea)
RestArea(aSBEArea)

MontaaLbx()
MontaaLbx1()  
MontaaLbx2()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfExcProd  บAutor  ณMicrosiga           บ Data ณ  16/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para excluir produto do processo de embalagem        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fExcProd()
Local aPCBArea	:= PCB->(GetArea())
Local aPCCArea	:= PCC->(GetArea())
Local aPCDArea	:= PCD->(GetArea())
Local cProAtu 	:= aLbx[oLbx:nAt,2]
Local cPedAtu	:= PCA->PCA_PEDIDO
Local cFatAtu 	:= PCA->PCA_NFATUR

If oPasta:nOption <> 1
   oPasta:aDialogs[2]:lVisible := .F.
   oPasta:aDialogs[1]:lVisible := .T.
   oPasta:nOption := 1
   MsgInfo("Selecione o Produto a ser excluido")
   Return
Endif

If (Aviso("Excluir Produto","Deseja excluir o produto "+cProAtu+" do processo de embalagem ?" ,{"Sim","Nใo"})) == 1
	Begin Transaction
		DBSelectArea("PCC")
		DBSetOrder(1) //PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR+PCC_CODPAC
		DBSeek(xFilial("PCC")+cPedAtu+cFatAtu)
		While !Eof() .AND. PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR==xFilial("PCC")+cPedAtu+cFatAtu
		  DBSelectArea("PCD")
		  DBSetOrder(1) //PCD_FILIAL+PCD_CODPAC+PCD_PRODUT
		  DBSeek(xFilial("PCD")+PCC->PCC_CODPAC)
		  While !Eof() .AND. PCD_FILIAL+PCD_CODPAC==xFilial("PCD")+PCC->PCC_CODPAC
			IF cProAtu = PCD->PCD_PRODUT
			   RecLock("PCD",.F.)
			   DBDelete()
			   MsUnlock()
			Endif          
			DBSelectArea("PCD")
			DBskip()
          Enddo              
          DBSelectArea("PCC")
		  DBskip()
		Enddo
		DBSelectArea("PCB")
		DBSetOrder(1) //PCB_FILIAL+PCB_PEDIDO+PCC_NFATUR+PCB_COD
		IF DBSeek(xFilial("PCB")+cPedAtu+cFatAtu+cProAtu)
		   RecLock("PCB",.F.)
		   DBDelete()
		   MsUnlock()
		Endif
        cQuery 	:= " SELECT SUM(PCB_QTDORI)PCB_QTDORI,SUM(PCB_QTEMBA)PCB_QTEMBA FROM " + RetSqlName("PCB")
        cQuery 	+= " WHERE PCB_FILIAL = '"+xFilial("PCB")+"' AND D_E_L_E_T_<>'*'" 
        cQuery 	+= " AND PCB_PEDIDO = '"+cPedAtu+"' AND PCB_NFATUR = '"+cFatAtu+"'"
        cQuery 	:= ChangeQuery(cQuery)
        DBUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QryPCB",.T.,.T.) 
        IF QryPCB->PCB_QTDORI ==  QryPCB->PCB_QTEMBA
		   DBSelectArea("PCA")
		   DBSetOrder(1) //PCA_FILIAL+PCA_PEDIDO+PCA_NFATUR+PCA_STATUS
		   IF DBSeek(xFilial("PCA")+cPedAtu+cFatAtu)
	 	      RecLock("PCA",.F.)
		      PCA->PCA_STATUS := "3"
		      MsUnlock()
		   Endif   
        Endif                 
        DBSelectArea("QryPCB")
        DBCloseArea()
	End Transaction
Endif
RestArea(aPCDArea)
RestArea(aPCCArea)
RestArea(aPCBArea)

MontaaLbx()
MontaaLbx1()  
MontaaLbx2()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfEstVolu  บAutor  ณMicrosiga           บ Data ณ  02/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de estorno de enderecamento                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fEstVolu()
Local aPCCArea := PCC->(GetArea())
Local cPedAtu  := aLbx1[oLbx1:nAt,1]  
Local cFatAtu  := aLbx1[oLbx1:nAt,8]

If oPasta:nOption <> 2
	oPasta:aDialogs[1]:lVisible := .F.
	oPasta:aDialogs[2]:lVisible := .T.
	oPasta:nOption := 2
	MsgInfo("Selecione a pasta de Volume para estornar")
	Return
Endif

If (Aviso("Estorno Conferencia Volume","Deseja estornar o conferencia do volume ?",{"Sim","Nใo"})) == 1
	Begin Transaction
	  DBSelectArea("PCC")
	  DBSetOrder(1)  //PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR+PCC_CODPAC
	  DBSeek(xFilial("PCC")+cPedAtu+cFatAtu) 
	  While !Eof() .AND. PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR == xFilial("PCC")+cPedAtu+cFatAtu
		RecLock("PCC",.F.)
		PCC_VOLUME := ""
		MsUnlock()
		DBSkip()
	  Enddo
    End Transaction		
Endif

RestArea(aPCCArea)

MontaaLbx()
MontaaLbx1()  
MontaaLbx2()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณWMSA03   ณ Autor ณ Fabrica de Software   ณ Data ณ 06/12/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณRELATORIO: Check-Out de Embalagem	    					  ณฑฑ 
ฑฑณ          ณ															  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณEtilux  		         									  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
User Function WMSA03(cCodProd) 

Local cPict		:= ""
Local titulo	:= "CHECK-OUT DO PROCESSO DE EMBALAGEM"
Local aOrd		:= {} 
Local nLin		:= 58
//               0         1         2         3         4         5         6         7         8         9         1
//               012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local Cabec1	:= "" 
Local Cabec2	:= "          PEDIDO    STATUS        QTDE.ITENS          QTDE.VOLUMES"
Local Cabec3	:= "     PRODUTO         DESCRICAO                            ORIGINAL         SEPARADO         EMBALADO   SITUAวรO"

Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 120
Private tamanho     := "M"
Private nomeprog    := "WMSA03"
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt		:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "WMSA03" + Dtoc(Date())
Private cString 		:= "PCB"

ValdPerg()

wnrel := SetPrint("",NomeProg,"WMSA03",@titulo,Cabec1,Cabec2,"Check-Out de Embalagem",.T.,aOrd,.T.,Tamanho,,.T.)
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
   Return
Endif

RptStatus({|| RunReport(Cabec1,Cabec2,Cabec3,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Fabrica de Softwareบ Data ณ  10/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Relat๓rio Sintetico e Analitico das Embalagens por         บฑฑ
ฑฑบ          ณ                            						          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณEtilux                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Static Function RunReport(Cabec1,Cabec2,Cabec3,Titulo,nLin)
Local aVolumes		:={}
Local aDiv			:={}
Local nQtdVT		:= 0
Local nTotPedido	:= 0
Local nTotVol		:=0
Local nX,nY,nQtdVol,cQuery

If MV_PAR06 == 1
	Cabec1	+= "Analitico - "
Else
	Cabec1	+= "Sintetico - "
Endif

If MV_PAR05 == 1
	Cabec1 += "Divergentes"
Else
	Cabec1 += "Todos"
Endif

cQuery 	:= " SELECT PCA_DATA,PCA_PEDIDO,PCA_STATUS"
cQuery 	+= " FROM " + RetSqlName("PCA")
cQuery 	+= " WHERE D_E_L_E_T_<>'*'" 
cQuery 	+= " AND PCA_DATA 		>= '" 	+ Dtos(MV_PAR01) + "' AND PCA_DATA   	<= '" + Dtos(MV_PAR02) + "'"
cQuery 	+= " AND PCA_PEDIDO	>= '" 	+ MV_PAR03 + "' AND PCA_PEDIDO 	<= '" + MV_PAR04 + "'"
If MV_PAR05 <> 4
	cQuery 	+= " AND PCA_STATUS	= '" 	+ Str(MV_PAR05,1) + "'"
EndIf	
cQuery 	+= "ORDER BY PCA_DATA,PCA_PEDIDO,PCA_NFATUR" 

cQuery 	:= ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.) 

PCB->(DbSetOrder(1))//FILIAL+CARGA+PEDIDO+PRODUTO
SB1->(DbSetOrder(1))//FILIAL+PRODUTO
PCC->(DbSetOrder(1))//FILIAL+CARGA+PEDIDO+VOLUME
PCD->(DbSetOrder(1))//FILIAL+VOLUME+PRODUTO
	
If TMP->(Eof())
	VerQuebra(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin) 		
	@nLin,00 PSAY "*** NรO EXISTEM DADOS PARA ESTA SELEวรO ***"
	TMP->(DBCLOSEAREA()) 		   
	//SET DEVICE TO SCREEN
	//dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)

	Return
EndIf	

SetRegua(TMP->(RecCount()))	 
TMP->(DbGotop()) 

cPedAtu	:= TMP->PCA_PEDIDO

While TMP->(!Eof())

	If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
		
	If MV_PAR06 == 1 //Analitico
		//Salta Pagina
		If cPedAtu <> TMP->PCA_PEDIDO
			cPedAtu 	:= TMP->PCA_PEDIDO
			nLin:= 99	
			VerQuebra(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin) 		
		Endif
	Endif
   aDiv			:={}
   nTotPedido	:=0
   	 			
	PCB->(DbSeek(xFilial("PCB") + TMP->PCA_PEDIDO))
	
	If PCB->(Eof())
		nLin++
		@nLin,00 PSAY "*** ERRO DE INTEGRIDADE - <<<Pedidos sem Itens>>>"
      Exit
   Endif 
   
	While PCB->(!Eof() .AND. PCB_FILIAL+PCB_PEDIDO== xFilial("PCB")+TMP->PCA_PEDIDO) 
		nTotPedido++
		PCB->(DBSKIP())  						 
	Enddo 
	
	//Obtem os Volumes
	aVolumes:={}
	PCC->(DbSeek(xFilial("PCC")+TMP->PCA_PEDIDO))	
	While PCC->(! Eof() .and. PCC_FILIAL+PCC_PEDIDO==xFilial('PCC')+ TMP->PCA_PEDIDO)
		PCC->(aadd(aVolumes,{PCC_CODPAC,PCC_NOMOPE,.f.,{}}))
		PCD->(DbSeek(xFilial("PCD")+PCC->PCC_CODPAC))                                       
		While PCD->(!Eof() .And. PCD_FILIAL+PCD_CODPAC==xFilial("PCD")+PCC->PCC_CODPAC) 				
			SB1->(DbSeek(xFilial("SB1")+PCD->PCD_PRODUT))			                                    
			PCD->(aadd(aVolumes[len(aVolumes),4],{PCD_PRODUT,Substr(SB1->B1_DESC,1,30),Transform(PCD_QUANT,"@e 999,999,999.99")}))
			PCD->(DBSKIP()) 				  			  		
		EndDo
		PCC->(DBSKIP())
	EndDo     

	VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin) 
	@nlin,000   PSAY Replicate ("-",130)	//INCLUSO POR ROBSON WILLIAM EM 19/06/07 POR SOLICITACAO DO CLIENTE
	nLin++
	@nlin,010	PSAY TMP->PCA_PEDIDO 
	@nlin,018	PSAY {"Nใo Iniciado","Em Andamento","Finalizado"}[Val(TMP->PCA_STATUS)]
	@nlin,030	PSAY Transform(nTotPedido,"@e 999,999,999.99")
	@nlin,050	PSAY Transform(len(aVolumes),"@e 999,999,999.99")	

	nlin:=nlin+2
	VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)
			
	If MV_PAR06 == 1 //Analitico
		VerQuebra(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)	   
		nLin++
		VerQuebra(Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)
		nQtdVol := 0
		For nX := 1 to len(aVolumes)
			nQtdVol++
			nQtdVT++
	   		@nlin,05	PSAY "Volume: "+aVolumes[nX,1]
			@nlin,31	PSAY "Qtde de Itens: " +Alltrim(Str(len(aVolumes[nX,4]),5))
			@nlin,53	PSAY "Operador: "+aVolumes[nX,2]          
			If aVolumes[nX,3]
				@nlin,104	PSAY "*** Itens divergentes" 
			EndIf				
			nlin:=nlin+2
			VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)
			nTotVol	:=0
			For nY := 1 to Len(aVolumes[nX,4])
				@nlin,005	PSAY aVolumes[nX,4,nY,1]
				@nlin,021	PSAY aVolumes[nX,4,nY,2]  
				@nlin,051	PSAY aVolumes[nX,4,nY,3]
				
				nTotVol	+= Val(aVolumes[nX,4,nY,3])
				nLin++
				VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)
			Next
			@nlin,053	PSAY "-----------"
			nLin++
			VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)
			@nlin,050	PSAY Transform(nTotVol,"@E 999,999,999.99")
			nlin:=nlin+2
			VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)
	   Next
      If ! Empty(nQtdVol)
			VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)		
   		@nlin,05	PSAY "*** [ TOTAL DE VOLUMES: " + Strzero(nQtdVol,5) + " ]"
   		nLin:=nLin+2
     	EndIf
	Endif
	TMP->(DBSKIP())					
Enddo 

If ! Empty(nQtdVT)
	nLin--
	If nLin > 56
		VerQuebra (Titulo,Cabec1,Cabec2,Cabec3,NomeProg,Tamanho,nTipo,@nLin)		
	Endif
	@nlin,05	PSAY "*** [ TOTAL GERAL DE VOLUMES: " + Strzero(nQtdVT,5) + " ]"
	nLin++
Endif

TMP->(DBCLOSEAREA()) 		   
SET DEVICE TO SCREEN

//Se impressao em disco, chama o gerenciador de impressao.
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณVerQuebra ณ Autor ณ Luiz Enrique          ณ Data ณ 20/09/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณControla Salto de Paginas e Cabe็alhos					  ณฑฑ 
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */ 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWMSA03   บAutor  ณMicrosiga           บ Data ณ  12/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function VerQuebra (Titulo,Cabec1,Cabec2,cabec3,NomeProg,Tamanho,nTipo,nLin) 

If nLin > 55
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9 
Endif    

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValdPerg บAutor  ณFabrica de Software บ Data ณ  06/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณParametros para a impressao                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static function ValdPerg()
PutSx1("WMSA03","01","Data De:","Data  De:","Data  De:"       ,"mv_ch1","D",08,0,1,"G",,"","","","MV_PAR01","","","","","","","","","","","","","","","","","","","","")
PutSx1("WMSA03","02","Data  Ate:","Data  Ate:","Data  Ate:"   ,"mv_ch2","D",08,0,1,"G",,"","","","MV_PAR02","","","","","","","","","","","","","","","","","","","","")
PutSx1("WMSA03","03","Pedido De:","Pedido De:","Pedido De:"   ,"mv_ch3","C",06,0,1,"G",,"","","","MV_PAR03","","","","","","","","","","","","","","","","","","","","")
PutSx1("WMSA03","04","Pedido Ate:","Pedido Ate:","Pedido Ate:","mv_ch4","C",06,0,1,"G",,"","","","MV_PAR04","","","","","","","","","","","","","","","","","","","","") 
PutSx1("WMSA03","05","Status","Status","Status"               ,"mv_ch6","N",01,0,1,"C","","","","","MV_PAR05","Nao Iniciado","Nao Iniciado","Nao Iniciado","Em Andamento","Em Andamento","Em Andamento","Finalizado","Finalizado","Finalizado","Todos","Todos","Todos","","","","","")
PutSx1("WMSA03","06","Relatorio","Relatorio","Relatorio"      ,"mv_ch7","N",01,0,1,"C","","","","","MV_PAR06","Analitico","Analitico","Analitico","Sintetico","Sintetico","Sintetico","","","","","","","","","","","") 

Pergunte("WMSA03", .F.)

Return

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
User Function fCalcQtde()
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Local aArea       := GetArea()
Local aAreaPCC    := PCC->(GetArea())
Local aAreaPCD    := PCD->(GetArea())
Local nC9_QTDLIB  := 0
Local nPCB_QTEMBA := 0


cQuery 	:= " SELECT SUM(C9_QTDLIB)C9_QTDLIB FROM " + RetSqlName("SC9")
cQuery 	+= " WHERE C9_FILIAL = '"+xFilial("SC9")+"' AND C9_BLEST='' AND C9_BLCRED='' AND C9_NFISCAL='' AND D_E_L_E_T_<>'*'" 
cQuery 	+= " AND C9_PEDIDO = '"+PCB->PCB_PEDIDO+"' AND C9_PRODUTO = '"+PCB->PCB_COD+"'"
cQuery 	:= ChangeQuery(cQuery)
DBUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QrySC9",.T.,.T.) 
nC9_QTDLIB := QrySC9->C9_QTDLIB
DBSelectArea("QrySC9")
DBCloseArea()  
IF PCB->PCB_QTDORI <>  nC9_QTDLIB  
   RecLock("PCB",.F.)
   PCB->PCB_QTDORI := nC9_QTDLIB
   MsUnlock()
Endif

DBSelectArea("PCC")
DBSetOrder(1) //PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR+PCC_CODPAC
DBSeek(xFilial("PCC")+PCB->PCB_PEDIDO+PCB->PCB_NFATUR)
While !Eof() .And. xFilial("PCC")+PCB->PCB_PEDIDO+PCB->PCB_NFATUR == PCC_FILIAL+PCC_PEDIDO+PCC_NFATUR

  DBSelectArea("PCD")
  DBSetOrder(1) //PCD_FILIAL+PCD_CODPAC+PCD_PRODUT
  DBSeek(xFilial("PCD")+PCC->PCC_CODPAC+PCB->PCB_COD)
  While !Eof() .And. xFilial("PCD")+PCC->PCC_CODPAC+PCB->PCB_COD == PCD_FILIAL+PCD_CODPAC+PCD_PRODUT
    nPCB_QTEMBA += PCD_QUANT
    DBskip()
  Enddo                
  
  DBSelectArea("PCC")  
  DBskip()
Enddo

IF PCB->PCB_QTEMBA <>  nPCB_QTEMBA
   RecLock("PCB",.F.)
   PCB->PCB_QTEMBA := nPCB_QTEMBA
   MsUnlock()
Endif

cQuery 	:= " SELECT SUM(PCB_QTDORI)PCB_QTDORI,SUM(PCB_QTEMBA)PCB_QTEMBA FROM " + RetSqlName("PCB")
cQuery 	+= " WHERE PCB_FILIAL = '"+xFilial("PCB")+"' AND D_E_L_E_T_<>'*'" 
cQuery 	+= " AND PCB_PEDIDO = '"+PCA->PCA_PEDIDO+"' AND PCB_NFATUR = '"+PCA->PCA_NFATUR+"'"
cQuery 	:= ChangeQuery(cQuery)
DBUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QryPCB",.T.,.T.) 
IF QryPCB->PCB_QTDORI ==  QryPCB->PCB_QTEMBA
   DBSelectArea("PCA")
   DBSetOrder(1) //PCA_FILIAL+PCA_PEDIDO+PCA_NFATUR+PCA_STATUS
   IF DBSeek(xFilial("PCA")+PCA->PCA_PEDIDO+PCA->PCA_NFATUR)
      RecLock("PCA",.F.)
      PCA->PCA_STATUS := "3"
      MsUnlock()
   Endif   
Endif                 
DBSelectArea("QryPCB")
DBCloseArea()

RestArea(aAreaPCC)
RestArea(aAreaPCD)
RestArea(aArea)

Return Nil