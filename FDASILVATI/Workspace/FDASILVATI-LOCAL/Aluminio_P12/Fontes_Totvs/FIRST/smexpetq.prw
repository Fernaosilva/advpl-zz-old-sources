#INCLUDE "smexpetq.ch"
#INCLUDE "PROTHEUS.CH"
#include "TbiConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgram   ณSMEXPETQ  ณ Autor ณWILSON JORGE TEDOKON   ณ Data ณ28/12/2009ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณExporta arquivo texto utilizado para impressao de etiqueta  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNenhum                                                      ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function SMEXPETQ()
Local cTitulo   :=	STR0001 //"Arquivo texto para etiquetas"
Local cMsg1     :=  STR0002 //"Este programa gera arquivo texto para impressใo de etiquetas"
Local cMsg2     :=  ""
Local cMsg3     :=  ""
Local nOpcA     := 0
Local nTotReg   := 0
Local cNorma    := ""

Local cDest:= ""
Local cDir:= ""
Local cVar:= ""
Local aFilsCalc:={}
Local cFilBack:=cFilAnt
Local nForFilial:= 0
Local cMsg:=""
Local cNewFile:=""
Local cDrive:= ""
Local cExt:=""
Local cDirRec:=""
Local nProcFil:=0         
Local aProcFil:={.F.,cFilAnt}
Local aPerg:={}     
Local cPerg:="MEXPET"

