#INCLUDE "smchkver.ch"
#Include "Protheus.ch"
#Include "SDIC.ch"
#include "sm_relat.ch"   //nao retirar
#include "rwmake.ch"

Static __lError := .F.
Static __cTrace := ""
Static __lInX31 := .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ SMChkVer ณ Autor ณ Edson Maricate        ณ Data ณ 30.07.2003 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de verificacao do dicionario de dados                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SmallERP                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function SMChkVer()

Local aPerg := {}
Local cVersaoDic := SubStr( BraGetDicVer(), 3, 8 )  // Obtem apenas o codigo referente a data
Local lIsRm := (FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO")
Local cNewArq := ""
Private cArray := {}

    If cVersaoDic >= "20100929" //Rodrigo Antonio - Altera็ใo do tamanho filial para implementar grupos de filiais....
		If !SmExistVer( "20100929" )
			Processa({|| SmAuxChkVer(FAllTables(),"20100929" )},"Processando atualiza็๕es, essa opera็ใo pode demorar um pouco...") //"Processando atualizacoes ...
		EndIf
	Endif
	FAtuMashup()
	//RefreshRate no INI
	GIniRefRat()	
		
	If cVersaoDic >= "20111221" //Sandro - Cria็ใo do indice 3.
		If !SmExistVer( "20111221" )
			Processa({|| SmAuxChkVer({"NQ4"},"20111221" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20111222" //Sandro - Cria็ใo do indice 3.
		If !SmExistVer( "20111222" )
			Processa({|| SmAuxChkVer({"NRO"},"20111222" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf    
	
	If cVersaoDic >= "20111223" //Sandro - Cria็ใo do indice 3.
		If !SmExistVer( "20111223" )
			Processa({|| SmAuxChkVer({"NTD","NQS"},"20111223" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf                     
	
	If cVersaoDic >= "20111224" //Sandro - Cria็ใo de novos indices
		If !SmExistVer( "20111224" )
			Processa({|| SmAuxChkVer({"NRT","NRO","NRR"},"20111224" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf    
	
	If cVersaoDic >= "20111230" //Sandro - tratamento para corre็ใo monetaria
		If !SmExistVer( "20111230" )
			Processa({|| SmAuxChkVer({"NT2"},"20111230" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
		If cVersaoDic >= "20120103" //Sandro - Ajuste nos indices para corre็ใo da altera็ใo dos gridดs
		If !SmExistVer( "20120103" )
			Processa({|| SmAuxChkVer({"NTD","NRR","NVD"},"20120103" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
			JurIndex(1)
		EndIf
	EndIf
	
	If cVersaoDic >= "20120124" //Sandro - Ajuste nos indices 
		If !SmExistVer( "20120124" )
			Processa({|| SmAuxChkVer({"NTE"},"20120124" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
			JurIndex(2)
		EndIf
	EndIf
	
	If cVersaoDic >= "20120222" //Sandro - Cria็ใo de novos indices
		If !SmExistVer( "20120222" )
			aTables := FAllTables()
			Processa({|| SmAuxChkVer({"NQG","NT9","NUQ","NSZ","NUV","NT4","NTA","NSY","NT2","NUR","NT3","NUE","NTD","NTE","SA1","NQL"},"20120222" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
			Processa({|| DelIndex(aTables)},"Excluindo indices..") //"Processando atualizacoes ...
			
		EndIf
	EndIf
	
	If cVersaoDic >= "20120224" //Sandro - Ajuste no NW7
		If !SmExistVer( "20120224" )
			Processa({|| JA061CONFG()},"Processando atualizacoes ...") //"Processando atualizacoes ...             
			Processa({|| SmAuxChkVer({"NW7"},"20120224" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf  
	
	If cVersaoDic >= "20120321" //Sandro - Ajuste para SA8
		If !SmExistVer( "20120321" )
			aTables := FAllTables()
			Processa({|| DelIndex(aTables)},"Excluindo indices..") //"Processando atualizacoes ...
			Processa({|| SmAuxChkVer({"SA8","SA1"},"20120321" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
			Processa({|| RefazSx5()},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf    
	
	If cVersaoDic >= "20120404" //Sandro - Ajuste no NW5
		If !SmExistVer( "20120404" )
			Processa({|| JA059CONFG()},"Processando atualizacoes ...") //"Processando atualizacoes ... 
			Processa({|| SmAuxChkVer({"NW5"},"20120404" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf  
	
   	If cVersaoDic >= "20120503" //Sandro - Ajuste no NW8 e cria็ใo dos campos de multa
		If !SmExistVer( "20120503" )
			Processa({|| SmAuxChkVer({"NW8","NT2","NSZ","NSY"},"20120503" )},"Processando atualizacoes ...") //"Processando atualizacoes ...
			Processa({|| JA061CONFG()},"Processando atualizacoes ...") //"Processando atualizacoes ...
		EndIf
	EndIf  
	
	If cVersaoDic >= "20120627" //Sandro - Chamado TFGRF4
		If !SmExistVer( "20120627" )
			Processa({|| SmAuxChkVer({"NQC","NQE","NSZ"},"20120627" )},"Processando atualizacoes ...") //"Processando atualizacoes ...
		EndIf
	EndIf  

       
	If cVersaoDic >= "20120704" //Flavio - criar indices para tabelas NQC e NQE importar WEBJURIDICO.
		If !SmExistVer( "20120704" )
			aTables := {}
			aadd(aTables,"NQC")
			aadd(aTables,"NQE")			
			aadd(aTables,"NSZ")			
			Processa({|| DelIndex(aTables)},"Excluindo indices..") //"Processando atualizacoes ...
		   	Processa({|| SmAuxChkVer({"NQC","NQE","NSZ","NT9"},"20120704" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf    
	
	If cVersaoDic >= "20120724" //Sandro - Ajuste do relatorio JURR095
		If !SmExistVer( "20120724" )
			Processa({|| SmAuxChkVer({"SX1"},"20120724" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
			//Deleta pergunta para criar novamente
			FDelSX1("JUR095")
		EndIf
	EndIf    
	
	If cVersaoDic >= "20121018" //Sandro - Ajuste do relatorio JURR095
		If !SmExistVer( "20121018" )
			Processa({|| DelIndex({"NQE"})},"Excluindo indices..") //"Processando atualizacoes ...	               
			Processa({|| ApagaSeq()},"Ajustando numera็ใo sequencial.")
			Processa({|| SmAuxChkVer({"NQE"},"20121018" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf    
	
	If cVersaoDic >= "20121024" //Sandro - Ajuste ordem do indice da consulta padrใo NSZ
		If !SmExistVer( "20121024" )
			Processa({|| SmAuxChkVer({"NSZ"},"20121024" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf                               
	
	If cVersaoDic >= "20121029" //Sandro - Ajustes, referente ao chamado TGAHRB
		If !SmExistVer( "20121029" )
			Processa({|| SmAuxChkVer({"NUQ","SA1","NT9"},"20121029" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf    
	
	If cVersaoDic >= "20121106" //Sandro - 
		If !SmExistVer( "20121106" )
			Processa({|| SmAuxChkVer({"NSZ"},"20121106" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf   
	
	If cVersaoDic >= "20121107" //Sandro - 
		If !SmExistVer( "20121107" )
			Processa({|| SmAuxChkVer({"SX1","SA1"},"20121107" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."                
			FDelSX1("JUR106")
		EndIf
	EndIf 
	
	If cVersaoDic >= "20130318" //Guilherme - Atualiza็ใo da SZ 
		If !SmExistVer( "20130318" )
			Processa({|| SmAuxChkVer({"NSZ"},"20130318" )},"Processando atualiza็๕es") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20130409" //Guilherme - Atualiza็ใo dos perguntes JUR099 
		If !SmExistVer( "20130409" )
			Processa({|| SmAuxChkVer({},"20130409" )},"Processando atualiza็๕es")
			FDelSX1("JUR099")
		EndIf
	EndIf
	
	If cVersaoDic >= "20130423" //Guilherme - Corrige os parโmetros do sistema
		If !SmExistVer( "20130423" )
			Processa({|| SmAuxChkVer({},"20130423" )},"Processando atualiza็๕es")
			DbSelectArea("SX6")
			DbSetOrder(1)
			If DbSeek(xFilial("SX6")+"MV_INIINDC")
				RecLock("SX6",.F.)
				DbDelete()
				MsUnlock()
			EndIf
			If DbSeek(xFilial("SX6")+"MV_USELOCK")
				RecLock("SX6",.F.)
				DbDelete()
				MsUnlock()
			EndIf
			FDelSX1("JUR098")
		EndIf
	EndIf   
	
	If cVersaoDic >= "20130814" //Rafael Machado - Atualiza็ใo dos perguntes JUR095
		If !SmExistVer( "20130814" )
			Processa({|| SmAuxChkVer({},"20130814" )},"Processando atualiza็๕es")
			FDelSX1("JUR095")
		EndIf
	EndIf 
	
	If cVersaoDic >= "20130829" //Rafael Machado - Atualiza็ใo dos perguntes JUR095
		If !SmExistVer( "20130829" )
			Processa({|| SmAuxChkVer({},"20130829" )},"Processando atualiza็๕es")
			FDelSX1("JUR095")
		EndIf
	EndIf
	
	If cVersaoDic >= "20140707" //Paulo Barbosa - Atualiza็ใo dos campos A1_RG e U5_RG
		If !SmExistVer( "20140707" )
			Processa({|| SmAuxChkVer({"SA1", "SU5"},"20140707" )},"Processando atualiza็๕es")
		EndIf
	EndIf
	
Return


Function RecStatus()
ProcRegua(SE1->(LastRec())+SE2->(LastRec()))

dbSelectArea("SE1")
dbGotop()
While !Eof()
	RecLock("SE1",.F.)
	SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End

dbSelectArea("SE2")
dbGotop()
While !Eof()
	RecLock("SE2",.F.)
	SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End


Return


Function AuxChkVer(aAlias)
Local nx


Private cMessage := ""
Private aErase := {}

ProcRegua(Len(aAlias))

For nx := 1 to Len(aAlias)
	IncProc()
	X31UpdTable(aAlias[nx])
Next
cFile			:= "ATUALIZACAO FIRST 8 05-11-2004 NAO APAGAR"
nHandFile	:= MSfCreate("UPD0511.DAT")
fWrite(nHandFile,cFile,Len(cFile))
fClose(nHandFile)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณSmAuxChkVerณ Autor ณ Sergio Silveira      ณ Data ณ22/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Processa as atualizacoes do dicionario e grava o           ณฑฑ
ฑฑณ          ณ arquivo de controle                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ ExpC2 := SmAuxChkVer( ExpC1 )                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Versao do dicionario                               ณฑฑ
ฑฑณ          ณ ExpC2 = Numero do registro                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function SmAuxChkVer( aAlias, cVersaoDic )

Local cFile     := ""

Local nX        := 0
Local nHandFile := 0
Local aUsers    := GetUserInfoArray()

Private cMessage := ""
Private aErase := {}

//Matar WF
FKillWF(1,aUsers,Nil)

ProcRegua(Len(aAlias))

// Processa as atualizacoes do dicionario

For nX := 1 to Len(aAlias)
	IncProc()
	X31UpdTable(aAlias[nx])
Next nX

// Grava o arquivo de controle

cFile			:= "ATUALIZACAO FIRST 8 " + Substr( cVersaoDic,7,2) + "-" + Substr( cVersaoDic,5,2) + "-" + Substr( cVersaoDic,3,2) + " NAO APAGAR"
nHandFile	:= MSfCreate( SmVerFName( cVersaoDic ) )
fWrite(nHandFile,cFile,Len(cFile))
fClose(nHandFile)

//Habilitar WF
FKillWF(2,aUsers,Nil)

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณSmExistVer ณ Autor ณ Sergio Silveira      ณ Data ณ22/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Verifica a existencia do arquivo de controle conforme a    ณฑฑ
ฑฑณ          ณ versao                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ ExpL1 := SmExistVer( ExpC1 )                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Versao do dicionario                               ณฑฑ
ฑฑณ          ณ ExpL1 = Retorno logico                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function SmExistVer( cVersaoDic )

Local lRet := File( SmVerFName( cVersaoDic ) )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณSmVerFNameณ Autor ณ Sergio Silveira       ณ Data ณ22/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna o nome do arquivo de controle de atualizacao do    ณฑฑ
ฑฑณ          ณ dicionario                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ ExpC2 := SmVerFName( ExpC1 )                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Versao do dicionario                               ณฑฑ
ฑฑณ          ณ ExpC2 = Numero do registro                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function SmVerFName( cVersaoDic )

Local cFileName := "UP" + SubStr(cVersaoDic,7,2) + SubStr(cVersaoDic,5,2) + SubStr(cVersaoDic,3,2) + ".DAT"

Return( cFileName )





Function ChkSAC()

Local aSAC	:= {}
Local nX

dbSelectArea("SAC")
DbSetOrder(1)

Aadd(aSAC,{"00",STR0019})  //"Tributada Integralmente"
Aadd(aSAC,{"10",STR0020})  //"Tributada,c/cobr. ICMS por substituicao trib."
Aadd(aSAC,{"20",STR0021})  //"Com reducao de Base de Calculo"
Aadd(aSAC,{"30",STR0022})  //"Isenta ou nao Tributada,c/cobr.por subs.trib."
Aadd(aSAC,{"40",STR0023})  //"Isenta"
Aadd(aSAC,{"41",STR0024}) //"Nao tributada"
Aadd(aSAC,{"50",STR0025})   //"Com suspensao"
Aadd(aSAC,{"51",STR0026})   //"Diferimento"
Aadd(aSAC,{"60",STR0027})   //"ICMS cobrado anteriormente por subst.trib."
Aadd(aSAC,{"70",STR0028})   //"Com red.da base de calc.e cobrado ICMS por subst.trib."
Aadd(aSAC,{"90",STR0029})   //"Outras"


For nX := 1 to len(aSAC)
	If !dbSeek(xFilial("SAC")+aSAC[nX][1])
		RecLock("SAC",.T.)
		SAC->AC_FILIAL  := Iif(Empty(SAC->AC_FILIAL),xFilial("SAC"),SAC->AC_FILIAL)
		SAC->AC_COD	    := Iif(Empty(SAC->AC_COD),aSAC[nX][1],SAC->AC_COD)
		SAC->AC_DESCRI	 := Iif(Empty(SAC->AC_DESCRI),aSAC[nX][2],SAC->AC_DESCRI)
		MsUnlock()
	EndIf
Next

Return


Function X31UpdTable(cChave,lEraseIdx)

Local aArqStru
Local aSX3Stru
Local cDriver := __cRDD
Local lNeedTruncate
Local cArquivo
Local cArqBackup
Local cArqMemoCDX
Local cFileNoExt
Local cSvAlias := Alias()
Local nI 		:= 0

cArquivo := SDPath(cChave) + cChave
cArquivo := RetArq(cDriver,cArquivo,.t.)
cFileNoExt := FileNoExt(cArquivo)
cArqMemoCDX	:= ""


If MsFile(cArquivo,,cDriver)
	X31Message(STR0002+cChave)  //"Comparando estrutura da tabela "
	If Select(cChave) > 0
		(cChave)->(DbCloseArea())
	EndIf
	
	If X31OpenDbf(cDriver,cArquivo,"TMP",.F.,.F.)
		//monta estrutura baseado no SX3
		// aqui
		aSX3Stru := FixFldList(cChave)
		For ni := 1 To Len(aSX3Stru)
			If ni > Len(aSX3Stru)
				Exit
			ElseIf aSX3Stru[ni] == NIL
				Exit
			ElseIf aSX3Stru[ni][13]	//retira do vetor se o campo for virtual
				Adel(aSX3Stru,ni)
				aSize(aSX3Stru,Len(aSX3Stru)-1)				
				ni--
				lResize := .T.
			Else
				Asize(aSX3Stru[ni],4)	//redimensiona o vetor este ter somente as informacaos para criacao de campo
			EndIf
		Next
		
		//guarda estrutura atual do arquivo
		DbSelectArea("TMP")
		aArqStru := DbStruct()
		
		//compara estruturas e verifica se precisa truncar algum campo
		If X31CompStru(aSX3Stru,aArqStru,@lNeedTruncate,cDriver == "TOPCONN")
			X31Message(STR0003+cChave)  //"Preparando backup "
			
			//deleta indice e fecha o arquivo
			DbSelectArea("TMP")
			X31IndErase(cChave,cFileNoExt,cDriver)
			lEraseIdx := .F.
			
			//apaga backup anterior //aqui
			cArqBackup := cFileNoExt + ".#DB"
			cArqBackup := RetArq(cDriver,cArqBackup,.F.)
			If MsFile(cArqBackup,,cDriver)
				__lError := !X31Erase(cArqBackup,cDriver)
			EndIf
			
			If __lError
				X31Message(STR0004+cChave,.T.)  //"Nใo foi possํvel apagar o backup anterior da tabela "
			Else
				//backup do arquivo .FPT
				If !("TOP" $ cDriver ) .and. !("BTV" $ cDriver)
					If File(cFileNoExt + ".#FP")
						X31Erase(cFileNoExt + ".#FP",cDriver)
					EndIf
					If File(cFileNoExt + ".FPT")
						If X31CopyFile(cFileNoExt + ".FPT",cFileNoExt + ".#FP")
							cArqMemoCDX	:= FileNoExt(AllTrim(SDPath(cChave)) + CriaTrab(,.F.))
						EndIf
					EndIf
				EndIf
				
				If X31CopyFile(cArquivo,cArqBackup,cDriver)
					
					//se tiver Memo e for CDX copia para um arquivo de trabalho
					If !Empty(cArqMemoCDX)
						If X31CopyFile(cFileNoExt + ".DBF",cArqMemoCDX + ".DBF")
							X31CopyFile(cFileNoExt + ".FPT",cArqMemoCDX + ".FPT")
							cArqBackup := cArqMemoCDX + ".DBF"
						EndIf
					EndIf
					
					//deleta arquivo atual
					If X31Erase(cArquivo,cDriver)
						//delete .FPT
						If !Empty(cArqMemoCDX)
							__lError := !X31Erase(cFileNoExt + ".FPT")
							If __lError
								X31Message(STR0005+cFileNoExt + ".FPT",.T.) //"Nใo foi possํvel apagar "
							EndIf
						EndIf
					Else
						X31Message(STR0005+cArquivo,.T.)  //"Nใo foi possํvel apagar "
						__lError := .T.
					EndIf
					
					If !__lError
						//cria arquivo com a nova estrutura
						If MsCreate(cArquivo,aSX3Stru,cDriver)
							X31Message(STR0006+cChave)  //"Recriando tabela "
							X31Append(cArquivo,cArqBackup,cDriver,lNeedTruncate,aArqStru,aSX3Stru, cChave)
							
							If !__lError
								X31Message(STR0007+cChave)  //"Finalizado atualiza็ใo da tabela "
								DbCommitAll()
								
								If __lInX31
									//apagar backup ao fim da atualizacao
									If !Empty(cArqMemoCDX)
										Aadd(aErase,{FileNoExt(cArqBackup) + '.DBF',NIL})
										Aadd(aErase,{FileNoExt(cArqBackup) + '.FPT',NIL})
										cArqBackup := FileNoExt(cArquivo) + '.#DB'
										cArqBackup := RetArq(cDriver,cArqBackup,.F.)
									EndIf
									
									Aadd(aErase,{cArqBackup,cDriver})
									If !Empty(cArqMemoCDX)
										Aadd(aErase,{FileNoExt(cArqBackup) + '.#FP',cDriver})
									EndIf
								EndIf
							EndIf
						Else
							X31Message(STR0008+cChave,.T.) //"Nใo foi possํvel criar a nova estrutura da tabela "
							__lError := .T.
						EndIf
					EndIf
				Else
					X31Message(STR0009+cChave,.T.)  //"Nใo foi possํvel gerar o backup da tabela "
					__lError := .T.
				EndIf
			Endif
		Else
			X31Message(STR0010+cChave)  //"Nใo foi necessแrio alterar a estrutura da tabela "
		EndIf
		
		If Select("TMP") > 0
			DbSelectArea("TMP")
			DbCloseArea()
		EndIf
	EndIf
EndIf

If !Empty(cSvAlias)
	DbSelectArea(cSvAlias)
EndIf
Return


Static Function X31Message(cMsg,lShow,lClean,lCRLF,lTrace)

DEFAULT lShow := .F.
DEFAULT lClean := .F.
DEFAULT cMsg := ""
DEFAULT lCRLF := .T.
DEFAULT lTrace := .T.

If __lInX31
	lClean := If(lClean,lClean,Len(cMessage) > 1024)
	
	If lShow
		MsgInfo(cMsg)
	EndIf
	If lClean
		cMessage := ""
	EndIf
	cMsg += If(lCRLF,CRLF,"")
	cMessage += cMsg
EndIf
If lTrace
	__cTrace += cMsg
EndIf
Return

Static Function X31OpenDbf(cDriver,cArq,cAlias,lShared,lReadOnly,lHelp)
Local lRet

DEFAULT lHelp := .T.

lRet := MsOpenDbf(.T.,cDriver,cArq,cAlias,lShared,lReadOnly,.F.,.F.)
If !lRet .and. lHelp
	__lError := .T.
	X31Message(STR0011 + Upper(cArq) + If(lShared," .",STR0012),.T.)  //"Nใo foi possํvel abrir "###" exclusivo."
EndIf
Return lRet


Function X31CompStru(aTarget,aSource,lTruncate,lTop)
Local nI		:= 0
Local nJ		:= 0
Local nPos		:= 0
Local lUnlike	:= .F.
Local nIntS, nIntT

lTruncate	:= .F.

For nI := 1 To Len( aTarget )
	
	nPos := Ascan( aSource, { |x| AllTrim( x[1] ) == AllTrim( aTarget [nI][1]) } )
	
	If ( nPos == 0 )
		lUnlike	:= .T.
	Else
		nIntS := aSource[nPos,3]-aSource[nPos,4]
		nIntT := aTarget[ni,3]-aTarget[ni,4]
		If aSource[npos,2] != "N"
			nIntS := aSource[nPos,3]
		EndIf
		If aTarget[ni,2] != "N"
			nIntT := aTarget[ni,3]
		EndIf
		If ( aSource [nPos][2] == aTarget[nI][2] )
			If nIntT == nIntS
				If ( aSource [nPos][4] <> aTarget[nI][4] )
					lUnlike	:= .T.
				EndIf
			Else
				If ( nIntS > nIntT )
					If !lTop .or. aTarget[ni][2] != "N"
						lTruncate := .T.
					EndIf
				EndIf
				lUnlike	:= .T.
			EndIf
		Else
			lUnlike	:= .T.
			lTruncate := .T.
		EndIf
	EndIf
	
	If ( lUnlike )
		Exit
	EndIf
Next

If ( ! lUnlike )
	For nI := 1 To Len( aSource )
		nPos := Ascan( aTarget, { |x| AllTrim( x[1] ) == AllTrim( aSource [nI][1]) } )
		If ( nPos == 0 )
			lUnLike := .T.
		EndIf
	Next
EndIf
Return( lUnlike )


Function X31IndErase(cAlias,cArq,cDriver)
Local lClose := .T.

If cDriver <> "TOPCONN"
	If cDriver == "BTVCDX"
		BTVDropIdxs()
	Else
		If (cDriver == "DBFCDX" .and. "CTREE" $ RealRdd()) .or. cDriver == "CTREECDX"
			CTreeDelIdx()
		Else
			lClose := .F.
			DbCloseArea()
			Ferase(cArq+RetIndExt())
		EndIf
	EndIf
EndIf

If lClose
	DbCloseArea()
EndIf
Return


Function X31Erase(cFile,cDriver)
Local lOk := .F.

DEFAULT cDriver		:= 'NONE'

If cDriver <> 'NONE'
	cFile := X31Ext(cFile,cDriver)
EndIf

If cDriver == 'NONE'
	lOk := (FErase(cFile) == 0)
Else
	lOk := MsErase(cFile,,cDriver)
EndIf
Return lOk


Static Function X31CopyFile (cSource,cTarget,cDriver)
Local lOk	:= .F.

If cDriver == NIL
	lOk	:= __CopyFile(cSource,cTarget)
Else
	cSource := UpdExt(cSource,cDriver)
	cTarget := UpdExt(cTarget,cDriver)
	lOk := MsCopyFile(cSource,cTarget)
EndIf
Return lOk


Static Function X31Append(cArquivo,cArqBackup,cDriver,lTruncate,aArqStru,aSX3Stru,cChave)
Local uResult
Local nJ
Local nNewPos
Local nMax
Local cResult

If lTruncate
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31OpenDbf(cDriver,cArqBackup,"OLD",.F.,.F.)
		
		//copiado do atualizador de versao
		DbSelectArea('OLD')
		DbGoTop()
		While ( !Eof() )
			DbSelectArea('NEW')
			DbAppend(.F.)
			
			For nJ := 1  To Len(aArqStru)    //Do OLD
				nNewPos := AScan(aSX3Stru,{|x| Alltrim(x[1]) == Alltrim(aArqStru[nJ,1])})
				
				If ( nNewPos > 0 )
					uResult := OLD->(FieldGet (nJ))
					
					If ( aArqStru[nJ,2] == aSX3Stru[nNewPos,2] ) .And. ( aArqStru[nJ,3] == aSX3Stru[nNewPos,3] ) .And. ( aArqStru[nJ,4] == aSX3Stru[nNewPos,4] )
						NEW->(FieldPut(nNewPos,uResult))
					Else
						If ( ValType(uResult) == 'D' )
							cResult := Dtos(uresult)
						ElseIf ( ValType(uResult) == 'L' )
							cResult := Iif(uResult, '1', '0')
						ElseIf ( ValType(uResult) == 'N' )
							cResult := AllTrim( Str(uResult, aArqStru[nJ][3],aArqStru[nJ][4]) )
						Else
							cResult := uResult
						EndIf
						
						If ( aSx3Stru[nNewPos,2] == 'D' )
							uResult := Stod( cResult )
						ElseIf ( aSx3Stru[nNewPos,2] == 'L' )
							uResult := ( Val(cResult) <> 0 )
						ElseIf ( aSx3Stru[nNewPos,2] == 'N' )
							nMax := aSX3Stru[nNewPos,3]
							
							If ( aSX3Stru[nNewPos,4] > 0 )
								nMax -= (aSX3Stru[nNewPos,4]+1)
							EndIf
							
							nMax := (10 ** nMax)
							uResult := Val(cResult)
							
							If ( uResult > nMax )
								uresult := 0
							EndIf
						Else
							If ( aSX3Stru[nNewPos,3] < aArqStru[nJ,3] )
								uResult := Subs(cresult, 1, aSX3Stru[nNewPos,3])
							Else
								uresult := cResult
							EndIf
						EndIf
					EndIf
					NEW->(FieldPut(nNewPos,uresult))
				EndIf
			Next
			MsRUnlock()
			DbSelectArea("OLD")
			DbSkip()
		End
	EndIf
Else
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31CanOpen(cDriver,cArqBackup)
		
		DbSelectArea('NEW')
		If !MsAppend(cArquivo,cArqBackup)
			X31Message(STR0013+cChave,.T.)  //"Nใo foi possํvel criar a nova tabela "
			__lError := .T.
		EndIf
	EndIf
EndIf

If Select('OLD') > 0
	OLD->(DbCloseArea())
EndIf

If Select('NEW') > 0
	NEW->(DbCloseArea())
EndIf
Return



Static Function X31CanOpen(cDriver,cFile)
Local lOk := .F.
Local cAlias := Alias()

If MsFile(cFile,,cDriver)
	lOk := X31OpenDbf(cDriver,cFile,'_TMPXWY',.F.,.F.)
	If lOk
		DbCloseArea()
	EndIf
EndIf

If !Empty(cAlias)
	DbSelectArea(cAlias)
EndIf
Return lOk


Static Function X31Ext(cArq,cDriver)
DEFAULT cDriver := 'DBFCDX'

If cDriver == 'TOPCONN'
	If '\' $ cArq
		cArq := Subs(cArq,Rat('\',cArq) + 1)
	EndIf
	cArq := StrTran(cArq,'.#DB','BKP')
	If '.' $ cArq
		cArq := Subs(cArq,1,At('.',cArq) - 1)
	EndIf
ElseIf cDriver == 'BTVCDX'
	cArq := StrTran(cArq,'.#DB','.#DT')
	cArq := StrTran(cArq,'.DBF','.DAT')
	If !('.' $ cArq)
		cArq := AllTrim(cArq) + '.DAT'
	EndIf
Else
	If !('.' $ cArq)
		cArq := AllTrim(cArq) + '.DBF'
	EndIf
EndIf
Return Upper(cArq)

Function UpdExt ( cArq, cDriver )
DEFAULT cDriver := 'DBFCDX'

If ( cDriver == 'TOPCONN' )
	
	If ( '\' $ cArq )
		cArq := Subs( cArq, Rat( '\', cArq ) + 1 )
	EndIf
	
	cArq := StrTran( cArq, '.#DB', 'BKP' )
	
	If ( '.' $ cArq )
		cArq := Subs( cArq, 1, At( '.', cArq ) - 1 )
	EndIf
	
ElseIf ( cDriver == 'BTVCDX' )
	
	cArq := StrTran( cArq, '.#DB', '.#DT' )
	cArq := StrTran( cArq, '.DBF', '.DAT' )
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + '.DAT'
	EndIf
	
ElseIf ( cDriver == 'CTREECDX' )
	
	cArq := StrTran( cArq, '.#DB', '.#DT' )
	cArq := StrTran( cArq, '.DBF', '.DTC' )
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + '.DTC'
	EndIf
	
Else
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + GetDbExtension()
	EndIf
	
EndIf

Return( Upper( cArq ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdSEP     ณ Autor ณ Marcelo Custodio     ณ Data ณ09/11/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza campos criados no arquivo SEP pelo dicionario de  ณฑฑ
ฑฑณ          ณ 09/11                                         c            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSEP()

dbSelectArea("SEP")

//Verifica se os campos existem
If SEP->( FieldPos("EP_FLAGPAR") ) > 0 .And. SEP->( FieldPos("EP_PARCELA") ) > 0
	
	dbSetOrder(1)
	
	While !SEP->(Eof())
		
		RecLock("SEP",.F.)
		SEP->EP_FLAGPAR := Iif(Empty(SEP->EP_FLAGPAR),"2",SEP->EP_FLAGPAR)//Nao
		SEP->EP_PARCELA := IIf(Empty(SEP->EP_PARCELA),"01",SEP->EP_PARCELA)//Padrao, 01
		MsUnlock()
		SEP->( dbSkip() )
		
	EndDo
	
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdSEA     ณ Autor ณ Fabio Alves          ณ Data ณ14/03/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza campos criados no arquivo SEA pelo dicionario de  ณฑฑ
ฑฑณ          ณ 05/03/2007                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSEA()

dbSelectArea ("SEA")

dbSetOrder (1)
If SC5->C5_NUMNF == SE1->E1_NUM
	Reclock ("SEA",.F.)
	SEA->EA_DESCRI := IIf(Empty(SEA->EA_DESCRI),SE1->E1_DESCRI,SEA->EA_DESCRI)
	MsUnlock()
	dbSelectArea ("SEA")
	dbSkip()
EndIf
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdSAG     ณ Autor ณ Fabio Alves Silva    ณ Data ณ11/04/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza campos criados no arquivo SAG pelo dicionario de  ณฑฑ
ฑฑณ          ณ 11/04/2007                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSAG()

dbSelectArea("SAG")
dbSetOrder(1)

//Verifica se os campos existem
If SAG->( FieldPos("AG_LOCAL") ) > 0 .And. SAG->( FieldPos("AG_DESCRI") ) > 0
	
	dbSelectArea ("SB1")
	dbSetOrder (1)
	
	SAG->( dbSetOrder(1) )
	
	While !SB1->(Eof())
		SAG->( dbGoTop() )
		If !SAG->(dbSeek(xFilial("SAG")+SB1->B1_LOCAL)) 
			Reclock ("SAG",.T.)
			SAG->AG_FILIAL := Iif(Empty(SAG->AG_FILIAL),xFilial("SAG"),SAG->AG_FILIAL)
			SAG->AG_LOCAL  := Iif(Empty(SAG->AG_LOCAL),SB1->B1_LOCAL,SAG->AG_LOCAL)
			SAG->AG_DESCRI := Iif(Empty(SAG->AG_DESCRI),STR0030+SB1->B1_LOCAL,SAG->AG_DESCRI)
			MsUnlock()
		Endif
		SB1->(dbSkip())
	End
	
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdSF2     ณ Autor ณ Fabio Alves Silva    ณ Data ณ02/07/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza campos criados no arquivo SF2 pelo dicionario de  ณฑฑ
ฑฑณ          ณ 02/07/2007                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSF2()

dbselectarea("SF2")
SF2->(dbsetorder(1))
SF2->(dbGotop())
While SF2->(!Eof())
	If !Empty(SF2->F2_DOC)
		Reclock("SF2",.F.)
		SF2->F2_STATUS:= IIf(Empty(SF2->F2_STATUS),"1",SF2->F2_STATUS)
		Msunlock()
	Endif
	SF2->(dbSkip())
End
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdSA1     ณ Autor ณ Fabio Alves Silva    ณ Data ณ11/07/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza campos criados no arquivo SA1 pelo dicionario de  ณฑฑ
ฑฑณ          ณ 11/07/2007                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSA1()
dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

While SA1->(!Eof())
	
	Reclock("SA1",.F.)
	SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),Iif(SA1->A1_IDENT=="1","S","N"),SA1->A1_CLIENTE)
	SA1->A1_FORNEC  := IIf(Empty(SA1->A1_FORNEC),Iif(SA1->A1_IDENT =="2","S","N"),SA1->A1_FORNEC)
	SA1->A1_VEND    := IIf(Empty(SA1->A1_VEND),Iif(SA1->A1_IDENT=="3","S","N"),SA1->A1_VEND)
	MsUnlock()
	SA1->(dbSkip())
EndDo
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdSA1R     ณ Autor ณ Fabio Alves Silva    ณ Data ณ11/07/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza campos criados no arquivo SA1 pelo dicionario de  ณฑฑ
ฑฑณ          ณ 19/07/2007                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSA1R()
Local nx 

dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

For nx:= 1 to len (cArray)

    Reclock ("SA1",.F.)	
	If cArray [nx][2] == "S"     
		SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),"S",SA1->A1_CLIENTE)
	Else
		SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),"N",SA1->A1_CLIENTE)
	EndIf	
	
	If cArray [nx][3] == "S"
		SA1->A1_FORNEC := IIf(Empty(SA1->A1_FORNEC),"S",SA1->A1_FORNEC)
	Else
		SA1->A1_FORNEC := IIf(Empty(SA1->A1_FORNEC),"N",SA1->A1_FORNEC)
	EndIf 	
	
	If cArray [nx][4] == "S" 	 
		SA1->A1_VEND := IIf(Empty(SA1->A1_VEND),"S",SA1->A1_VEND)
	Else
		SA1->A1_VEND := IIf(Empty(SA1->A1_VEND),"N",SA1->A1_VEND)
	EndIf
	MsUnlock() 
	SA1->(dbSkip())
			
Next nx  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณUpdSA12308 ณ Autor ณ Marcelo Custodio     ณ Data ณ23/08/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza campo A1_TIPO para excluir opcoes de importacao e ณฑฑ
ฑฑณ          ณ exportacao no cadastro de pessoas                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSA12308()

dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

While !SA1->(Eof())

	If SA1->A1_TIPO $ "56"
	    Reclock ("SA1",.F.)	
		SA1->A1_TIPO = "7"
		MsUnlock() 
	EndIf
	SA1->(dbSkip())
EndDo

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    UpdTB050907 ณ Autor ณ Rodrigo Aquino       ณ Data ณ05/09/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ verifica todos as tabelas que possuem um codigo de CFOP 
ฑฑณ          ณ se estes codigo tiverem 3 digitos... eles serใo substituidos
			   por um codigo 0000 - indicando ausencia de CFOP, pois de 
			   acordo com a ultima lei, nใo hแ mais c๓digos com 3 digitos.ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdTB050907()

dbselectarea("SD1")
SD1->(dbGotop())
While SD1->(!Eof())
	If LEN(ALLTRIM(SD1->D1_CFOP)) == 3
		Reclock("SD1",.F.)
		SD1->D1_CFOP:="0000"
		Msunlock()
	Endif
	SD1->(dbSkip())
End


dbselectarea("SD2")
SD2->(dbGotop())
While SD2->(!Eof())
	If LEN(ALLTRIM(SD2->D2_CFOP)) == 3
		Reclock("SD2",.F.)
		SD2->D2_CFOP:="0000"
		Msunlock()
	Endif
	SD2->(dbSkip())
End


dbselectarea("SC6")
SC6->(dbGotop())
While SC6->(!Eof())
	If LEN(ALLTRIM(SC6->C6_CFOP)) == 3
		Reclock("SC6",.F.)
		SC6->C6_CFOP:="0000"
		Msunlock()
	Endif
	SC6->(dbSkip())
End
 

dbselectarea("SF4")
SF4->(dbGotop())
While SF4->(!Eof())
	If LEN(ALLTRIM(SF4->F4_CF)) == 3
		Reclock("SF4",.F.)
		SF4->F4_CF:="0000"
		Msunlock()
	Endif
	SF4->(dbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    DltTB050907 ณ Autor ณ Rodrigo Aquino       ณ Data ณ05/09/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ apaga todos os registros que possuem 3 digitos da tabela CFOP
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function DltTB050907()
      
dbSelectArea("SFF")
SFF->(dbGotop())
//modificando o registro 000 que indica a ausencia de CFOP de "000" para "0000"
While SFF->(!Eof())
	If ALLTRIM(SFF->FF_COD) == "000"
		Reclock("SFF",.F.)
		SFF->FF_COD := "0000"
		MsUnlock() 
		exit
	Endif
	SFF->(dbSkip())
End

SFF->(dbGotop())
While SFF->(!Eof())
	If LEN(ALLTRIM(SFF->FF_COD)) == 3
		RecLock("SFF",.F.)
		dbDelete()
		MsUnlock()
	Endif
	SFF->(dbSkip())
End

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o  UpdFilial1302 ณ Autor ณ Rodrigo Aquino       ณ Data ณ13/02/2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualizao do conteudo do campo filial, incluindo "  " ou a filial 
               corrente - caso seja exclusivo
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdFilial1302()
Local nCont := 0
Local nTotal := 0   

//Local aTabs := {"SA1","SA6","SED","SA2","SE1","SE2","SE3","SEP","SM2","SE5","SE9","SA7","SE8","SB1","SAH","SAG","SBM","SE6","SC0","SC1","SC7","SC8","SB2","SF1","SD1","SF4","SFF","SFC","SD3","SF5","SB9","SD2","SC5","SC6","SFB","SEK","SEL","SFG","SFH","SFE","SF2","SG1","SX6","SF7","SA8","SA9","SC2","ST3","SX1","SD4","SFI","SAA","SAB","SAC","SAD","SAE","SAF","SEB","SEC","SEE","SEF","SBX","SBZ","SEG","SEH","SEI","SEJ","SEM","SEN","SEO","SF3","SER"}
Local aTabs := smallBra(); //buscando todas as tabelas que estao geradas no smallbra - dessa forma, teremos certeza de que nao faltara nenhuma no momento da transicao da filial

Local cPrefCpo := ""

nTotal := Len( aTabs )

For nCont := 1 to nTotal
	
	If AliasInDic(aTabs[nCont,1]) 
	
		dbselectarea(aTabs[nCont,1]) 
		Set Index To
		(aTabs[nCont,1])->(dbGotop())
		
		If aTabs[nCont,1] == "SC7"
			While SC7->(!Eof())
				Reclock("SC7",.F.)
				SC7->C7_FILENT := IIf(Empty(SC7->C7_FILENT),xFilial("SC7"),SC7->C7_FILENT)
				SC7->C7_FILCOB := IIf(Empty(SC7->C7_FILCOB),xFilial("SC7"),SC7->C7_FILCOB)
				Msunlock()
				SC7->(dbSkip())
			End
		EndIf
		
		//formando o nome do campo
		cPrefCpo := substr(aTabs[nCont,1], 2, 2)+"_FILIAL"
		
		While (aTabs[nCont,1])->(!Eof())
			Reclock(aTabs[nCont,1],.F.)
			&(cPrefCpo) := xFilial(aTabs[nCont,1])
			Msunlock()
			(aTabs[nCont,1])->(dbSkip())
		EnddO
		
		dbselectarea(aTabs[nCont,1]) 
		dbCloseArea()
		ChkFile(aTabs[nCont,1])
		
	EndIf
	
next

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdTES2602บAutor  ณFluvio              บ Data ณ  02/26/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualizacao do campo INPISCO da tabela SF4                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function UpdTES2602()
	
dbselectarea("SF4") 
SF4->(dbGotop())
		
While SF4->(!Eof())
	Reclock("SF4",.F.)
	SF4->F4_INPISCO := IIf(Empty(SF4->F4_INPISCO),"2",SF4->F4_INPISCO)
	Msunlock()
	SF4->(dbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSA1CredบAutor  ณFluvio              บ Data ณ  02/27/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campos criados no arquivo SA1 para implementacao   บฑฑ
ฑฑบ          ณdo Limite de credito.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSA1Cred()
dbselectarea("SA1")
SA1->(dbGotop())

While SA1->(!Eof())
	
	Reclock("SA1",.F.)
	SA1->A1_LIMCRED := IIf(Empty(SA1->A1_LIMCRED),0,SA1->A1_LIMCRED)
	SA1->A1_CREDITO := IIf(Empty(SA1->A1_CREDITO),"N",SA1->A1_CREDITO)
	MsUnlock()
	SA1->(dbSkip())
EndDo
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSEFilO บAutor  ณJorge               บ Data ณ  02/27/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campos criados nos arquvos do financeiro           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdSEFilO(aArqus)

Local nxI
Local cCpoFil

For nxI := 1 To Len(aArqus)
	dbSelectArea(aArqus[nxI])
	dbGoTop()
	cCpoFil := Substr(aArqus[nxI],2,2)+"_FILORIG"
	While !Eof()
		RecLock(aArqus[nxI],.F.)
		&(cCpoFil) := cFilAnt
		MsUnLock()
		dbSkip()
	EndDo
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFDelSX1   บAutor  ณDaniel Matos        บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDeleta pergunta                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FDelSX1(cGrupo)

Local aAreSX1 := {}

dbSelectArea("SX1")
aAreSX1:=GetArea()
dbSeek(cGrupo)
While(!Eof() .And. SX1->X1_GRUPO == cGrupo)
	Reclock("SX1",.F.)
	dbDelete()	
	MsUnlock()
	SX1->(dbSkip())
EndDo
RestArea(aAreSX1)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuAti   บAutor  ณDaniel Matos        บ Data ณ  03/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campos (A1_ATIVO/B1_ATIVO)                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuAti()

Local aAreSA1 := {}
Local aAreSB1 := {}

dbSelectArea("SA1")
aAreSA1:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SA1",.F.)
	SA1->A1_ATIVO:="1"	
	MsUnlock()
	SA1->(dbSkip())
EndDo

dbSelectArea("SB1")
aAreSB1:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SB1",.F.)
	SB1->B1_ATIVO:="1"	
	MsUnlock()
	SB1->(dbSkip())
EndDo
RestArea(aAreSA1)
RestArea(aAreSB1)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFVerCadFilบAutor  ณDaniel Matos        บ Data ณ  03/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se a estrutura do array aStrNew ้ igual a estruturaบฑฑ
ฑฑบ          ณdo CADFIL. Se for diferente cria nova estrutura.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ21/07/08  ณRafael Almeida ณ Alterada a estrutura do array a ser        ณฑฑ
ฑฑณ          ณ               ณ retornado.								  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FVerCadFil()

Local aStrNew:={}

aAdd(aStrNew,{"COD",'C',4,0})
aAdd(aStrNew,{"DESCRICAO",'C',9,0})
aAdd(aStrNew,{"EMPRESA",'C',80,0})
aAdd(aStrNew,{"PAIS",'C',18,0})
aAdd(aStrNew,{"ENDERECO",'C',80,0})
aAdd(aStrNew,{"CNPJ",'C',18,0})
aAdd(aStrNew,{"TELEFONE",'C',18,0})
aAdd(aStrNew,{"ACCESS",'C',1,0})
aAdd(aStrNew,{"CIDADE",'C',40,0})
aAdd(aStrNew,{"ESTADO",'C',2,0})
aAdd(aStrNew,{"BAIRRO",'C',30,0})
aAdd(aStrNew,{"CEP",'C',10,0})
aAdd(aStrNew,{"INSCR",'C',18,0})
aAdd(aStrNew,{"FAX",'C',15,0})
aAdd(aStrNew,{"MAIL",'C',35,0})
aAdd(aStrNew,{"FANTASIA",'C',80,0,"Nome Fantasia",{"Nome Fantasia",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})
aAdd(aStrNew,{"TPINSC",'N',01,0,"Tipo IE",{"Tipo IE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''}) 
aAdd(aStrNew,{"INSMUN",'C',18,0,"Inscr.Municipal",{"Inscr.Municipal",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 
aAdd(aStrNew,{"CODMUN",'C',07,0,"Cod. Municipio",{"Cod. Municipio",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 
aAdd(aStrNew,{"NIRE",'C',25,0,"NIRE",{"NIRE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 
aAdd(aStrNew,{"DTNIRE",'D',08,0,"Data NIRE",{"Data NIRE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                         
aAdd(aStrNew,{"CNAE",'C',07,0,"CNAE",{"CNAE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 

FStrCadFil(aStrNew)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuSA8   บAutor  ณDaniel Matos        บ Data ณ  04/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere Estado EX no SA8                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuSA8()

Local aAreSA8:={}

dbSelectArea("SA8")
aAreSA8:=GetArea()
dbSetOrder(1)
If !dbSeek(xFilial("SA8")+"EX")
	RecLock("SA8",.T.)
	Replace	A8_FILIAL With xFilial("SA8")
	Replace	A8_SIGLA  With "EX"
	Replace	A8_DESCRI With "EXTERIOR"
	MsUnlock()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAllTablesบAutor  ณJorge               บ Data ณ  02/27/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna todas as tabelas do produto em um array             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function FAllTables()

Local aTables := {}
Local aDicBra := SmallDic()
Local nxI                := 1

For nxI := 1 To Len(aDicBra)
	aadd(aTables,aDicBra[nxI,1])
Next      

Return(aTables)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuFre   บAutor  ณDaniel Matos        บ Data ณ  16/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campo (FR4_FRETICM)                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuFre()

Local aAreSF4 := {}

dbSelectArea("SF4")
aAreSF4:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SF4",.F.)
	SF4->F4_FRETICM:="1"	
	MsUnlock()
	SF4->(dbSkip())
EndDo

RestArea(aAreSF4)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuOriSC5บAutor  ณDaniel Matos        บ Data ณ  23/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campo (C5_ORIGEM)                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuOriSC5()

Local aAreSC5 := {}

dbSelectArea("SC5")
aAreSC5:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SC5",.F.)
	SC5->C5_ORIGEM:="P"
	MsUnlock()
	SC5->(dbSkip())
EndDo

RestArea(aAreSC5)

Return Nil




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuLayFatบAutor  ณDaniel Matos        บ Data ณ  17/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApenda campos no Layout de Impressao referentes a FATURA    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuLayFat()

Local aLayout := {}
Local cCod := ""
Local cLay := 0
Local nCol := 0
Local nColF := 0
Local nLin := 0
Local nLinF := 0
Local nPos := 0
Local nPosN := 0

dbSelectArea("SAD")
dbGoTop()
While (!Eof())

	aLayout := Car_Layout(SAD->AD_COD)
	nPos:=ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURAS"})
	nPosN:=ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURA_NUMERO"})
	
	If nPos > 0 .And. nPosN == 0
	
		cCod := SAD->AD_COD
		cLay := SAD->AD_TLAYOUT
		nLin := aLayout[nPos][LAYOUT_LINHA_INICIAL]
		nLinF := aLayout[nPos][LAYOUT_LINHA_FINAL]
		nCol := aLayout[nPos][LAYOUT_COLUNA_INICIAL]
		
		dbSelectArea("SAF")
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1"
		SAF->AF_CAMPO   := "FATURA_NUMERO"	
		SAF->AF_DESCCPO := "FATURA NUMERO"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := '""'
		MsUnlock()
		
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1'
		SAF->AF_CAMPO   := "FATURA_DATA"	
		SAF->AF_DESCCPO := "FATURA DATA"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := '""'
		MsUnlock()
		
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1'
		SAF->AF_CAMPO   := "FATURA_VALOR"	
		SAF->AF_DESCCPO := "FATURA VALOR"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := "V225"
		SAF->AF_ORDEM   := "990"
		MsUnlock()
		
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_NUMERO"	
		SAE->AE_DESCCPO := "FATURA NUMERO"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+10
		SAE->AE_ALIAS   := "SC5"
		MsUnlock()	
	
		nCol+=15	
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_DATA"	
		SAE->AE_DESCCPO := "FATURA DATA"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+9
		SAE->AE_ALIAS   := "SC5"
		MsUnlock()
		
		nCol+=30	
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_VALOR"	
		SAE->AE_DESCCPO := "FATURA VALOR"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+15
		SAE->AE_ALIAS   := "SC5"
		SAE->AE_ORDEM   := "990"	
		MsUnlock()			
		
	EndIf

	dbSelectArea("SAD")
	dbSkip()
EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuSAG  บAutor  ณAdalton Martins Gomesบ Data ณ  16/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere registro de controle de qualidade "CQ" em SAG        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*
Static Function FAtuSAG()
Local _aarea:=GetArea()			

DBselectArea("SAG")
RecLock("SAG", !dbseek(xFilial("SAG")+"CQ"))
SAG->AG_FILIAL:=xFilial("SAG")
SAG->AG_LOCAL:="CQ"
SAG->AG_DESCRI:=STR0031 //"CONTROLE DE QUALIDADE"
MsUnLock()			
RestArea(_aarea)
Return Nil
*/


Static Function FRetSF4()

dbSelectArea("SF4")
dbGoTop()
While (!Eof())

	Reclock("SF4",.F.)
	SF4->F4_RETPIS := "2"
	SF4->F4_RETCOF := "2"
	MsUnlock()

	SF4->(dbSkip())
EndDo

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAltSF3SFZบAutor  ณDaniel Matos        บ Data ณ  30/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAltera็ใo de SF3 para SF8                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAltSF3SFZ
Local cNewArq := ""
Local cRootPath := GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")
Local cStartPath := GetPvProfString(GetEnvServer(),"StartPath","","totvsappserver.ini")
Local aStruSF3 := {}

If AliasInDic("SF3")
//	dbSelectArea("SF3")                                                                         
	aStruSF3 := SF3->(dbStruct())
	//Estrutura do SF3 qdo era a table de substitui็ใo tributแria
	If Len(aStruSF3) == 7
	
		Select("SFZ")
		
		#IFDEF TOP
		
			Begin Transaction 
				cQuery  := "SELECT F3_FILIAL, "
				cQuery  += "	   F3_CODPROD, "
				cQuery  += "	   F3_DESCRI, "
				cQuery  += "	   F3_EST, "
				cQuery  += "	   F3_TIPO, "
				cQuery  += "	   F3_VALOR, "
				cQuery  += "	   F3_ALIQUF, "
				cQuery  += "	   D_E_L_E_T_, "
				cQuery  += "	   R_E_C_N_O_ "
				cQuery  += "INTO #SF3TMP "
				cQuery  += "FROM SF3 "
				cQuery  += " "
				cQuery  += "INSERT INTO SFZ "
				cQuery  += "SELECT * FROM #SF3TMP "
				cQuery  += " "
				cQuery  += "DELETE SF3 "
																
				TCSqlExec(cQuery)
			End Transaction
								
		#ELSE
			If X31CopyFile(cRootPath+"DATA\"+"SF3.DTC",cRootPath+cStartPath+"SF3PARASFZ.DTC")
				
				cNewArq := 'SF3PARASFZ'
				dbUseArea(.T.,'CTREE',cNewArq,, .F., .F.)		
				dbSelectArea(cNewArq)
				
				Copy To &cNewArq Delimited
				
				dbSelectArea("SFZ")
				Append From &cNewArq Delimited
				
				If !TcDelfile("SF3")
					Ferase(cRootPath+"DATA\SF3"+GetDBExtension())
					Ferase(cRootPath+"DATA\SF3"+OrdBagExt())			
				EndIf		
				
			EndIf
		#ENDIF
			
	EndIf
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFVerComparบAutor  ณDaniel Matos        บ Data ณ  30/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se compras estแ especifico e faturamento comp. e   บฑฑ
ฑฑบ          ณvice versa.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FVerCompar

Local cAcsCom:=""
Local cAcsFat:=""

/*
"001","Financeiro"
"002","Compras"
"003","Estoque"
"004","Faturamento"
*/

If ( Select("FILINFO") > 0 )
	  	
	dbSelectArea("FILINFO")
	dbSetOrder(1)
	dbSeek("002")
	If !Eof()
		cAcsCom:=FILINFO->ACCESS
	EndIf
	
	dbSelectArea("FILINFO")
	dbSetOrder(1)
	dbSeek("004")
	If !Eof()
		cAcsFat:=FILINFO->ACCESS
	EndIf
	
	Do Case
		Case cAcsCom=="N" .And. cAcsFat=="S"
			dbSelectArea("FILINFO")
			dbSetOrder(1)   
			dbSeek("004")
			Reclock("FILINFO",.F.)
			Replace ACCESS With "N"			
			MsUnlock()			
			Aviso("ATENCAO","O m๓dulo de FATURAMENTO nใo terแ o tipo de acesso centralizado!",{'Ok'})
		Case cAcsCom=="S" .And. cAcsFat=="N"
			dbSelectArea("FILINFO")
			dbSetOrder(1)   
			dbSeek("002")
			Reclock("FILINFO",.F.)
			Replace ACCESS With "N"
			MsUnlock()
			Aviso("ATENCAO","O m๓dulo de COMPRAS nใo terแ o tipo de acesso centralizado!",{'Ok'})
	EndCase
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuLvrTesบAutor  ณDaniel Matos        บ Data ณ  30/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campos na TES do Livro Fiscal                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuLvrTes

dbSelectArea("SF4")
dbGoTop()

While ( !Eof() ) 

	Reclock("SF4",.F.)
	Replace F4_LFICM With "1"
	Replace F4_LFIPI With "1"
	MsUnlock()

	SF4->(dbSkip())
EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuSF4  บAutor  ณRafael Almeida				ณ  20/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza os campos F4_PODER3, F4_CSTPIS, F4_CSTCOF          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                   
Static Function FAtuSF4()

Local aAreaOld := GetArea()

dbSelectArea("SF4")
dbSetOrder(1)

While SF4->(!Eof())   

	RecLock("SF4",.F.)
	If Empty(SF4->F4_PODER3)
		SF4->F4_PODER3 := "N"
	EndIf           
	
	If Empty(SF4->F4_CSTPIS) .And. SF4->F4_PISCOF $ "1/3" 
		SF4->F4_CSTPIS := "01"
	EndIf     

	If Empty(SF4->F4_CSTCOF) .And. SF4->F4_PISCOF $ "2/3" 
		SF4->F4_CSTCOF := "01"
	EndIf     

	SF4->(MsUnlock())
	SF4->(dbSkip())
EndDo

RestArea(aAreaOld)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuSAG  บAutor  ณAdalton Martins Gomesบ Data ณ  16/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere registro de controle de qualidade "CQ" em SAG        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuSAG()
Local _aarea:=GetArea()			

DBselectArea("SAG")
RecLock("SAG", !dbseek(xFilial("SAG")+"CQ"))
SAG->AG_FILIAL:=xFilial("SAG")
SAG->AG_LOCAL:="CQ"
SAG->AG_DESCRI:=STR0031 //"CONTROLE DE QUALIDADE"
MsUnLock()			
DBselectArea("SB1")
dbsetorder(1)
dbgotop()
while !eof()
  if ALLTRIM(SB1->B1_CQ)==""
	RecLock("SB1", .F.)
	SB1->B1_CQ:="2" //NรO CONTROLA
	MsUnLock()			  
  endif
  dbskip()
enddo
RestArea(_aarea)
Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuRateioบAutor  ณDaniel Matos        บ Data ณ  01/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Deleta resgitros de rateio no SDE se nao existir o tํtulo. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuRateio()

dbSelectArea("SDE")
dbGoTop()
While ( SDE->(!EoF()) )
    
	//Contas a Pagar
	If AllTrim(SDE->DE_Origem) == "SM1M020"
		dbSelectArea("SE2")
		dbSetOrder(1) //E2_FILIAL, E2_NUM, E2_PARCELA, E2_TIPO, E2_PESSOA, E2_SERIE, R_E_C_N_O_, D_E_L_E_T_
		If !dbSeek(xFilial("SE2")+SDE->DE_Doc+SDE->DE_ParcIte+SDE->DE_Tipo+SDE->DE_Pessoa+SDE->DE_Serie)
			dbSelectArea("SDE")
			Reclock("SDE",.F.)
			dbDelete()
			MsUnlock()
		EndIf
	EndIf

	//Contas a Receber
	If AllTrim(SDE->DE_Origem) == "SM1M010"
		dbSelectArea("SE1")
		dbSetOrder(1)
		If !dbSeek(xFilial("SE1")+SDE->DE_Doc+SDE->DE_ParcIte+SDE->DE_Tipo+SDE->DE_Pessoa+SDE->DE_Serie)
			dbSelectArea("SDE")
			Reclock("SDE",.F.)
			dbDelete()
			MsUnlock()
		EndIf
	EndIf

	SDE->(dbSkip())
EndDo

Return ( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuSF4  บAutor  ณRafael Almeida				ณ  20/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza os campos B1_RASTRO                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                   
Static Function FAtuLote()

Local aAreaOld := GetArea()

dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()
While SB1->(!Eof())   
	If Empty(SB1->B1_RASTRO)
		RecLock("SB1",.F.)
		SB1->B1_RASTRO := "N"
		SB1->(MsUnlock())
	EndIf           

	SB1->(dbSkip())
EndDo

RestArea(aAreaOld)

Return Nil



Static Function FSA1020809()

SA1->(dbGoTop())
While SA1->( ! EoF() )

	Reclock("SA1",.F.)
	SA1->A1_TPCGC := IIf(!Empty(SA1->A1_CGC).And.Len(AllTrim(SA1->A1_CGC))==11,"F",Iif(!Empty(SA1->A1_CGC).And.Len(AllTrim(SA1->A1_CGC))==14,"J",""))
	MsUnlock()
		
	SA1->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuMashupบAutor  ณDaniel A.M. Moreira           02/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza informa็๕es do Mashup TOTVS                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function FAtuMashup

Local cPesqA1 := xFilial("SXV")+"Correios.PesquisaCEP                    SA1"
Local cPesqA2 := xFilial("SXV")+"Correios.PesquisaCEP                    SA2"
Local cPesqA6 := xFilial("SXV")+"Correios.PesquisaCEP                    SA6"
Local cPesqRF := xFilial("SXV")+"ReceitaFederal.CPF_CNPJ                 SA1"
Local cMemoA1 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A1_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A1_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A1_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A1_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A1_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A1_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
Local cMemoA2 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A2_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A2_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A2_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A2_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A2_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A2_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
Local cMemoA6 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A6_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A6_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A6_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A6_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A6_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A6_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'

SXV->(dbSetOrder(1))
If SXV->(dbSeek(cPesqA1))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA1
	MsUnlock()
EndIf

If SXV->(dbSeek(cPesqA2))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA2
	MsUnLock()	
EndIf

If SXV->(dbSeek(cPesqA6))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA6
	MsUnLock()	
EndIf

If SXV->(dbSeek(cPesqRF))
	RecLock("SXV",.F.)
	SXV->XV_Type   := "SOAMashupStudioService"
	MsUnLock()
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGIniRefRatบAutor  ณDaniel A.M. Moreira           02/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefreshRate no INI do server (sobe servi็o do WF)           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function GIniRefRat

If "WFONSTART" $ GetPvProfString("ONSTART","JOBS","",GetSrvIni())
                DeleteKeyIni( "ONSTART", "REFRESHRATE",GetSrvIni())
                WritePProString ("ONSTART", "REFRESHRATE", "180",GetSrvIni())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFSEAcomSC5บAutor  ณDaniel A.M. Moreira           06/16/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ao excluir um PDV deve ser excluํdo tamb้m a tabela SEA.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FSEAcomSC5

SEA->(dbGotop())
While (! SEA->(EoF()))
	SC5->(dbSetOrder(1))
	If !SC5->(dbSeek(xFilial("SC5")+SEA->EA_Num))
		Reclock("SEA",.F.)
		dbDelete()
		MsUnlock()
	EndIf
    SEA->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFSDEcomSF2บAutor  ณFluvio                        06/19/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ao excluir um NF de Saida deve ser excluํdo tamb้m a       บฑฑ
ฑฑบ          ณ tabela SDE.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FSDEcomSF2

SDE->(dbGotop())
While (! SDE->(EoF()))
	SF2->(dbSetOrder(1))
	If !SF2->(dbSeek(xFilial("SF2")+SDE->DE_DOC))
		Reclock("SDE",.F.)
		dbDelete()
		MsUnlock()
	EndIf
    SDE->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuTabPrcบAutor  ณDaniel A.M. Moreira           10/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campos e tabelas referentes a tabela de pre็os.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function FAtuTabPrc

SA1->(dbGotop())
While (! SA1->(EoF()))

	If !Empty(SA1->A1_Tabela) .And. Len(AllTrim(SA1->A1_Tabela)) <> 3
		Reclock("SA1",.F.)
		SA1->A1_Tabela := "00"+AllTrim(SA1->A1_Tabela)
		MsUnlock()
	EndIf

	SA1->(dbSkip())
EndDo

SC5->(dbGotop())
While (! SC5->(EoF()))

	If !Empty(SC5->C5_Tabela)  .And. Len(AllTrim(SC5->C5_Tabela)) <> 3
		Reclock("SC5",.F.)
		SC5->C5_Tabela := "00"+AllTrim(SC5->C5_Tabela)
		MsUnlock()
	EndIf

	SC5->(dbSkip())
EndDo

SF2->(dbGotop())
While (! SF2->(EoF()))

	If !Empty(SF2->F2_Tabela) .And. Len(AllTrim(SF2->F2_Tabela)) <> 3
		Reclock("SF2",.F.)
		SF2->F2_Tabela := "00"+AllTrim(SF2->F2_Tabela)
		MsUnlock()
	EndIf

	SF2->(dbSkip())
EndDo

DA0->(dbSetOrder(1))
If DA0->(!dbSeek(xFilial("DA0")+"001"))
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := "001"
	DA0->DA0_DESCRI := "PADRรO"
	DA0->DA0_DATDE  := CTOD("01/01/2000")
	DA0->DA0_DATATE := CTOD("31/12/2099")
	DA0->DA0_ATIVO  := "1"
	MsUnlock()
	ConfirmSx8()
EndIf

DA0->(dbSetOrder(1))
If DA0->(!dbSeek(xFilial("DA0")+"002"))
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := "002"
	DA0->DA0_DESCRI := "PROMOCIONAL"
	DA0->DA0_DATDE  := CTOD("01/01/2000")
	DA0->DA0_DATATE := CTOD("31/12/2099")
	DA0->DA0_ATIVO  := "1"
	MsUnlock()
	ConfirmSx8()
EndIf

DA0->(dbSetOrder(1))
If DA0->(!dbSeek(xFilial("DA0")+"003"))
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := "003"
	DA0->DA0_DESCRI := "PREFERENCIAL"
	DA0->DA0_DATDE  := CTOD("01/01/2000")
	DA0->DA0_DATATE := CTOD("31/12/2099")
	DA0->DA0_ATIVO  := "1"	
	MsUnlock()
	ConfirmSx8()
EndIf
Return Nil



Static Function FZapSx5

SX5->(dbGoTop())
While SX5->(!EoF())
	RecLock("SX5",.F.)
	dbDelete()
	MsUnlock()
	SX5->(dbSkip())
EndDo
			
Return Nil



Static Function FLibSX598

SX5->(dbSeek(xFilial("SX5")+"98"))
While SX5->(!EoF()) .And. SX5->X5_Tabela == "98"
	RecLock("SX5",.F.)
	SX5->X5_LIBINC := "S"
	MsUnlock()
	SX5->(dbSkip())
EndDo

Return Nil
Static Function FAtuDtFb() 

Local aAreaOld := GetArea()

dbSelectArea("SB1")
dbSetOrder(1)              
dbGoTop()
While SB1->(!Eof()) 
	If SB1->B1_RASTRO == "N"
		SB1->(dbSkip())     
		Loop
	EndIf   
	
	dbSelectArea("SB2")
	dbSetOrder(1)            
	dbSeek(xFilial("SB2")+SB1->B1_CODPROD)
	While SB2->(!Eof()).And. SB1->B1_CODPROD == SB2->B2_CODPROD
		If Empty(SB2->B2_LOTE)	
			SB2->(dbSkip())
			Loop
		EndIf                             
		If Empty(SB2->B2_DTFABRI) .And. !Empty(SB2->B2_LOTE)
			RecLock("SB2",.F.)
			SB2->B2_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SB2->(dbSkip())
	EndDo

	dbSelectArea("SD1")
	dbSetOrder(2) 
	dbSeek(xFilial("SD1")+SB1->B1_CODPROD)
	While SD1->(!Eof()).And. SB1->B1_CODPROD == SD1->D1_CODPROD
		If Empty(SD1->D1_DTFABRI) .And. !Empty(SD1->D1_LOTE)
			RecLock("SD1",.F.)
			SD1->D1_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SD1->(dbSkip())
	EndDo
	
	dbSelectArea("SD3")
	dbSetOrder(1)
	dbSeek(xFilial("SD3")+SB1->B1_CODPROD)
	While SD3->(!Eof()).And. SB1->B1_CODPROD == SD3->D3_CODPROD
		If Empty(SD3->D3_DTFABRI) .And. !Empty(SD3->D3_LOTE)
			RecLock("SD3",.F.)
			SD3->D3_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SD3->(dbSkip())
	EndDo
	
	dbSelectArea("SB9")
	dbSetOrder(1)      
	dbSeek(xFilial("SB9")+SB1->B1_CODPROD)
	While SB9->(!Eof()).And. SB1->B1_CODPROD == SB9->B9_CODPROD
		If Empty(SB9->B9_DTFABRI) .And. !Empty(SB9->B9_LOTE)
			RecLock("SB9",.F.)
			SB9->B9_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SB9->(dbSkip())
	EndDo
	
	dbSelectArea("SD2")
	dbSetOrder(2)           
	dbSeek(xFilial("SD2")+SB1->B1_CODPROD)
	While SD2->(!Eof()).And. SB1->B1_CODPROD == SD2->D2_CODPROD
		If Empty(SD2->D2_DTFABRI) .And. !Empty(SD2->D2_LOTE)
			RecLock("SD2",.F.)
			SD2->D2_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SD2->(dbSkip())
	EndDo
	
	dbSelectArea("SC6")
	dbSetOrder(2)  
	dbSeek(xFilial("SC6")+SB1->B1_CODPROD)
	While SC6->(!Eof()).And. SB1->B1_CODPROD == SC6->C6_CODPROD
		If Empty(SC6->C6_DTFABRI) .And. !Empty(SC6->C6_LOTE)
			RecLock("SC6",.F.)
			SC6->C6_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SC6->(dbSkip())
	EndDo
	
	dbSelectArea("SC2")
	dbSetOrder(2)           
	dbSeek(xFilial("SC2")+SB1->B1_CODPROD)
	While SC2->(!Eof()).And. SB1->B1_CODPROD == SC2->C2_CODPROD
		If Empty(SC2->C2_DTFABRI) .And. !Empty(SC2->C2_LOTE)
			RecLock("SC2",.F.)
			SC2->C2_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SC2->(dbSkip())
	EndDo
	
	dbSelectArea("SD4")
	dbSetOrder(1)    
	dbSeek(xFilial("SD4")+SB1->B1_CODPROD)
	While SD4->(!Eof()).And. SB1->B1_CODPROD == SD4->D4_CODPROD
		If Empty(SD4->D4_DTFABRI) .And. !Empty(SD4->D4_LOTE)
			RecLock("SD4",.F.)
			SD4->D4_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
		SD4->(dbSkip())
	EndDo
	
	dbSelectArea("SB7")
	dbSetOrder(3)                                
	dbSeek(xFilial("SB7")+SB1->B1_CODPROD)
	While SB7->(!Eof()).And. SB1->B1_CODPROD == SB7->B7_COD
		If Empty(SB7->B7_DTFABRI) .And. !Empty(SB7->B7_LOTE)
			RecLock("SB7",.F.)
			SB7->B7_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf      
		SB7->(dbSkip())
	EndDo
	
	dbSelectArea("SB6")
	dbSetOrder(1)	   
	dbSeek(xFilial("SB6")+SB1->B1_CODPROD)
	While SB6->(!Eof()).And. SB1->B1_CODPROD == SB6->B6_PRODUTO
		If Empty(SB6->B6_DTFABRI) .And. !Empty(SB6->B6_LOTE)
			RecLock("SB6",.F.)
			SB6->B6_DTFABRI := StoD("20081201")	
			MsUnlock()		
		EndIf         
		SB6->(dbSkip())
	EndDo
		
	SB1->(dbSkip())
EndDo
          
RestArea(aAreaOld)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuB1Ori บAutor  ณDaniel A.M. Moreira           15/10/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza B1_ORIGEM                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function FAtuB1Ori

SB1->(dbGoTop())
While SB1->(!Eof())
	
	If Empty(SB1->B1_Origem)
		RecLock("SB1",.F.)	
		SB1->B1_Origem := "0"
		MsUnlock()
	EndIf

	SB1->(dbSkip())
EndDo

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuNfse  บAutor  ณRafael Almeida                30/10/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campos para NFSe                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function FAtuNfse()

dbSelectArea("SF2")
dbSetOrder(1)
dbGoTop()
While SF2->(!Eof())
	If Empty(SF2->F2_ESPECIE)
		RecLock("SF2",.F.)
		SF2->F2_ESPECIE := "NF"
		SF2->(MsUnlock())
	EndIf
	SF2->(dbSkip())
EndDo

dbSelectArea("SC5")
dbSetOrder(1)
dbGoTop()          
While SC5->(!Eof())        
	If Empty(SC5->C5_ESPECIE)
		RecLock("SC5",.F.)
		SC5->C5_ESPECIE := "NF"
		SC5->(MsUnlock())
	EndIf
	SC5->(dbSkip())
EndDo

Return Nil                    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFMashupRAISบAutor  ณDaniel A.M. Moreira           21/12/09  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza informa็๕es do Mashup TOTVS                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Static Function FMashupRAIS

	Local cPesq := xFilial("SXV")+"MTE.MunicipiosRAIS" + SPACE(40-LEN("MTE.MunicipiosRAIS") )
	Local cMemo := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A1_EST</CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>ESTADO</PARAMETRO><TIPO>List</TIPO><OBRIGAT>1</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A1_COD_MUN</CAMPO><PARAMETRO>CODIGO</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
	
	SXV->(dbSetOrder(1))
	If !SXV->(dbSeek(cPesq))
		RecLock("SXV",.T.)
		SXV->XV_Mashup  := "MTE.MunicipiosRAIS"
		SXV->XV_Type    := "SOAMashupStudioService"
		SXV->XV_Title   := "Rais - Pesquisa Cidade"
		SXV->XV_Descri  := "Atraves desse recurso e possivel consultar o c๓digo do municipio"
		SXV->XV_Alias   := "SA1"
		SXV->XV_ChgInfo := "1"
		SXV->XV_Version := 1              
		SXV->XV_Memo    := cMemo
		MsUnlock()
	EndIf


Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณFLoteSB6   บAutor  ณDaniel A.M. Moreira           25/01/10  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณAcerta SB6 que nao possui lote e a nota origem possui       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMCHKVER                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function FLoteSB6

SB6->(dbGoTop())
While SB6->( !EoF() )

	If Empty(SB6->B6_LOTE)
		SD2->(dbSetOrder(8))	
		If SD2->(dbSeek(xFilial("SD2")+DTOS(SB6->B6_EMISSAO)+SB6->B6_IDENT))
			Reclock("SB6",.F.)
			SB6->B6_LOTE	:= SD2->D2_LOTE
			SB6->B6_DTVALID := SD2->D2_DTVALID
			SB6->B6_DTFABRI := SD2->D2_DTFABRI
			MsUnlock()
		Else
			SD1->(dbSetOrder(8))	
			If SD1->(dbSeek(xFilial("SD1")+DTOS(SB6->B6_EMISSAO)+SB6->B6_IDENT))
				Reclock("SB6",.F.)
				SB6->B6_LOTE	:= SD1->D1_LOTE
				SB6->B6_DTVALID := SD1->D1_DTVALID
				SB6->B6_DTFABRI := SD1->D1_DTFABRI
				MsUnlock()
			EndIf
		EndIf		
	EndIf

	SB6->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLoteSB2  บAutor  ณWILSON JORGE TEDOKONบ Data ณ  17/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrige SB2 campo B2_DTFABRI                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FIRST                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FLoteSB2()
Local aArea    := GetArea()
DbSelectArea("SB2")
DbGoTop()

While SB2->( !Eof() )
	If !Empty(SB2->B2_LOTE) .and. Empty(SB2->B2_DTFABRI)
		DbSelectArea("SD1")
		DbSetOrder(10)
		If DbSeek(xFilial("SD1")+SB2->(B2_CODPROD+B2_LOCAL+B2_LOTE))
			RecLock("SB2",.F.)
			If Empty(SB2->B2_DTFABRI)
				SB2->B2_DTFABRI := SD1->D1_DTFABRI
			EndIf
			If Empty(SB2->B2_DTVALID)
				SB2->B2_DTVALID := SD1->D1_DTVALID
			EndIf
			MsUnlock()
		Else
			RecLock("SB2",.F.)
			SB2->B2_DTFABRI := StoD("20081201")	
			MsUnlock()
		EndIf
	EndIf
	SB2->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLoteSC6  บAutor  ณWILSON JORGE TEDOKONบ Data ณ  17/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrige SC6 campo C6_DTFABRI                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FIRST                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FLoteSC6()
Local aArea    := GetArea()
DbSelectArea("SC6")
DbGoTop()

While SC6->( !Eof() )
	If !Empty(SC6->C6_LOTE) .and. (Empty(SC6->C6_DTFABRI) .or. Empty(SC6->C6_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SC6->(C6_CODPROD+C6_LOCAL+C6_LOTE))
			RecLock("SC6",.F.)
			If Empty(SC6->C6_DTFABRI)
				SC6->C6_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SC6->C6_DTVALID)
				SC6->C6_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SC6->( DbSkip() )
EndDo

RestArea( aArea )
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLoteSD2  บAutor  ณWILSON JORGE TEDOKONบ Data ณ  17/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrige SD2 campo D2_DTFABRI                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FIRST                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FLoteSD2()
Local aArea    := GetArea()
DbSelectArea("SD2")
DbGoTop()

While SD2->( !Eof() )
	If !Empty(SD2->D2_LOTE) .and. (Empty(SD2->D2_DTFABRI) .or. Empty(SD2->D2_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SD2->(D2_CODPROD+D2_LOCAL+D2_LOTE))
			RecLock("SD2",.F.)
			If Empty(SD2->D2_DTFABRI)
				SD2->D2_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SD2->D2_DTVALID)
				SD2->D2_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SD2->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLoteSD3  บAutor  ณWILSON JORGE TEDOKONบ Data ณ  17/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrige SD3 campo D3_DTFABRI                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FIRST                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FLoteSD3()
Local aArea    := GetArea()
DbSelectArea("SD3")
DbGoTop()

While SD3->( !Eof() )
	If !Empty(SD3->D3_LOTE) .and. (Empty(SD3->D3_DTFABRI) .or. Empty(SD3->D3_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SD3->(D3_CODPROD+D3_LOCAL+D3_LOTE))
			RecLock("SD3",.F.)
			If Empty(SD3->D3_DTFABRI)
				SD3->D3_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SD3->D3_DTVALID)
				SD3->D3_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SD3->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLoteSB62 บAutor  ณWILSON JORGE TEDOKONบ Data ณ  17/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrige SB6 campo B6_DTFABRI                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FIRST                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FLoteSB62()
Local aArea    := GetArea()
DbSelectArea("SB6")
DbGoTop()

While SB6->( !Eof() )
	If !Empty(SB6->B6_LOTE) .and. (Empty(SB6->B6_DTFABRI) .or. Empty(SB6->B6_DTVALID))
		DbSelectArea("SD2")
		DbSetOrder(10)
		If DbSeek(xFilial("SD2")+SB6->(B6_PRODUTO+B6_LOCAL+B6_LOTE+DTOS(B6_EMISSAO)))
			RecLock("SB6",.F.)
			If Empty(SB6->B6_IDENTB6)
				SB6->B6_IDENTB6 := SD2->D2_IDENTB6
			EndIf
			If Empty(SB6->B6_DTFABRI)
				SB6->B6_DTFABRI := SD2->D2_DTFABRI
			EndIf
			If Empty(SB6->B6_DTVALID)
				SB6->B6_DTVALID := SD2->D2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SB6->( DbSkip() )
EndDo

RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLoteSB9  บAutor  ณWILSON JORGE TEDOKONบ Data ณ  17/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Corrige SB9 campo B9_DTFABRI                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FIRST                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FLoteSB9()
Local aArea    := GetArea()
DbSelectArea("SB9")
DbGoTop()

While SB9->( !Eof() )
	If !Empty(SB9->B9_LOTE) .and. (Empty(SB9->B9_DTFABRI) .or. Empty(SB9->B9_DTVALID))
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+SB9->(B9_CODPROD+B9_LOCAL+B9_LOTE))
			RecLock("SB9",.F.)
			If Empty(SB9->B9_DTFABRI)
				SB9->B9_DTFABRI := SB2->B2_DTFABRI
			EndIf
			If Empty(SB9->B9_DTVALID)
				SB9->B9_DTVALID := SB2->B2_DTVALID
			EndIf
			MsUnlock()
		EndIf
	EndIf
	SB9->( DbSkip() )
EndDo

RestArea( aArea )
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ RepVBrtItณ Autor ณ Wellington A Santos   ณ Data ณ29/10/2009ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao para compor o campo VALBRUT das tabelas SD2/SD1     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ FIRST                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ        ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function RepVBrtIt()

Rebuild("SD2")
Rebuild("SD1")

Return

Static function Rebuild(cAliasFil)
Local	ny        := 1
Local cFilter   := ""
Local cNota     := ""
Local nItem     := 0
Local cAliasCab := Iif(cAliasFil == "SD2","SF2","SF1")
Local cAliasCam := Substr(cAliasFil,2,2)
Local lNota     := .F.
Private aRelImp 	:= {}
Private aNfvRetIr	:= {}//Variแvel  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 11/02/2010
Private aNFBasRet	:= {}//Variแvel  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 11/02/2010

dbSelectArea(cAliasFil)
dbSetOrder(1)
	
dbSelectArea(cAliasCab)
dbSetOrder(1)

cFilter := 	cAliasCam + "_VALBRUT <= 0 .And. !Empty(" + cAliasCam + "_DOC) " 

(cAliasfil)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
cNota := ""
Begin transaction

While (cAliasfil)->(!Eof() ) 
	If cAliasFil == "SD2"
		IncProc("Reprocessando os registros de saํda...")
	ElseIf cAliasFil == "SD1"
		IncProc("Reprocessando os registros de entrada...")
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicia a execu็ใo das fun็๕es fiscais.                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If cAliasFil == "SD2"
		lNota := cNota <> xFilial(cAliasCab) + (cAliasfil)->( D2_DOC + D2_SERIE + D2_PESSOA + D2_TIPO )
	ElseIf cAliasFil == "SD1"
		lNota := cNota <> xFilial(cAliasCab) + (cAliasfil)->( D1_DOC + D1_SERIE + D1_PESSOA + D1_TIPO )
	EndIf
	If lNota
		aRelImp := MaFisRelImp("MT100",{cAliasCab,cAliasFil})
		MaFisSave()
		MaFisEnd()

		If cAliasFil == "SD2"
			cNota := xFilial(cAliasCab) + (cAliasFil)->( D2_DOC + D2_SERIE + D2_PESSOA + D2_TIPO )
			If SF2->( MsSeek( cNota ) )
				If !MaFisFound("NF")
					MaFisIni(SF2->F2_PESSOA,"C","N",Nil,aRelImp,,!.F.)
				EndIf
			EndIf

		ElseIf cAliasFil == "SD1"
			cNota := xFilial(cAliasCab) + (cAliasFil)->( D1_DOC + D1_SERIE + D1_PESSOA + D1_TIPO )
			If SF1->( MsSeek( cNota ) )
				If !MaFisFound("NF")
					MaFisIni(SF1->F1_PESSOA,"C","N",Nil,aRelImp,,!.F.)
				EndIf
			EndIf
		EndIf
		nItem := 0
	EndIf	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicia a execu็ใo das fun็๕es fiscais relcionada aos itens.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	nItem++
  	MaFisIniLoad(nItem)
	For ny := 1 To Len(aRelImp)
		If aRelImp[ny][1]==cAliasFil
			MaFisLoad(aRelImp[ny][3],(cAliasFil)->(FieldGet(FieldPos(aRelImp[ny][2]))),nItem)
		EndIf
	Next ny

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณUSEI O MSGSTOP SO PARA MOSTRAR O RETORNO DO VALBRUT VC DEVE GRAVAR NO D2 .                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//MsgStop(MaFisRet(nItem,"IT_TOTAL"))
	MaFisEndLoad(nItem)			          
	Reclock(cAliasFil,.F.)
	If cAliasFil == "SD2"
		(cAliasFil)->D2_VALBRUT := MaFisRet(nItem,"IT_TOTAL")
	ElseIf cAliasFil == "SD1"
		(cAliasFil)->D1_VALBRUT := MaFisRet(nItem,"IT_TOTAL")
	EndIf
	(cAliasFil)->( MsUnlock() )
	(cAliasFil)->(dbSkip())
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEncerrra a execu็ใo das fun็๕es fiscais.                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If cAliasFil == "SD2" 
		If cNota <> xFilial(cAliasCab) + (cAliasFil)->( D2_DOC + D2_SERIE + D2_PESSOA + D2_TIPO )
			MaFisEnd()
		EndIf
	ElseIf cAliasFil == "SD1"
		If cNota <> xFilial(cAliasCab) + (cAliasFil)->( D1_DOC + D1_SERIE + D1_PESSOA + D1_TIPO )
			MaFisEnd()
		EndIf
	EndIf
EndDo
End Transaction
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF4_DESPICMบAutor  ณWILSON JORGE TEDOKONบ Data ณ  10/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campo (F4_DESPICM)                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function F4_DESPICM()

Local aAreSF4 := {}

dbSelectArea("SF4")
aAreSF4:=GetArea()
dbGoTop()
While(!Eof())
	If Empty(SF4->F4_DESPICM)
		Reclock("SF4",.F.)
		SF4->F4_DESPICM:="1"	
		MsUnlock()
	EndIf
	SF4->(dbSkip())
EndDo

RestArea(aAreSF4)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ ZerDupDevณ Autor ณ Wellington A Santos   ณ Data ณ19/04/2010ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao para zerar o campo de valor de duplicata de notas   ณฑฑ
ฑฑณ          ณ de devolucao                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ FIRST                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ        ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/             
Static Function ZerDupDev()
Local cFilter   := ""
Local cAliasFil := "SF2"
Local aAreaSF2  := SF2->( GetArea() )
Local aAreaSC5  := SC5->( GetArea() )
cFilter := 	" F2_TIPO == '2' .And. F2_BASEDUP > 0 "

(cAliasfil)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
Begin Transaction
Do While (cAliasFil)->(!Eof() )
	IncProc("Reprocessando os registros de saํda...")
	RecLock("SF2",.F.)
	SF2->F2_BASEDUP := 0
	SF2->( MsUnlock() )
	(cAliasFil)->( DbSkip() )
EndDo
End Transaction
(cAliasFil)->(DbClearFilter() )

cFilter := 	" C5_TIPO == '2' .And. C5_BASEDUP > 0 "

cAliasFil := "SC5"

(cAliasfil)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
Begin Transaction
Do While (cAliasFil)->(!Eof() )
	IncProc("Reprocessando os registros de pedidos...")
	RecLock("SC5",.F.)
	SC5->C5_BASEDUP := 0
	SC5->( MsUnlock() )
	(cAliasFil)->( DbSkip() )
EndDo
End Transaction
(cAliasFil)->(DbClearFilter() )

RestArea(aAreaSF2)
RestArea(aAreaSC5)


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณUpdRateio ณ Autor ณ Jose C. Frasson       ณ Data ณ 30.06.10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณPesquisar por registros no Contas a Pagar/Receber que nao   ณฑฑ
ฑฑณ          ณpossuam o campo Rateio preenchido com "S" e corrgir gravandoณฑฑ
ฑฑณ          ณessa informa็ใo.                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Rateios por NF Entrada/Saida e Pedido de Venda             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿    
/*/
Function UpdRateio()
Local aArea     := GetArea()
Local cAlias 	:= ""
Local cPrefixo	:= ""
Local cFiltro	:= ""

dbSelectArea("SE1")
dbSetOrder(2)

dbSelectArea("SE2")
dbSetOrder(2)

cFiltro := "Alltrim(DE_ORIGEM) $ 'SM2M040|SM4M030'"

dbSelectArea("SDE")
dbSetOrder(1)
Set Filter To &cFiltro    
SDE->(dbGotop())

Do While SDE->(!Eof())
	IncProc("Reprocessando os registros de rateio...")
	
	cAlias 		:= IIF(SDE->DE_ORIGEM = "SM2M040", "SE2","SE1")
	cPrefixo 	:= IIF(SDE->DE_ORIGEM = "SM2M040", "E2_","E1_")

	If Alltrim(SDE->DE_ORIGEM) = "SM2M040" // Doc. Entrada
		SE2->( dbSetOrder(2) )
		If SE2->( dbSeek( xFilial("SE2") + SDE->(DE_PESSOA + DE_DOC) ))
			While 	SE2->( !Eof() ) .And. ;
					SE2->( E2_FILIAL + E2_PESSOA + E2_NUM ) == SDE->( DE_FILIAL + DE_PESSOA + DE_DOC )
				If SE2->E2_SERIE == SDE->DE_SERIE .and. Empty(SE2->E2_RATEIO)
					Reclock("SE2",.F.)
					SE2->E2_RATEIO := "S"
					SE2->(MsUnlock()) 
				Endif
				
				SE2->( dbskip()) 
			Enddo
		Endif
    Else
		SE1->( dbSetOrder(2) )
		If SE1->( dbSeek( xFilial("SE1") + SDE->(DE_PESSOA + DE_DOC) ))
			While 	SE1->( !Eof() ) .And. ;
					SE1->( E1_FILIAL + E1_PESSOA + E1_NUM ) == SDE->( DE_FILIAL + DE_PESSOA + DE_DOC )
				If SE1->E1_SERIE == SDE->DE_SERIE .and. Empty(SE1->E1_RATEIO)
					Reclock("SE1",.F.)
					SE1->E1_RATEIO := "S"
					SE1->(MsUnlock()) 
				Endif
				
				SE1->( dbskip()) 
			Enddo
		Endif
	Endif
	
	SDE->( dbskip() )
Enddo

dbSelectArea("SDE")
Set Filter To 

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ MascEnt  ณ Autor ณ Wellington A Santos   ณ Data ณ11/09/2010ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao para adequacao da mascara gravada na base de dados  ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ FIRST                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ        ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MascEnt()
Local aAreaSA1  := SA1->( GetArea() )
Local cAliasFil := "SA1"

(cAliasfil)-> ( dbGoTop() )
ProcRegua(RecCount())
Begin Transaction
Do While (cAliasFil)->(!Eof() )
	IncProc("Processando os registros...")
	If (cAliasFil)->A1_TPCGC == "J" .And. Len( AllTrim( (cAliasFil)->A1_CGC) ) < 18 .And. !Empty((cAliasFil)->A1_CGC)
		RecLock(cAliasFil,.F.)
		(cAliasFil)->A1_CGC := SA1->( Substr( A1_CGC, 1,2 ) + "." + Substr( A1_CGC, 3,3 ) + "." + Substr( A1_CGC, 6,3 ) + "/" + Substr( A1_CGC, 9,4 ) + "-" + Substr(A1_CGC, 13, 2 ) )
		(cAliasFil)->( MsUnlock() )
	ElseIf (cAliasFil)->A1_TPCGC == "F" .And. Len( AllTrim( (cAliasFil)->A1_CGC) ) < 14 .And. !Empty((cAliasFil)->A1_CGC)
		RecLock(cAliasFil,.F.)
		(cAliasFil)->A1_CGC := SA1->( Substr( A1_CGC, 1,3 ) + "." + Substr( A1_CGC, 4,3 ) + "." + Substr( A1_CGC, 7,3 ) + "-" + Substr( A1_CGC, 10,2 ) )
		(cAliasFil)->( MsUnlock() )
	EndIf
	(cAliasFil)->( DbSkip() )
EndDo
End Transaction

RestArea(aAreaSA1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF4_DESCONDบAutor  ณWILSON JORGE TEDOKONบ Data ณ  09/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza campo (F4_DESCOND)                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function F4_DESCOND()

Local aAreSF4 := {}

dbSelectArea("SF4")
aAreSF4:=GetArea()
dbGoTop()
While(!Eof())
	If Empty(SF4->F4_DESCOND)
		Reclock("SF4",.F.)
		SF4->F4_DESCOND:="2"	
		MsUnlock()
	EndIf
	SF4->(dbSkip())
EndDo

RestArea(aAreSF4)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ UpdFilEmp ณ Autor ณ WILSON JORGE TEDOKON ณ Data ณ13/02/2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualizao do conteudo do campo filial, incluindo "  " ou a filial 
               corrente - caso seja exclusivo
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function UpdFilEmp(cEmp)
Local nCont      := 0
Local nTotal     := 0
Local nI         := 0
Local nJ         := 0
Local aTabMod    := {}

//Local aTabs := {"SA1","SA6","SED","SA2","SE1","SE2","SE3","SEP","SM2","SE5","SE9","SA7","SE8","SB1","SAH","SAG","SBM","SE6","SC0","SC1","SC7","SC8","SB2","SF1","SD1","SF4","SFF","SFC","SD3","SF5","SB9","SD2","SC5","SC6","SFB","SEK","SEL","SFG","SFH","SFE","SF2","SG1","SX6","SF7","SA8","SA9","SC2","ST3","SX1","SD4","SFI","SAA","SAB","SAC","SAD","SAE","SAF","SEB","SEC","SEE","SEF","SBX","SBZ","SEG","SEH","SEI","SEJ","SEM","SEN","SEO","SF3","SER"}
Local aTabs      := {}
Local aMod       := BRAAliasDic()
Local cPrefCpo   := ""
Local cFilter    := ""

For nI := 1 to Len(aMod)
	aTabMod := StrToKArr(aMod[nI][4], "/")
	For nJ := 1 to Len(aTabMod)
		aAdd(aTabs, aTabMod[nJ])
	Next nJ
Next nI

nTotal := Len( aTabs )

For nCont := 1 to nTotal
	
	If AliasInDic(aTabs[nCont])
	
		//formando o nome do campo
		If Left(aTabs[nCont],1) == "S"
			cPrefCpo := substr(aTabs[nCont], 2, 2)+"_FILIAL"
		Else
			cPrefCpo := substr(aTabs[nCont], 1, 3)+"_FILIAL"
		EndIf
		
		dbselectarea(aTabs[nCont]) 
		Set Index To
		cFilter := 	"Left(" + cPrefCpo +",2) == '" + cEmp +"' "
			
		(aTabs[nCont])->( dbSetFilter({|| &cFilter },cFilter)  ) 
		
		(aTabs[nCont])->(dbGotop())
			
		If aTabs[nCont] == "SC7"
			While SC7->(!Eof())
				Reclock("SC7",.F.)
				SC7->C7_FILENT := IIf(Empty(SC7->C7_FILENT),xFilial("SC7"),SC7->C7_FILENT)
				SC7->C7_FILCOB := IIf(Empty(SC7->C7_FILCOB),xFilial("SC7"),SC7->C7_FILCOB)
				Msunlock()
				SC7->(dbSkip())
			End
		EndIf
		
		While (aTabs[nCont])->(!Eof())
			Reclock(aTabs[nCont],.F.)
			&(cPrefCpo) := xFilial(aTabs[nCont])
			Msunlock()
			(aTabs[nCont])->(dbSkip())
		EnddO
		
		dbselectarea(aTabs[nCont]) 
		dbCloseArea()
		ChkFile(aTabs[nCont])
		
	EndIf
	
next

Return 

//******************************************

Function JurIndex(nOpc)

Default nOpc:=1

Do Case
	Case nOpc == 1
		DbSelectarea("NVD")
		DbSetorder(1)
		Dbgotop()

		DbSelectarea("NTD")
		DbSetorder(1)
		Dbgotop()

		DbSelectarea("NRR")
		DbSetorder(1)
		Dbgotop()
	
	Case nOpc == 2
		DbSelectarea("NTE")
		DbSetorder(1)
		Dbgotop()
		

End Case                 
DBCLOSEALL()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ DelIndex  ณ Autor ณ WILSON JORGE TEDOKON ณ Data ณ28/02/2011ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Exclui os indices                                           ฑฑ   
                                                                           ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DelIndex(aTables)
Local nI         := 0
Local nJ         := 0 
Local nPos       := 0
Local cIndex     := ""
Local aDicBra    := {}

aDicBra    := SmallDic()
For nI:= 1 to Len(aTables)
	nPos := aScan(aDicBra,{|x| x[1] == aTables[nI]})
	cIndex     := "0"
	DbSelectArea(aTables[nI])

	For nJ := 1 to Len(aDicBra[nPos][3])
		cIndex := Soma1(cIndex)
		// Exclui os indices do top connect
		TcInternal(60,aTables[nI]+"|"+aTables[nI]+cIndex)
	Next nJ
	
	Next nI

Return

//*******************************************
Static Function RefazSx5()                   


Dbselectarea('SX5')
DbsetOrder(1)
DbGoTop()
DbSeek(xFilial("SX5")+"00"+"12       ")
	RecLock("SX5",.F.,.T.)
		SX5->(dbDelete()) 
		SX5->(MsUnlock()) 	   
		SX5->(DBSKIP())
DbGoTop()                              
DbSeek(xFilial("SX5")+"12")
While !Eof() .And. SX5->X5_TABELA=="12"
		RecLock("SX5",.F.,.T.)
		SX5->(dbDelete()) 
		SX5->(MsUnlock()) 	   
		SX5->(DBSKIP())
EndDo
Return
//*************************************************
Static Function ApagaSeq()

// Apaga numera็ใo de sequ๊ncia para assumir a nova numera็ใo     
frename('\system\sxe.dtc' , '\system\sxe.old' )
frename('\system\sxf.dtc' , '\system\sxf.old' )

Return