AAdd(aPerg,{cPerg,"01",STR0003,STR0003,STR0003,"mv_ch1","C",15,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","SB1"}) //"Produto De         ?"###"จProduto De        		?"###"Produto De         ?"
AAdd(aPerg,{cPerg,"02",STR0004,STR0004,STR0004,"mv_ch2","C",15,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","SB1"}) //"Produto At้        ?"###"จProduto At้       		?"###"Produto At้        ?"
AAdd(aPerg,{cPerg,"03",STR0005,STR0005,STR0005,"mv_ch3","C",50,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Arquivo            ?"###"จArquivo           		?"###"Arquivo            ?"
AAdd(aPerg,{cPerg,"04",STR0006,STR0006,STR0006,"mv_ch4","N",3,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Qtde de Etiquetas  ?"###"จQtde de Etiquetas       ?"###"Qtde de Etiquetas  ?"
AAdd(aPerg,{cPerg,"05",STR0010,STR0010,STR0010,"mv_ch5","N",1,0,0,"C","","MV_PAR05","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","",""}) //"Considera NF Entrada para etiqueitas ? "	
AAdd(aPerg,{cPerg,"06",STR0011,STR0011,STR0011,"mv_ch6","C",6,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","AA1"})//"Fornecedor De                        ? "
AAdd(aPerg,{cPerg,"07",STR0012,STR0012,STR0012,"mv_ch7","C",6,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","","AA1"})//"Fornecedor At้                       ? "
AAdd(aPerg,{cPerg,"08",STR0013,STR0013,STR0013,"mv_ch8","C",9,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})//"Nota Fiscal De                       ? "
AAdd(aPerg,{cPerg,"09",STR0014,STR0014,STR0014,"mv_ch9","C",9,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})//"Nota Fiscal At้                      ? "
AAdd(aPerg,{cPerg,"10",STR0015,STR0015,STR0015,"mv_cha","C",3,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})//"S้rie De                            ? "
AAdd(aPerg,{cPerg,"11",STR0016,STR0016,STR0016,"mv_chb","C",3,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})//"S้rie At้                           ? "
AAdd(aPerg,{cPerg,"12",STR0017,STR0017,STR0017,"mv_chc","D",8,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})//"Data de Emissใo De                  ? "
AAdd(aPerg,{cPerg,"13",STR0018,STR0018,STR0018,"mv_chd","D",8,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})//"Data de Emissใo At้                 ? "

//Cria o grupo de perguntas no SX1
CreateSX1(aPerg)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da Interface com o usuario                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)

FormBatch(cTitulo,{OemToAnsi(cMsg1),OemToAnsi(cMsg2),OemToAnsi(cMsg3)},;
	{ { 5,.T.,{|o| Pergunte(cPerg,.T.) }},;
	{ 1,.T.,{|o| nOpcA := 1,o:oWnd:End()}},;
	{ 2,.T.,{|o| nOpca := 2,o:oWnd:End()}},;
	{ 11,.T.,{|o| _altlay()}};
	})

If ( nOpcA==1 )
	ExpArq()
EndIf

Return(.T.) 

Static Function _altlay()

Return smSysMEdit("LAYETIQ.LAY", "Layout de impressใo de etiquetas")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณExpArq    บAutor  ณWILSON JORGE TEDOKONบ Data ณ  28/12/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exporta arquivo texto                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ExpArq()
Local nHandle    := 0
Local nI         := 0
Local cDado      := ""

DbSelectArea("SB1")
DbSetOrder(1)

nHandle := FCreate(Lower(MV_PAR03),0 )

If MV_PAR05 == 2
	If !Empty(MV_PAR01)
		DbSeek(xFilial("SB1")+MV_PAR01)
	EndIf
		While	!SB1->( Eof() ) .and. SB1->B1_FILIAL == xFilial("SB1") .and. ;
				SB1->B1_CODPROD >= MV_PAR01 .and. SB1->B1_CODPROD <= MV_PAR02
			If SB1->B1_ATIVO == "1" // ATIVO
				For nI := 1 to MV_PAR04 
					cDado := GetEtq()//SB1->B1_CODPROD + SB1->B1_DESCRI + TransForm(SB1->B1_PRV1,"@E 99,999,999.9999")
				    FWrite(nHandle,cDado + CRLF )
				Next nI
			EndIf              	
			SB1->( DbSkip() )
		EndDo
Else
	DbSelectArea("SD1")
	DBSetOrder(1)//D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO+D1_ITEM
	DbSeek(xFilial("SD1")+MV_PAR08,.T.)
	While 	SD1->(!Eof()) .and. SD1->D1_FILIAL == xFilial("SD1") .and. ;
			SD1->D1_DOC >= MV_PAR08 .and. SD1->D1_DOC <= MV_PAR09
        //Verifica Fornecedor 
		If SD1->D1_PESSOA < MV_PAR06 .or. SD1->D1_PESSOA > MV_PAR07
			SD1->(DbSkip())
			Loop
		EndIf
		//Verifica Serie 
		If  SD1->D1_SERIE < MV_PAR10 .or. SD1->D1_SERIE > MV_PAR11
			SD1->(DbSkip())
			Loop
		EndIf
        //Verifica a Data de Emissao
		If  SD1->D1_EMISSAO < MV_PAR12 .or. SD1->D1_EMISSAO > MV_PAR13
			SD1->(DbSkip())
			Loop
		EndIf

		SB1->(DbSeek(xFilial("SB1")+SD1->D1_CODPROD))
				
		For nI := 1 to SD1->D1_QUANT 
			cDado := GetEtq()//SB1->B1_CODPROD + SB1->B1_DESCRI + TransForm(SB1->B1_PRV1,"@E 99,999,999.9999")
		    FWrite(nHandle,cDado + CRLF )
		Next nI
				
		SD1->(DbSkip())
	EndDo		
EndIf	

FClose(nHandle)

MsgInfo(STR0005 + Lower(AllTrim(MV_PAR03)) + STR0007) //"Arquivo "###" gerado."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetEtq    บAutor  ณWILSON JORGE TEDOKONบ Data ณ  28/12/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exporta arquivo texto                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetEtq()
Local aLayout    := GetLayout()
Local nI         := 0
Local cRet       := ""
Local cDado      := "'
For nI := 1 to Len(aLayout)
	cDado := Eval(aLayout[nI][3])
	If Len(cDado) == (1 + aLayout[nI][2] - aLayout[nI][1])
		cRet  += cDado
	Else
		cRet  += cDado + Space((1 + aLayout[nI][2] - aLayout[nI][1]) - Len(cDado))
	EndIf
Next nI

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGetLayout บAutor  ณWILSON JORGE TEDOKONบ Data ณ  09/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Layout para exportar dados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FIRST                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GetLayout()
Local cBuffer    := ""
Local aRet       := {}
Local oReader    := BufferedReaderDB():New("LAYETIQ.LAY")

If oReader:EndOfStream()
	MsgStop(STR0008)
Else
	
	While !KillApp() .AND. !oReader:EndOfStream()
		cBuffer := oReader:ReadLine()
		
		If !Empty( cBuffer )
			If !Empty(SubStr( cBuffer, 1, 6 ))
				aAdd( aRet, {;
							Val( SubStr( cBuffer, 1, 3 )),;
							Val( SubStr( cBuffer, 4, 3 )),;
							&( '{|x| ' + AllTrim( SubStr( cBuffer, 7, 100 ) ) + '} ' );
							} )
			EndIf
			
		EndIf
	End
EndIf

oReader:Close()
FWFreeObj(oReader)

Return aRet