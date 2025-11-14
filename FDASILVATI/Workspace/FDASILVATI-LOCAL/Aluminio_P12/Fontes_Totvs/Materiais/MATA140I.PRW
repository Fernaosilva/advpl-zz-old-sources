#INCLUDE 'Protheus.ch' 
#INCLUDE 'MATA140I.ch'       
#INCLUDE 'TOPConn.ch'
#INCLUDE "FWMVCDEF.CH"         
#INCLUDE "FWCOMMAND.CH"         
#INCLUDE "FILEIO.CH"

#DEFINE DIRXML  "XMLNFE\" 
#DEFINE DIRALER "NEW\"
#DEFINE DIRLIDO "OLD\"
#DEFINE DIRERRO "ERR\" 
#DEFINE DIRSOLU "SOL\"
                 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | MATA140I	  ³Autor ³ TOTVS 					   |Data ³ 26/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Esse arquivo contém funçoes responsáveis pelo funcionamento da   ³±±   
±±³          | opção de importação de XML de Nota Fiscal Eletronica localizada  ³±± 
±±³			 | na rotina Pré-Nota de Entrada(MATA140).							³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³Retorno   ³  Nil                                                             ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³MATA140	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function MATA140I( aParam )
Local aFiles := {}
Local nX	 := 0
Local aProc  := {}
Local aErros := {}

RpcSetType(3)
RpcSetEnv(aParam[1],aParam[2],,,"COM") 

If !ExistDir(DIRXML)
	MakeDir(DIRXML)
	MakeDir(DIRXML +DIRALER)
	MakeDir(DIRXML +DIRLIDO)
	MakeDir(DIRXML +DIRERRO)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta SX3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao dos eventos 052 e 053 para o TOTVS Colaboracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX5()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca os documentos NF-e validados pela NEOGRID       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MT140ITSS()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa importacao dos arquivos baixados		      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFiles := Directory("\" +DIRXML +DIRALER +"*.xml")
For nX := 1 To Len(aFiles)
	ImpXML_NFe(aFiles[nX,1],.T.,@aProc,@aErros)
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia de e-mails para o evento 052       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aErros)
	MEnviaMail("052",aErros)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia de e-mails para o evento 053       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aProc)
	MEnviaMail("053",aProc)
EndIf

RpcClearEnv() 
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Rotina    | A140XMLNFe ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Rotina principal  - Este programa tem como finalidade importar   ³±±   
±±³          | schemas xml NFe e dele gerar pre-nota fiscal de entrada automatic³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³Retorno   ³  Nil                                                             ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³MATA140	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/                
Function A140XMLNFe()  	
Local clPar     := "MTA140I"                                                                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta SX3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()

If AliasIndic("SDS")
  	If Pergunte(clPar,.T.)    
		MsgRun((STR0001+Space(1)+STR0002),STR0001,{|| MontaBrw() } )	
	EndIf
	    //Restaura grupo de perguntas da rotina MATA140.
	Pergunte("MTA140",.F.) 
Else 
	Aviso(STR0019,STR0097,{STR0004}) //Para utlizar esta rotina será necessário rodar o compatibilizador UPDCOM19
EndIf
Return Nil   
          

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | SelCor     ³Autor  ³Demetrio F. Los Rios   ³Data  ³19/10/09      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o |Funcao retorna objeto com cor do farol                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³clStatus = Status do registro (SDT->DT_STATUS)                    ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³olCor = LoadBitmap(GetResources(),'COR')                          ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³	MontaBrw                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/  
Function SelCor(clStatus,nRecno)
Local olCor  := NIL	
Local cCor	 := ""
Default nRecno := 0

If clStatus == 'P'
 	olCor:=LoadBitmap(GetResources(),'BR_VERMELHO')
ElseiF clStatus == 'O'
	olCor:=LoadBitmap(GetResources(),'BR_AZUL')
ElseiF clStatus == 'D'
	olCor:=LoadBitmap(GetResources(),'BR_AMARELO')
ElseiF clStatus == 'B'
	olCor:=LoadBitmap(GetResources(),'BR_CINZA')	
ElseiF clStatus == 'C'
	olCor:=LoadBitmap(GetResources(),'BR_PINK')
ElseiF clStatus == 'E'
	olCor:=LoadBitmap(GetResources(),'BR_PRETO')
Else
	olCor:=LoadBitmap(GetResources(),'BR_VERDE')	
EndIf

If ExistBlock("A140ICor")
	SDS->(DbGoTo(nRecno))	
	cCor:=ExecBlock("A140ICor",.F.,.F.)
	If ValType(aCor) == "C"
		olCor:=LoadBitmap(GetResources(),cCor)
	EndIf
EndIf
	
Return olCor

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | MontHdr    ³Autor  ³Demetrio F. Los Rios   |Data  ³19/10/09      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o |Funcao monta o aHeader do browse principal com os itens da SDS    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Retorno   ³ alHdRet = Array com o nome dos campos selecionados no dicionario ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MontaBrw	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/                
Static Function MontHdr()
Local alHdRet := {}

aAdd(alHdRet,"DS_STATUS")
dbSelectArea("SX3")
DbSetOrder(1)
dbGoTop()
SX3->(DbSeek("SDS"))

While !EOF() .AND. SX3->X3_ARQUIVO == "SDS"    
	If (SX3->X3_BROWSE=="S") .AND. (cNivel>=SX3->X3_NIVEL) .AND. (!(ALLTRIM(SX3->X3_CAMPO) $ "DS_FILIAL/DS_STATUS/DS_TIPO"))
		Aadd(alHdRet,SX3->X3_CAMPO)
	EndIf
	DbSkip()
EndDo  
	
Return alHdRet
                   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | CarItens(alHdr,alParam)³Autor|Demetrio F. Los Rios|Data³ 19/10/09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o | Funcao verifica os itens a carregar no browse perante os campos  ³±±
±±³          | e parametro.							                            ³±±  
±±³          | Adciona os registro em um array (alRet) que e usado como retorno ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³alHdr   := Array com os campos do browse                          ³±±  
±±³          |alParam := Array com os possiveis parametros, sendo as posicoes   ³±±  
±±³          | [1]-{1 , " " } // 1 - Liberado para pre-nota      			    ³±±  
±±³          | [2]-{2 , "P" } // 2 - Processada pelo Protheus				    ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±               
±±³Retorno   ³ alRet = Array contendo os registros                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ AtuBrw	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

Static Function CarItens(alHdr,alParam)
            
Local alRet     := {}  
Local cArqInd   := ""	 
Local cChaveInd := ""
Local cQuery	:= ""
Local nlK       := 0    
Local nIndice	:= 0

Pergunte("MTA140I",.F.)
dbSelectArea("SDS")
dbSetOrder(1)

cArqInd   := CriaTrab(, .F.)
cChaveInd := IndexKey()		
cQuery := 'DS_FILIAL ="'+xFilial("SDS")+'" .And.'
cQuery += 'DS_DOC    >="'+mv_par01+'".And.DS_DOC   <="'+mv_par02+'".And.'
cQuery += 'DS_SERIE  >="'+mv_par03+'".And.DS_SERIE <="'+mv_par04+'".And.'
cQuery += 'DS_FORNEC >="'+mv_par05+'".And.DS_FORNEC <="'+mv_par06+'".And.'
cQuery += 'DS_STATUS <>"'+IIf(mv_par11 == 2,"P","Z")+'"
cQuery += " .And. DToS(DS_EMISSA)>='"  +DToS(MV_PAR07)+"' .And. DTos(DS_EMISSA)<='"  +DTos(MV_PAR08)+"'"
cQuery += " .And. DToS(DS_DATAIMP)>='"  +DToS(MV_PAR09)+"' .And. DTos(DS_DATAIMP)<='"  +DTos(MV_PAR10)+"'"
cQuery += " .And. DS_TIPO != 'T' "
	
IndRegua("SDS", cArqInd, cChaveInd, , cQuery, STR0077 ) //"Criando indice de trabalho"

nIndice := RetIndex("SDS") + 1
#IFNDEF TOP
	dbSetIndex(cArqInd + OrdBagExt())
#ENDIF
dbSetOrder(nIndice)
SDS->(MsSeek(xFilial("SDS")))

While SDS->(!EOF())
    AADD(alRet,Array(Len(alHdr)+1))
    For nlk:=1 to Len(alHdr)
    	If IsHeadRec(alHdr[nlk][2])
			alRet[Len(alRet),nlk] := SDS->(Recno())
		ElseIf IsHeadAlias(alHdr[nlk][2])
			alRet[Len(alRet),nlk] := "SDS"
    	ElseIf alHdr[nlk,4]=="V" 
    		alRet[Len(alRet),nlk]:=CriaVar(alHdr[nlk,2]) 	
    	ElseIf Alltrim(alHdr[nlk,2]) == "DS_CNPJ"
			alRet[Len(alRet),nlk] := Transform(FieldGet(FieldPos(alHdr[nlk,2])),"@R 99.999.999/9999-99")
    	ElseIf alHdr[nlk,2] == "DS_OK"
    		alRet[Len(alRet),nlk] := .F.
    	Else
    		alRet[Len(alRet),nlk] := FieldGet(FieldPos(alHdr[nlk,2]))
    	EndIf    
    Next nlk 
	SDS->(dbSKip())
End

SDS->(DbClearFil())
RetIndex("SDS")
Return alRet    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | MontaBrw   ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Monta o Browse principal que exibi os schemas importados         ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clRaiz = Diretorio/Local arquivos raiz                           ³±±  
±±³          | clDest = Diretorio/Local arquivos lidos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ A140XMLNFe	                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Static Function MontaBrw()                                                                                                                           
	Local alSize    	:= MsAdvSize() 
	Local alHdCps 		:= {}
	Local alHdSize      := {}    
	Local alCpos        := {}
	Local alItBx        := {}    
	Local alParam       := {}
	Local alCpHd        := MontHdr() 
	Local clLine        := "" 
	Local clFilBrw 		:= ""
	Local cTCFilterEX	:= "TCFilterEX"	
	Local nlTl1     	:= alSize[1]
	Local nlTl2    		:= alSize[2]
	Local nlTl3    		:= alSize[1]+450
	Local nlTl4     	:= alSize[2]+790
	Local nlCont        := 0  
	Local nlPosCFor     := 0
	Local nlPosLoja     := 0
	Local nlPosNum      := 0
	Local nlPosSer      := 0       
	Local nlPosCHNF		:= 0
	Local nlStatusNF	:= 0
	Local olLBox    	:= NIL  
	Local olBtLeg       := NIL  
	Local olBtFiltro    := NIL  
	Local olBtImpM		:= NIL  
	Local olBtReproc	:= NIL
	Local oOK 			:= LoadBitmap(GetResources(),'LBOK')
	Local oNO 			:= LoadBitmap(GetResources(),'LBNO')
	
	Private _opDlgPcp	:= NIL 
	Private opBtVis     := NIL   
	Private opBtImp     := NIL
	Private opBtPed     := NIL  
	Private olBtExc     := NIL  
  	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array alParam recebe parametros para filtro           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                                      
    aAdd(alParam,{1 , " " }) // 1 - Liberado para pre-nota      
    aAdd(alParam,{2 , "P" }) // 2 - Processada pelo Protheus  
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o Header com os titulos do TWBrowse             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	//Coluna usada como MarkBrowse
	If SDS->(FieldPos("DS_VALMERC")) > 0
		AADD(alHdCps," ")  
		AADD(alHdSize,1) 
		AADD(alCpos,{".F.","DS_OK","L","R",""})
	EndIf
	dbSelectArea("SX3")
	dbSetOrder(2)
	For nlCont	:= 1 to Len(alCpHd) 
		If MsSeek(alCpHd[nlCont])   
			If alCpHd[nlCont] == "DS_STATUS"  
				AADD(alHdCps," ")  
				AADD(alHdSize,1)
			Else	
				AADD(alHdCps,AllTrim(X3Titulo()))  
				AADD(alHdSize,Iif(nlCont==1,200,CalcFieldSize(SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE,X3Titulo())))
			EndIf	
			AADD(alCpos,{AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_CONTEXT,SX3->X3_PICTURE})
		EndIf
	Next         

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ADHeadRec("SDS",alCpos)
	   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as posicoes/ordens dos campos no array       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	nlPosNum  := Ascan(alCpos,{|x|Alltrim(X[2])=="DS_DOC"})  
	nlPosSer  := Ascan(alCpos,{|x|Alltrim(X[2])=="DS_SERIE"})    
	nlPosCFor := Ascan(alCpos,{|x|Alltrim(X[2])=="DS_FORNEC"})
	nlPosLoja := Ascan(alCpos,{|x|Alltrim(X[2])=="DS_LOJA"})  
	nlStatusNF:= Ascan(alCpos,{|x|AllTrim(X[2])=="DS_STATUS"})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Colunas da ListBox/TWBrowse                                				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	
	If SDS->(FieldPos("DS_VALMERC")) > 0
	 	clLine := "{|| {If(alItBx[olLBox:nAt,1],oOK,oNO),SelCor(alItBx[olLBox:nAt,2]), "
		For nlCont:=3 To Len(alCpos)
			clLine += "alItBx[olLBox:nAt,"+AllTrim(Str(nlCont))+"]"+IIf(nlCont<Len(alCpos),",","")
		Next nlCont
		clLine += "}}"
	Else
		clLine := "{|| {SelCor(alItBx[olLBox:nAt,1],alItBx[olLBox:nAt,9]) ,"       
		For nlCont:=2 To Len(alCpos)
			clLine += "alItBx[olLBox:nAt,"+AllTrim(Str(nlCont))+"]"+IIf(nlCont<Len(alCpos),",","")
		Next nlCont
		clLine += "}}"
	EndIf                                                                                                               
	DEFINE MSDIALOG _opDlgPcp TITLE STR0007 From nlTl1,nlTl2 to nlTl3,nlTl4 PIXEL 

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿	                                                                                       
	// |  BOTOES    |	
    // ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ	                                           
    
   	// Visualizar
	opBtVis := TButton():New(nlTl1+203,alSize[2]+016,STR0010,_opDlgPcp,{|| ExecTela(2,;
																				alItBx[olLBox:nAt,nlPosCFor],;			// | Cod. Fornec./Cli.
																				alItBx[olLBox:nAt,nlPosLoja],;	  		// | Loja
																				alItBx[olLBox:nAt,nlPosNum],;	   		// | Num. Nota Fiscal
																				alItBx[olLBox:nAt,nlPosSer])};			// | Serie				
																				,035,014,,,,.T.)

	// Item X PC																					
 	opBtPed := TButton():New(nlTl1+203,alSize[2]+051,STR0009,_opDlgPcp,{|| ExecTela(IIF(alItBx[olLBox:nAt,nlStatusNF] $ "DC",6,4), ;	
 																					alItBx[olLBox:nAt,nlPosCFor] ,;			// | Cod. Fornecedor
 																			   		alItBx[olLBox:nAt,nlPosLoja] ,;			// | Loja
 																			   		alItBx[olLBox:nAt,nlPosNum ] ,;			// | Numero Doc.
 																			   		alItBx[olLBox:nAt,nlPosSer])} ;			// | Serie
 																					,041,014,,,,.T.  )

	// Gerar Pre Nota
	opBtImp := TButton():New(nlTl1+203,alSize[2]+092,STR0011,_opDlgPcp,{|| (ExecTela(	3,;									// | Opcao
																					alItBx[olLBox:nAt,nlPosCFor],;     		// | Cod. Fornec./Cli.
																				   	alItBx[olLBox:nAt,nlPosLoja],;   		// | Loja
																				   	alItBx[olLBox:nAt,nlPosNum],;    	   	// | Num. Nota Fiscal
																				   	alItBx[olLBox:nAt,nlPosSer],,alItBx,nlPosCFor,nlPosLoja,nlPosNum,nlPosSer),; // | Serie
																				   	(olLBox:=AtuBrw(olLBox,alItBx,clLine,alCpos,alParam)),;
																				   	(olLBox:Refresh()),(olLBox:bGoTop),;
																				   	(IIf(!Empty(olLBox:aArray),AtuBtn(IF(SDS->(FieldPos("DS_VALMERC")) > 0,olLBox:aArray[olLBox:nAt,2],olLBox:aArray[olLBox:nAt,1])),)))};
																				   	,040,014,,,,.T.)
	// Legenda
	olBtLeg := TButton():New(nlTl1+203,alSize[2]+141,STR0008,_opDlgPcp, {|| AT140ILege()} ,035,014,,,,.T.  )   	
	// Filtro
	olBtFiltro := TButton():New(nlTl1+203,alSize[2]+176,STR0078,_opDlgPcp, {|| FiltraBrw(olLBox,alItBx,clLine,alCpos,alParam, @clFilBrw),;
																			   	(olLBox:=AtuBrw(olLBox,alItBx,clLine,alCpos,alParam)),;
																			   	(olLBox:Refresh()),(olLBox:bGoTop),;
																			   	(IIf(!Empty(olLBox:aArray),AtuBtn(IF(SDS->(FieldPos("DS_VALMERC")) > 0,olLBox:aArray[olLBox:nAt,2],olLBox:aArray[olLBox:nAt,1])),)),;
	 																			olLBox:Refresh() } ,035,014,,,,.T.)   //Filtro
	// Importação manual	
	olBtImpM := TButton():New(nlTl1+203,alSize[2]+221,STR0079,_opDlgPcp, {|| MATA140IRe(),(olLBox:=AtuBrw(olLBox,alItBx,clLine,alCpos,alParam)),;
																							(olLBox:=AtuBrw(olLBox,alItBx,clLine,alCpos,alParam)),;
																							(olLBox:Refresh()),(olLBox:bGoTop),;
																							(IIf(!Empty(olLBox:aArray),AtuBtn(IF(SDS->(FieldPos("DS_VALMERC")) > 0,olLBox:aArray[olLBox:nAt,2],olLBox:aArray[olLBox:nAt,1])),))} ,035,014,,,,.T.  ) // Remessa    
   	// Excluir																				
   	olBtExc := TButton():New(nlTl1+203,alSize[2]+256,STR0080,_opDlgPcp,{|| ExecTela(5,; 							// | Opcao
																			alItBx[olLBox:nAt,nlPosCFor],;			// | Cod. Fornec./Cli.
																			alItBx[olLBox:nAt,nlPosLoja],;	  		// | Loja
																			alItBx[olLBox:nAt,nlPosNum],;	   		// | Num. Nota Fiscal
																			alItBx[olLBox:nAt,nlPosSer],,alItBx,nlPosCFor,nlPosLoja,nlPosNum,nlPosSer),;// |Serie
																		    olLBox:=AtuBrw(olLBox,alItBx,clLine,alCpos,alParam) };
																		  ,035,014,,,,.T.)																																							  
	// Erros
	olBtReproc := TButton():New(nlTl1+203,alSize[2]+301,STR0127,_opDlgPcp, {|| AT140IRepr()} ,035,014,,,,.T.  )   //Reprocessar
    // Sair / Fechar
	@ (nlTl1+203),(alSize[2]+346) 	BUTTON STR0076 SIZE 35,14 OF _opDlgPcp PIXEL ACTION Eval({|| DbSelectArea("SDS"), &cTCFilterEX.("",1), _opDlgPcp:END()})
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
	// | TW BROWSE - NOTAS  |
    // ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    &cTCFilterEX.("",1)
    olLBox := TwBrowse():New(nlTl1+10,nlTl2+7,nlTl3-67,nlTl4-605,,alHdCps,alHdSize,_opDlgPcp,,,,,{|| IIf(!Empty(olLBox:aArray),Eval(opBtVis:BACTION),) } ,,,,,,,.F.,,.T.,,.F.,,,) 
   	olLBox := AtuBrw(olLBox,alItBx,clLine,alCpos,alParam)
  	olLBox:BChange:= IIf(!Empty(olLBox:aArray), {|| AtuBtn(IF(SDS->(FieldPos("DS_VALMERC")) > 0,olLBox:aArray[olLBox:nAt,2],olLBox:aArray[olLBox:nAt,1]))} , {|| olLBox:Refresh()})
	
	//"Marca/Desmarca"
	If Len(alItBx) > 0 .And. SDS->(FieldPos("DS_VALMERC")) > 0
		oTButMarDe := TButton():New(alSize[1]+11, 8,,_opDlgPcp,{|| AT140IMarc(@alItBx,@olLBox)},8,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	EndIf
	
    ACTIVATE DIALOG _opDlgPcp CENTERED

Return NIL   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | FiltraBrw  ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Atualiza botoes na mudanca de registro. Se o status for          ³±±  
±±³          | P = Processada Desabilita os botoes de Selecionar Pedido, 		³±±
±±³			 | Ver. Schema e Importar.											³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clStatus = Status do registro selecioado                         ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MontaBrw	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/  
Static Function FiltraBrw(olLBox,alItBx,clLine,alCpos,alParam,clFilBrw )               
Local cTCFilterEX 	:= "TCFilterEX"	
Local aArea			:= GetArea()
clFilBrw := BuildExpr("SDS",,clFilBrw)
    
DbSelectArea("SDS")
&cTCFilterEX.(clFilBrw,1)
    
AtuBrw(olLBox,alItBx,clLine,alCpos,alParam)	

RestArea(aArea)
Return Nil            

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | AtuBtn     ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Atualiza botoes na mudanca de registro. Se o status for          ³±±  
±±³          | P = Processada Desabilita os botoes de Selecionar Pedido, 		³±±
±±³			 | Ver. Schema e Importar.											³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clStatus = Status do registro selecioado                         ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MontaBrw	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/  
Static Function AtuBtn(clStatus)  
If SDS->(FieldPos("DS_VALMERC")) > 0
	If (clStatus$"P")
		opBtPed:Disable()
	ElseIf (clStatus$"B") 
		opBtPed:Disable()
	Else
		opBtPed:Enable()
	EndIf
Else
	If (clStatus$"P")
		opBtPed:Disable()  
		opBtImp:Disable()      
		olBtExc:Disable()      
	ElseIf (clStatus$"B") 
		opBtPed:Disable()
		opBtImp:Enable() 
		olBtExc:Enable()
	Else
		opBtPed:Enable()
		opBtImp:Enable() 
		olBtExc:Enable()
	EndIf
EndIf
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | AtuBrw     ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Atualiza a tela apos gerar pre nota                              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ olLBox  = Objeto do TwBrowse (ListBOx)                           ³±±  
±±³          | alItBx  = Array contendo os itens do ListBox                     ³±±  
±±³          | clLine  = String do BLoco de Codigo bLine                        ³±±  
±±³          | alCpos  = Campos exibidos no ListBox                             ³±±  
±±³          | alParam = Array com informacoes do filtro                        ³±±  
±±³          |           [ 1 ] - Parametro escolhido                            ³±±
±±³          |           [ 2 ] - String para sua representacao Exemplo: "T"     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ olLBox = ListBox atualizado                                      ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ FiltraBrw, MontaBrw                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/   
Static Function AtuBrw(olLBox,alItBx,clLine,alCpos,alParam)
Local oOK 	 := LoadBitmap(GetResources(),'LBOK')
Local oNO 	 := LoadBitmap(GetResources(),'LBNO')
       	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o array com as informacoes dos registros      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
alItBx:=CarItens(alCpos, alParam)
olLBox:SetArray(alItBx)
olLBox:bLine := IIf(!Empty(alItBx),&clLine, {|| Array(Len(alCpos))})
// Marca a coluna no duplo click do mouse
If SDS->(FieldPos("DS_VALMERC")) > 0
	If !Empty(olLBox:aArray)
		olLBox:bLDblClick := {|| IF(alItBx[olLBox:nAt][2] <> "P", alItBx[olLBox:nAt][1] := !alItBx[olLBox:nAt][1],HELP("  ",1,"EXISTNF")), olLBox:DrawSelect()}
		olLBox:Refresh()
	Else
			olLBox:bLDblClick :={|| IIF(!EMPTY(OLLBOX:AARRAY),EVAL(OPBTVIS:BACTION),) }
	Endif	
EndIf
	    
If Empty(olLBox:aArray)
	opBtPed:Disable()
	opBtImp:Disable()
	olBtExc:Disable()
	opBtVis:Disable()
Else
	opBtPed:Enable()
	opBtImp:Enable()
	olBtExc:Enable()  
	opBtVis:Enable()
EndIf
Return olLBox

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | ProcPCxNFe ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Funcao procura possiveis pedidos de compra relacionados a NF     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clCodFor  = Cod. Fornec./Cli.                                    ³±±  
±±³          | clLoja    = Loja                                                 ³±±  
±±³          | clNota    = Num. Nota                                            ³±±    
±±³          | clSerie   = Serie da Nota                                        ³±±   
±±³          | alItens   = array contendo os itens da nota fiscal               ³±±   
±±³          | clItem    = Item selecionado                                     ³±±  
±±³          | cTipo     = Tipo da nota - Entrada ou devolucao                  ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ alItens  = array com os itens atualizados                        ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ SelePed	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/   
Static Function ProcPCxNFe(clCodFor,clLoja,clNota,clSerie,nlOpc,lPedDoc)
Local clArqSQL    := GetNextAlias()
Local aAreaSB1    := SB1->(GetArea())
Local clQuery 	  := ""
Local nRecSDT	  := 0
Local lRet		  := .F.
Local lA140IPed   := ExistBlock("A140IPED")
Local aCampos	  := {}
Local nX		  := 0
Local lConsLoja	:= (mv_par12==1)	// Considera loja na pesquisa de pedidos

Default lPedDoc	  := .F.

If nlOpc == 4
	If !lPedDoc
		#IFDEF TOP            	
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
			// |  MONTA QUERY   |	
		    // ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
			clQuery += " SELECT C7_NUM, C7_ITEM, C7_QUANT, C7_PRECO, C7_TOTAL, C7_QTDACLA, C7_EMISSAO, C7_CONAPRO "
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 	 
			// |  Ponto de entrada utilizado para adicionar campos na interface de visualização de pedidos  |	
		   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If lA140IPed
				aCampos := ExecBlock("A140IPED",.F.,.F.,{1,{},{}})
				If ValType(aCampos[1]) == "A"
					For nX:=1 to Len(aCampos[1])
						clQuery += " , " + aCampos[1][nX]
					Next nX
				EndIf
			EndIf
			clQuery += " FROM " + RetSqlName("SC7") + " SC7 "
			clQuery += " WHERE C7_FILENT = '" + xFilial("SC7") + "' AND D_E_L_E_T_ <> '*' "
			clQuery += " AND C7_FORNECE = '" + clCodFor + "'" 
			If lConsLoja
				clQuery += " AND C7_LOJA = '" + clLoja + "'" 
			EndIf
			clQuery += " AND C7_PRODUTO = '" + aCols[n,GDFieldPos("DT_COD")] + "' " 
			clQuery += " AND (C7_QUANT - C7_QUJE - C7_QTDACLA) > 0"
			clQuery += " AND C7_ENCER = ' ' AND C7_RESIDUO <> 'S'"
			clQuery := ChangeQuery(clQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,clQuery),clArqSQL, .T., .T.)
		#ELSE
			aStruSC7 := {}
			AADD(aStruSC7,{ "C7_NUM",     "C",   6, 0})
			AADD(aStruSC7,{ "C7_ITEM",    "C",   4, 0})
			AADD(aStruSC7,{ "C7_QUANT",   "N",  12, 2})
			AADD(aStruSC7,{ "C7_TOTAL",	   "N",  14, 2})
			AADD(aStruSC7,{ "C7_QTDACLA", "N",  12, 2})
			AADD(aStruSC7,{ "C7_EMISSAO", "C",   8, 0})
			AADD(aStruSC7,{ "C7_CONAPRO", "C", TamSx3("C7_CONAPRO")[1],0})
			
			clArqSQL := CriaTrab(aStruSC7, .T.)			
			DbUseArea(.T.,,clArqSQL,clArqSQL,.F.,.F.)
			dbSelectArea(clArqSQL)
			
			SC7->(DbSetOrder(2))
			If SC7->(dbSeek(xFilial("SC7")+aCols[n,GDFieldPos("DT_COD")]+clCodFor+clLoja))
				While SC7->(!EOF()) .And. SC7->(C7_FILIAL+C7_PRODUTO+C7_FORNECE+C7_LOJA) == xFilial("SC7")+aCols[n,GDFieldPos("DT_COD")]+clCodFor+clLoja
				    If (SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA) > 0 .And. SC7->C7_RESIDUO <> 'S' .And. Empty(SC7->C7_ENCER)
				   		RecLock(clArqSQL,.T.)
						(clArqSQL)->C7_NUM    	 := SC7->C7_NUM
			  			(clArqSQL)->C7_ITEM   	 := SC7->C7_ITEM
			  			(clArqSQL)->C7_QUANT  	 := SC7->C7_QUANT
						(clArqSQL)->C7_TOTAL 	 := SC7->C7_TOTAL
				  		(clArqSQL)->C7_QTDACLA	 := SC7->C7_QTDACLA
				  		(clArqSQL)->C7_EMISSAO	 := DTOS(SC7->C7_EMISSAO)
				  		(clArqSQL)->C7_PRECO	 := SC7->C7_PRECO 
				  		(clArqSQL)->C7_CONAPRO	 := SC7->C7_CONAPRO
						(clArqSQL)->(MsUnLock())
					EndIf
					SC7->(DbSkip())
				End				
			EndIf	  	
		#ENDIF
	Else
		#IFDEF TOP            	
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
			// |  MONTA QUERY   |	
		    // ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
			clQuery += " SELECT DISTINCT C7_NUM, C7_EMISSAO, C7_CONAPRO"
			clQuery += " FROM " + RetSqlName("SC7") + " SC7 "
			clQuery += " WHERE C7_FILENT = '" + xFilial("SC7") + "' AND D_E_L_E_T_ <> '*' "
			clQuery += " AND C7_FORNECE = '" + clCodFor + "'"
			If lConsLoja
				clQuery += " AND C7_LOJA = '" + clLoja + "'" 
			EndIf
			clQuery += " AND C7_ENCER = ' ' AND C7_RESIDUO <> 'S'"
			clQuery += " AND (C7_QUANT - C7_QUJE - C7_QTDACLA) > 0"
			clQuery += " ORDER BY C7_EMISSAO"
			clQuery := ChangeQuery(clQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,clQuery),clArqSQL, .T., .T.)
		#ELSE
			aStruSC7 := {}
			AADD(aStruSC7,{ "C7_NUM",     "C",   6, 0})
			AADD(aStruSC7,{ "C7_EMISSAO", "C",   8, 0})
			AADD(aStruSC7,{ "C7_CONAPRO", "C", TamSx3("C7_CONAPRO")[1],0})
		
			clArqSQL := CriaTrab(aStruSC7, .T.)			
			DbUseArea(.T.,,clArqSQL,clArqSQL,.F.,.F.)
			dbSelectArea(clArqSQL)
			
			SC7->(DbSetOrder(3))
			If SC7->(dbSeek(xFilial("SC7")+clCodFor+clLoja))
				While SC7->(!EOF()) .And. SC7->(C7_FILIAL+C7_FORNECE+C7_LOJA) == xFilial("SC7")+clCodFor+clLoja
				    If SC7->C7_RESIDUO <> 'S' .And. Empty(SC7->C7_ENCER)
				   		RecLock(clArqSQL,.T.)
						(clArqSQL)->C7_NUM    	 := SC7->C7_NUM
				  		(clArqSQL)->C7_EMISSAO	 := DTOS(SC7->C7_EMISSAO)
				  		(clArqSQL)->C7_CONAPRO	 := SC7->C7_CONAPRO
						(clArqSQL)->(MsUnLock())
					EndIf
					SC7->(DbSkip())
				End				
			EndIf	  	
		#ENDIF	
	EndIf
	
	dbSelectArea(clArqSQL)
	(clArqSQL)->(dbGoTop())
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
	// |  VERIFICA SE ECONTROU PEDIDOS    |
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	If (clArqSQL)->(!EOF()) // -> ENCONTROU PEDIDOS
		MarkBrwPC(clArqSQL,clCodFor,clLoja,clNota,clSerie,lPedDoc)
	Else
		Aviso(STR0019,(STR0020+aCols[n,GDFieldPos("DT_ITEM")]+STR0021+clNota),{STR0004})
	EndIf
	(clArqSQL)->(dbCloseArea())
ElseIf nlOpc == 6
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	MsSeek(xFilial("SB1")+aCols[n,GDFieldPos("DT_COD")])
	
	If SDS->DS_TIPO == "D"
		lRet := F4NFORI(,,"M->DT_NFORI",clCodFor,clLoja,aCols[n,GDFieldPos("DT_COD")],"A140I",,@nRecSDT) .And. nRecSDT<>0
	ElseIf SDS->DS_TIPO == "C"
		lRet := F4COMPL(,,,clCodFor,clLoja,aCols[n,GDFieldPos("DT_COD")],"A140I",@nRecSDT,"M->DT_NFORI") .And. nRecSDT<>0
	EndIf
EndIf	

RestArea(aAreaSB1)
Return
               
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | MarkBrwPC  ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Funcao responsavel por criat MsSelect/MarkBrowse para que o      ³±±  
±±³          | usuario escolha os pedidos de compra referentes aos itens na NF  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clArqSQL  = String com o nome da Tabela SQL                      ³±±  
±±³          | alItem1   = Dados do item da nota fiscal                         ³±±  
±±³          |          [1] - Cod. Produto                                      ³±±     
±±³          |          [2] - Cod. Produto FOrnecedor                           ³±±  
±±³          |          [3] - Quant. do item na Nf                              ³±±  
±±³          |          [4] - Valor unitario                                    ³±±  
±±³          | clCodFor  = Cod. Fornec./Cli.                                    ³±±  
±±³          | clLoja    = Loja                                                 ³±±  
±±³          | clNota    = Num. Nota                                            ³±±    
±±³          | clSerie   = Serie da Nota                                        ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ ProcPCxNFe                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Static Function MarkBrwPC(clArqSQL,clCodFor,clLoja,clNota,clSerie,lPedDoc)   
    Local clQZ4         := 0
	Local olFont        := TFont ():New(,,-11,.T.,.T.,5,.T.,5,.F.,.F.)
	Local alSize    	:= MsAdvSize() 
	Local nlTl1     	:= alSize[1]
	Local nlTl2    		:= alSize[2]
	Local nlTl3    		:= alSize[1]+300
	Local nlTl4     	:= alSize[2]+480
	Local clPed         := ""
	Local clItmPC       := ""   
	Local alEstru       := {}  
	Local llInvert      := .F.  
	Local alCampos      := {} 
	Local clTabTmp      := ""   
	Local clTMPMark     := ""
	Local clTMPQtd      := 0      
	Local olSayQtd      := NIL   
	Local olMsSel01     := NIL  
	Local clMarca       := GetMark() // Essa variável não pode ter outro conteudo
	Local nOpca			:= 1
	Local nLinhaSel		:= n
	Local nX			:= 0
	Local lA140IPed		:= ExistBlock("A140IPED")
	Local aCampos		:= {}
	Local nY			:= 0
	Local cCampoUsr		:= ""
	Local nPosCpo		:= 0
	Local lInforma		:= .F.
	Private opDlgMPed   := NIL 
	
	// Foi necessario criar essas variaveis para que fosse possivel usar a funcao padrao do sistema A120Pedido()
	Private INCLUI      := .F.
	Private ALTERA      := .F.
	Private nTipoPed    := 1  
	Private cCadastro   := STR0022  
	Private l120Auto    := .F.  	                                   
	
	If !lPedDoc
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
		// |  ESTRUTURA PARA TABELA TEMPORARIA  |	
	   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		alEstru := {}   
		aadd(alEstru,{"MMARK",     "C",  LEn(clMarca),           0                     })
		aadd(alEstru,{"PED ",      "C",  TamSx3("C7_NUM")[1],    0                     })
		aadd(alEstru,{"ITEM",      "C",  TamSx3("C7_ITEM")[1],   0                     })
		aadd(alEstru,{"DDATA",     "D",  8                   ,   0                     })
		aadd(alEstru,{"QTDDISP" ,  "N",  TamSx3("C7_QUANT")[1],  TamSx3("C7_QUANT")[2] })  
		aadd(alEstru,{"PRECO" 	,  "N",  TamSx3("C7_PRECO")[1],  TamSx3("C7_PRECO")[2] })  
		aadd(alEstru,{"MMARKOLD",   "C",  LEn(clMarca),           0                     })  
		aadd(alEstru,{"CONAPRO",    "C",  TamSx3("C7_CONAPRO")[1],  0                   })
		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
		// |  CAMPOS PARA MSSELECT  |	
	   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		alCampos := {}   
		aAdd(alCampos,{"MMARK"    , , ""   	       ,""                      	})
		aAdd(alCampos,{"PED"      , , STR0055      ,PesqPict("SC7","C7_NUM")  	})
		aAdd(alCampos,{"ITEM"     , , STR0056      ,PesqPict("SC7","C7_ITEM")   }) 
		aAdd(alCampos,{"DDATA"    , , STR0057      ,                            })   
		aAdd(alCampos,{"QTDDISP"  , , STR0058      ,PesqPict("SC7","C7_QUANT")  })  

		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 	 
		// |  Ponto de entrada utilizado para adicionar campos na interface de visualização de pedidos  |	
	   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If lA140IPed
			aCampos := ExecBlock("A140IPED",.F.,.F.,{2,alEstru,alCampos})
			If ValType(aCampos[2]) == "A"
				alEstru := aCampos[2][1]
			EndIf
			If ValType(aCampos[3]) == "A"
				alCampos := aCampos[3][1]
			EndIf
		EndIf

	Else
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
		// |  ESTRUTURA PARA TABELA TEMPORARIA  |	
	   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		alEstru := {}   
		aadd(alEstru,{"MMARK",     "C",  Len(clMarca),            0                     })
		aadd(alEstru,{"PED ",      "C",  TamSx3("C7_NUM")[1],     0                     })
		aadd(alEstru,{"DDATA",     "D",  8                   ,    0                     })
		aadd(alEstru,{"MMARKOLD",   "C",  LEn(clMarca),           0                     })  
		aadd(alEstru,{"CONAPRO",    "C",  TamSx3("C7_CONAPRO")[1],  0                   })
				
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
		// |  CAMPOS PARA MSSELECT  |	
	   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		alCampos := {}   
		aAdd(alCampos,{"MMARK"    , , ""   	       ,""                      	})
		aAdd(alCampos,{"PED"      , , STR0055      ,PesqPict("SC7","C7_NUM")  	})
		aAdd(alCampos,{"DDATA"    , , STR0057      ,                            })   
	EndIf	
	// Cria e seleciona a tabela temporária
	clTabTmp := CriaTrab(alEstru,.T.)
	dbUseArea(.T.,,clTabTmp,"TMP",.F.,.F.)
	dbSelectArea("TMP")

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 	 
	// |  TRANSFERE OS DADOS PARA A TABELA TEMPORARIA  |	
   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If !lPedDoc
		dbSelectArea(clArqSql)
		&(clArqSql+"->(dbGoTop())")   
		While &(clArqSql+"->(!EOF())")    
	 		clPed 			:= &(clArqSql+"->C7_NUM") 
	  		clItmPc 		:= &(clArqSql+"->C7_ITEM")
	  		clTMPMark       := ""
	  		clTMPQtd        := 0    
			
			DbSelectArea("TMP")
	   		If RecLock("TMP",.T.)       
				TMP->PED     	:= clPed
	  			TMP->ITEM    	:= clItmPc    
	  			TMP->DDATA  	:= StoD(&(clArqSql+"->C7_EMISSAO"))
				TMP->QTDDISP 	:= (&(clArqSql+"->C7_QUANT") - (&(clArqSql+"->C7_QTDACLA")+ clQZ4))
		  		TMP->MMARK   	:= clTMPMark
		  		TMP->PRECO      := (&(clArqSql+"->C7_PRECO")) 
		  		TMP->CONAPRO    := (&(clArqSql+"->C7_CONAPRO"))
    
				// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 	 
				// |  Ponto de entrada utilizado para adicionar campos na interface de visualização de pedidos  |	
			   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
				If lA140IPed
					If ValType(aCampos[1]) == "A"
						For nY:=1 to Len(aCampos[1])
							cCampoUsr := "CAMPO"+AllTrim(Str(nY))
							nPosCpo := AScan( alEstru, {|x| AllTrim(x[1]) == cCampoUsr } )
							If nPosCpo > 0
								If alEstru[nPosCpo][2]=="D"											// Se campo tipo Data
									TMP->(&(cCampoUsr)) := StoD(&(clArqSql+"->"+aCampos[1][nY]))	// Converte para data
								Else
									TMP->(&(cCampoUsr)) := (&(clArqSql+"->"+aCampos[1][nY]))		// Caso contrário não converte
								EndIf
							Else
								TMP->(&(cCampoUsr)) := (&(clArqSql+"->"+aCampos[1][nY]))
							EndIf
						Next nY
					EndIf
				EndIf

	            //Marca o registro como já utilizado //
	            If nLinhaSel>0 .And. !Empty(aCols[nLinhaSel,GDFieldPos("DT_PEDIDO")])
					If aCols[nLinhaSel,GDFieldPos("DT_PEDIDO")]==clPed .And. aCols[nLinhaSel,GDFieldPos("DT_ITEMPC")]==clItmPc
						TMP->MMARK   :=clMarca
						TMP->MMARKOLD:=clMarca
					EndIf
				EndIf
				TMP->(MsUnLock())
			EndIf 
			
			DbSelectArea(clArqSql)
			&(clArqSql)->(dbSkip())
		EndDo 
	Else
		dbSelectArea(clArqSql)
		&(clArqSql+"->(dbGoTop())")   
		While &(clArqSql+"->(!EOF())")    
	 		clPed 			:= &(clArqSql+"->C7_NUM") 
	  		clTMPMark       := ""	  		
	  					
			DbSelectArea("TMP")
	   		If RecLock("TMP",.T.)       
				TMP->PED     	:= clPed
	  			TMP->DDATA  	:= StoD(&(clArqSql+"->C7_EMISSAO"))
		  		TMP->MMARK   	:= clTMPMark
		  		TMP->CONAPRO    := (&(clArqSql+"->C7_CONAPRO"))
				TMP->(MsUnLock())
				SC7->(dbSetOrder(2))
				For nX := 1 To Len(aCols)
					If !Empty(aCols[nX,GDFieldPos("DT_PEDIDO")]) .And. aCols[nX,GDFieldPos("DT_PEDIDO")]==clPed 
						TMP->MMARK   :=clMarca
						TMP->MMARKOLD:=clMarca
					EndIf
				Next nX
			EndIf 
			
			DbSelectArea(clArqSql)
			&(clArqSql)->(dbSkip())
		EndDo 	
	EndIf	                                       
	TMP->(dbGoTop())                                                                
	                  
	DEFINE MSDIALOG opDlgMPed TITLE STR0054 From nlTl1,nlTl2 to nlTl3,nlTl4 PIXEL     

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
	// |  CABECALHO DA TELA  |	
   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	@(nlTl1+10),nlTl2+5 to (nlTl1+23),(nlTl2+240) PIXEL OF opDlgMPed
	IF !lPedDoc
 		@(nlTl1+14),(nlTl2+010) Say "NF: " + clNota + " - Item: " + AllTrim(aCols[nLinhaSel,GDFieldPos("DT_ITEM")]) + " / " + AllTrim(aCols[nLinhaSel,GDFieldPos("DT_COD")]) + " - " + Posicione("SB1",1,(xFilial("SB1")+PadR(aCols[nLinhaSel,GDFieldPos("DT_COD")],TamSX3("B1_COD")[1])),"B1_DESC")   Font olFont Pixel Of opDlgMPed
	Else
		@(nlTl1+14),(nlTl2+010) Say "NF: " + clNota + " - Fornecedor: " + clCodFor + "/" + clLoja + " - " + Posicione("SA2",1,xFilial("SA2")+clCodFor+clLoja,"A2_NOME") Font olFont Pixel Of opDlgMPed
	EndIf 		

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
	// |  MARKBROWSE / MSSELECT |	
   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   	
	olMsSel01 :=  MsSelect():New('TMP','MMARK',"",alCampos,@llInvert,@clMarca,{(nlTl1+30),(nlTl2+5),(nlTl3-175),(nlTl4-240)},,opDlgMPed)	
	olMsSel01:oBrowse:lColDrag    := .T.
	olMsSel01:bMark := {|| (MarcaReg(clMarca,lPedDoc), olMsSel01:oBrowse:Refresh(), opDlgMPed:Refresh())}
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
	// |  BOTOES    |	
   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	obTVisPe := TButton():New(nlTl1+132,nlTl2+6,STR0023,opDlgMPed,{|| MsgRun(STR0062+Space(1)+TMP->PED+STR0006,STR0001, {|| A120Pedido("SC7",PosSC7(TMP->PED),2)})   } ,055,012,,,,.T.)
	DEFINE SBUTTON FROM nlTl1+134,nlTl2+178 TYPE 1 ACTION(eVal( {|| If(At140IVlPd(clCodFor,clLoja,clNota,clSerie,aCols[nLinhaSel,GDFieldPos("DT_COD")],lPedDoc),(nOpca:=2, opDlgMPed:End()),)})) ENABLE Of opDlgMPed
	DEFINE SBUTTON FROM nlTl1+134,nlTl2+212 TYPE 2 ACTION opDlgMPed:End() ENABLE Of opDlgMPed
 	
 	ACTIVATE DIALOG opDlgMPed CENTERED
	          
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
	// | FECHA E DELETA ARQ. TAB. TEMP.     |		
   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
   	If nOpca == 2	
	   TMP->(dbGoTop())
		While TMP->(!EOF())
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
			// | GRAVA O NUMERO DO PEDIDO DE COMPRA NO ACOLS  |	
		 	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 	
			If !Empty(TMP->MMARK) .And. !Empty(TMP->PED)
				If !lPedDoc
					aCols[nLinhaSel,GDFieldPos("DT_PEDIDO")] := TMP->PED
					aCols[nLinhaSel,GDFieldPos("DT_ITEMPC")] := TMP->ITEM
					Exit
				Else				   
					SC7->(dbSetOrder(2))
				    For nX := 1 To Len(aCols)
						If SC7->(dbSeek(xFilial("SC7")+aCols[nX,GDFieldPos("DT_COD")]+clCodFor+clLoja+TMP->PED))
							If aCols[nX,GDFieldPos("DT_QUANT")] <= SC7->C7_QUANT
								aCols[nX,GDFieldPos("DT_PEDIDO")] := SC7->C7_NUM
								aCols[nX,GDFieldPos("DT_ITEMPC")] := SC7->C7_ITEM
							Else
								If !lInforma
									AVISO(STR0019,"Para os itens do pedido com quantidade inferior aos itens correspondentes da nota utilize a opção de vínculo por Item.",{STR0004})
									lInforma := .T.
								EndIf	
							EndIf
						EndIf
				    Next nX
				EndIf
			Else
				If lPedDoc 
					If !Empty(TMP->MMARKOLD)
						SC7->(dbSetOrder(2))
						For nX := 1 To Len(aCols)
							If SC7->(dbSeek(xFilial("SC7")+aCols[nX,GDFieldPos("DT_COD")]+clCodFor+clLoja+TMP->PED))
								aCols[nX,GDFieldPos("DT_PEDIDO")] := ""
								aCols[nX,GDFieldPos("DT_ITEMPC")] := ""
							EndIf
						Next nX
					EndIf
				Else
					If !Empty(TMP->MMARKOLD) .And. 	aCols[nLinhaSel,GDFieldPos("DT_PEDIDO")] ==  TMP->PED .And. aCols[nLinhaSel,GDFieldPos("DT_ITEMPC")] == TMP->ITEM
						aCols[nLinhaSel,GDFieldPos("DT_PEDIDO")] := ""
						aCols[nLinhaSel,GDFieldPos("DT_ITEMPC")] := ""
					EndIf
				EndIf
			EndIf
			TMP->(DbSkip())
		EndDo
	EndIf
		
	TMP->(dbCloseArea())       
	If File( AllTrim(clTabTmp)+GetDBExtension())         
		Ferase(AllTrim(clTabTmp)+GetDBExtension())       
	EndIf  
Return Nil 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | MarcaReg	  ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Executada quando o registro e marcado                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clMarca   = String retornada do GETMark()                        ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MarkBrwPC                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Static Function MarcaReg(clMarca,lPedDoc)
Local nRecno := TMP->(Recno())

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// | Verifica se o Pedido está Bloqueado e se o parametro  |
// | MV_RESTNFE permite vinculo com a NFE                  |
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV("MV_RESTNFE")=="S" .And. TMP->CONAPRO=="B"
	RecLock("TMP",.F.)
	TMP->MMARK := ""
	TMP->(MsUnLock())
	Aviso("A140RESTNFE",STR0156,{STR0004})
	Return Nil
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// | VERIFICA SE O VALOR E ZERO. SE SIM DESMARCA REGISTRO  |
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lPedDoc
	TMP->(dbGoTop())
	While TMP->(!EOF())
		If !Empty(TMP->MMARK) .And. nRecno <> TMP->(Recno())
			RecLock("TMP",.F.)
			TMP->MMARK := ""
			TMP->(MsUnLock())
			Exit
		EndIF
		TMP->(DBSKIP())
	EndDo
EndIf

TMP->(dbGoTo(nRecno))
Return Nil      

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |  PosSC7    ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Funcao para posicionar a Tabela SC7 no pedido escolhido          ³±±
±±³          | retorna o recno que sera passado como parametro na funcao padrao ³±±             
±±³          | do sistema A120Pedido()                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clPed = Numero do pedido de compra                               ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ nlRet = SC7->(Recno())                                           ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MarkBrwPC	                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/  
Static Function PosSC7(clPed) 
Local nlRet := 0
 	
dbSelectArea("SC7")
dbSetOrder(1)
SC7->(dbGoTop())
If dbSeek(xFilial("SC7")+PadR(clPed,TamSx3("C7_NUM")[1]) ) 
	nlRet := SC7->(Recno()) 
EndIf

Return nlRet 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | ExecTela   ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Funcao que monta aCols, aHeader para tela e executa rotina aut.  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nlOpc     := Opcao escolhida (2-Visu / 3-Gerar)                  ³±±  
±±³          | clCodFor  := Cod. Fornecedor/Cliente                             ³±±  
±±³          | clLoja    := Loja                                                ³±±
±±³          | clNota    := Num. Nota                                           ³±±
±±³          | clSerie   := Serie                                               ³±±
±±³          | olLBox    := Objeto                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ Nil                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MontaBrw	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Function ExecTela(nlOpc,clCodFor,clLoja,clNota,clSerie,olLBox,aColsGrid,nlPosCFor,nlPosLoja,nlPosNum,nlPosSer)
	Local nY			:= 0 
	Local nlUsado       := 0
	Local alDTVirt      := {}
	Local alDTVisu      := {}                             
	Local alRecDT       := {}   
	Local alSF1         := {}
	Local alSD1         := {}         
	Local alSize        := MsAdvSize(.T.)
	Local aErro			:= {}
	Local clKey         := ""
	Local clTab1	    := "SDS"  
	Local clTab2	    := "SDT"    
	Local clAwysT       := "AllwaysTrue"
	Local alCpoEnch     := {}  
	Local alHeaderDT    := {}  
	Local llPedCom      := .F.
	Local llD1Imp       := .F.
	Local lProcNFe		:= .F.
	Local aNotFields    := {"DT_FILIAL","DT_VALFRE","DT_SEGURO","DT_DESPESA"}
	Local cErroExAut    := ""
	Local lProc			:= .F.
	Local nX			:= 0
	Local aAreaSF1		:= SF1->(GetArea())
	
	Local nI		 	:= 0
	Local aSerAltern	:= {}
	Local cSerAltern	:= ""
	Local cTamSerie 	:= TamSX3("F1_SERIE")[1]
		
	Default aColsGrid   := {}
	Default nlPosCFor	:= 0
	Default nlPosLoja	:= 0
	Default nlPosNum	:= 0
	Default nlPosSer	:= 0
	
	Private lMsErroAuto := .F.
	Private aCols 	    := {}
	Private aHeader     := GdMontaHeader(	@nlUsado     	 ,; //01 -> Por Referencia contera o numero de campos em Uso
  									@alDTVirt                ,; //02 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Virtuais
  									@alDTVisu                ,; //03 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Visuais
  									clTab2                   ,; //04 -> Opcional, Alias do Arquivo Para Montagem do aHeader
  									{"DT_FILIAL"} 			 ,; //05 -> Opcional, Campos que nao Deverao constar no aHeader
  									.F.                      ,; //06 -> Opcional, Carregar Todos os Campos
  									.F.                      ,; //07 -> Nao Carrega os Campos Virtuais
  									.F.                      ,; //08 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
  									NIL                      ,; //09 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
  									.T.                      ,; //10 -> Verifica se Deve Checar se o campo eh usado  
  									.T.                      ,;
  									.F.                      ,;
  									.F.                      ,;
  									)       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente monta a tela se nao estiver gerando o docto.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nlOpc <> 3 .And. nlOpc <> 5) .Or. !SDS->(FieldPos("DS_VALMERC")) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ADHeadRec("SDT",aHeader)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ POSICIONA A TABELA SDS / CARREGA VARIAVEIS DE MEMORIA   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		dbSelectArea(clTab1)
		dbSetOrder(1)
		&(clTab1+"->(dbGoTop())")
		dbSeek(xFilial(clTab1)+clNota+clSerie+clCodFor+clLoja)
	 	RegToMemory("SDS",.F.)	
	    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CAMPOS USADOS PARA ENCHOICE   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	    dbSelectArea("SX3") 
	    SX3->(dbSetOrder(1))
	    SX3->(dbGoTop())
		SX3->(dbSeek("SDS"))
		alCpoEnch:={}
		Do While !Eof().And.(SX3->X3_ARQUIVO=="SDS")     
			If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL 
				If !AllTrim(SX3->X3_CAMPO)$ "DS_TRANSP#DS_PLACA#DS_PLIQUI#DS_PBRUTO#DS_ESPECI1#DS_ESPECI2#DS_ESPECI3#DS_ESPECI4#DS_VOLUME1#DS_VOLUME2#DS_VOLUME3#DS_VOLUME4#DS_TPFRETE#DS_FRETE#DS_SEGURO#DS_DESCONT#DS_DESPESA#DS_VALMERC" .And.;
					AllTrim(SX3->X3_CAMPO) <> "DS_DOCLOG"
					aAdd(alCpoEnch,ALLTRIM(X3_CAMPO))
				EndIf
			Endif
			DbSkip()                              
		EndDo               
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ MONTA ACOLS   ³  
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		dbSelectArea("SDT")
		SDT->(dbSetOrder(1))
		SDT->(dbGoTop())
		alRecDT := {}	
		alHeaderDT:=aClone(aHeader) 
		clKey := xFilial("SDS")+M->DS_CNPJ+clCodFor+clLoja+clNota+clSerie
		aCols := GdMontaCols(	@alHeaderDT		,; 	//01 -> Array com os Campos do Cabecalho da GetDados
			  	   				@nlUsado		,;	//02 -> Numero de Campos em Uso
			  	 				@alDTVirt		,;	//03 -> [@]Array com os Campos Virtuais
						  		@alDTVisu   	,;	//04 -> [@]Array com os Campos Visuais
				           		clTab2			,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
						  		{"DS_TIPO"}		,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
						  		@alRecDT		,;	//07 -> [@]Array unidimensional contendo os Recnos
						  		clTab1			,;	//08 -> Alias do Arquivo Pai
						  		clKey  			,;	//09 -> Chave para o Posicionamento no Alias Filho
				 			  	NIL				,;	//10 -> Bloco para condicao de Loop While
				 				NIL				,;	//11 -> Bloco para Skip no Loop While
				 				.F.				,;	//12 -> Se Havera o Elemento de Delecao no aCols
				 				.F.				,;	//13 -> Se cria variaveis Publicas
				 				.T.				,;	//14 -> Se Sera considerado o Inicializador Padrao
				 				NIL				,;	//15 -> Lado para o inicializador padrao
				 				NIL				,;	//16 -> Opcional, Carregar Todos os Campos
				 				.F.				,;	//17 -> Opcional, Nao Carregar os Campos Virtuais
				 				NIL				,;	//18 -> Opcional, Utilizacao de Query para Selecao de Dados
								NIL				,;	//19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
				 				NIL				,;	//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
				 				.F.				,;	//21 -> Carregar Coluna Fantasma
								NIL				,;	//22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
								.T.				,;	//23 -> Verifica se Deve Checar se o campo eh usado
								.T.				,;	//24 -> Verifica se Deve Checar o nivel do usuario
								NIL				,;	//25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
								NIL				,;	//26 -> [@]Array que contera as chaves conforme recnos
								NIL				,;	//27 -> [@]Se devera efetuar o Lock dos Registros
								NIL				,;	//28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
						        NIL				,;	//29 -> Numero maximo de Locks a ser efetuado
								.F.				,;	//30 -> Utiliza Numeracao na GhostCol				 				
							 	NIL				,;	//31
								4		    	 ;	//32 -> nOpc
							  	)
							  	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha ocorrido erro durante a geracao da pre-nota ou doc. entrada.   ³
		//³Verifica se eh nota de dev ou compl. preco    							  ³  
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  		
		If M->DS_STATUS == "E" .And. nlOpc == 4
			nlOpc := If(M->DS_TIPO $ "DC",6,4)
		EndIf 
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se foi marcado pelo menos um documento   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aColsGrid)
			If (aColsGrid[nX][1])
				lProcNfe := .T.
				Exit
			EndIf
		Next nX	
		IF !lProcNfe
			If nlOpc == 3
				Aviso(STR0019, STR0185 ,{STR0004}) //"Nao ha documento(s) selecionado(s) para geração de documentos."				
			ElseIf nlOpc == 5
				Aviso(STR0019, STR0186 ,{STR0004}) //Nao ha documento(s) selecionado(s) para exclusão.
			EndIf
		EndIf
	EndIf					  	
	
	If SDS->(FieldPos("DS_VALMERC")) >0
	   	If lProcNfe .And. nlOpc == 3
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ GERA A PRE-NOTA   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If MsgYesNo(STR0161,STR0019)    //"Confirma a geração de Pré-Nota ou Documento de Entrada (o segundo nos casos de Bonificação ou Complemento de Preço) para os documentos selecionados?"
				Begin Transaction            
				For nX := 1 To Len(aColsGrid)
					If (aColsGrid[nX][1])			   		
				   		SDS->(dbSetOrder(1))
						If SDS->(DbSeek(xFilial("SDS")+aColsGrid[nX][nlPosNum]+aColsGrid[nX][nlPosSer]+aColsGrid[nX][nlPosCFor]+aColsGrid[nX][nlPosLoja])) .And.;
							SDS->DS_STATUS <> "P"
							alSF1:=F1Imp(aColsGrid[nX][nlPosCFor],aColsGrid[nX][nlPosLoja],aColsGrid[nX][nlPosNum],aColsGrid[nX][nlPosSer],"SDS")
							MsgRun(STR0029,,{|| IIF(!Empty(alSD1:=D1Imp(aColsGrid[nX][nlPosCFor],aColsGrid[nX][nlPosLoja],aColsGrid[nX][nlPosNum],aColsGrid[nX][nlPosSer])),llD1Imp:=.T.,llD1Imp:=.F.)})
							If llD1Imp
								lMSErroAuto	:= .F.
								lAutoErrNoFile := .T.
								If SDS->DS_TIPO $ "OC"
									MsgRun(STR0073,,{|| MSExecAuto({|x,y,z| MATA103(x,y,z)},alSF1,alSD1,3)})
								Else
									MsgRun(STR0024,,{|| MSExecAuto({|x,y,z| MATA140(x,y,z)},alSF1,alSD1,3)})
							   	EndIf
							   	lProcNFe := IIF((!lMsErroAuto .And. !lProcNFe),.T.,.F.)
							   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ APOS EXECUTADA A ROTINA AUTOMATICA                 ³
								//³ ATUALIZA REGISTRO ( STATUS, DATA IMPORTACAO ...)   ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
							   	dbSelectArea("SDS")
							   	dbSetOrder(1)
							   	If !lMsErroAuto
								   	lProcNFe := .T.
								   	If dbSeek(xFilial("SDS")+aColsGrid[nX][nlPosNum]+aColsGrid[nX][nlPosSer]+aColsGrid[nX][nlPosCFor]+aColsGrid[nX][nlPosLoja])
								   		RecLock("SDS",.F.)
								   		Replace DS_USERPRE  With cUserName
								   		Replace DS_DATAPRE  With dDataBase
								   		Replace DS_HORAPRE  With Time()
								   		Replace DS_STATUS   With 'P' // P = PROCESSADA PELO PROTHEUS    
								   		Replace DS_DOCLOG 	With '' 
								   		MsUnLock()
								   	EndIf		   	
								Else
									cErroExAut := ""
									aErro := GetAutoGRLog()
									For nY := 1 To Len(aErro)
										cErroExAut += aErro[nY] +CRLF
									Next nY
									If dbSeek(xFilial("SDS")+aColsGrid[nX][nlPosNum]+aColsGrid[nX][nlPosSer]+aColsGrid[nX][nlPosCFor]+aColsGrid[nX][nlPosLoja])
										RecLock("SDS",.F.)
										Replace DS_DOCLOG With cErroExAut
										Replace DS_STATUS With 'E'
										MsUnlock()
									EndIf
								EndIf
							EndIf
						EndIf									   	
					EndIf
				Next nX
				If lProcNFe .And. llD1Imp
					Aviso(STR0019, STR0025 ,{STR0004})
				EndIf
				End Transaction
			EndIf
		ElseIf lProcNfe .And. nlOpc == 5
			If MsgYesNo(STR0162,STR0019) //"Confirma a exclusão de todos os documentos selecionados?"
				For nX := 1 To Len(aColsGrid)
					If (aColsGrid[nX][1])				   		
				   		SDS->(dbSetOrder(1))
						If SDS->(DbSeek(xFilial("SDS")+aColsGrid[nX][nlPosNum]+aColsGrid[nX][nlPosSer]+aColsGrid[nX][nlPosCFor]+aColsGrid[nX][nlPosLoja])) .And.;
							SDS->DS_STATUS <> "P"
							SDT->(DbSetOrder(1))
							If SDT->(DbSeek(xFilial("SDT")+SDS->(DS_CNPJ+DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)))
								Do While SDT->(!EOF()) .And. SDT->(DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE) == xFilial("SDT")+SDS->(DS_CNPJ+DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)
									SDT->(RecLock("SDT",.F.))
									SDT->(DbDelete())
									SDT->(dbSkip())
								EndDo
							EndIf
							SDS->(FKCommit())
							SDS->(RecLock("SDS",.F.))
							SDS->(DbDelete())
						EndIf
					EndIf
				Next nX
			EndIf
		ElseIf (nlOpc == 2 .Or. nlOpc == 4 .Or. nlOpc == 6)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ MONTA TELA MODELO 3   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Mod3XML(nlOpc,;               								  			// 01 -> Opcao 
					"NF-e - " + If((nlOpc == 4 .Or. nlOpc == 6),STR0009,STR0010),; // 02 -> Titulo da Tela 
					clTab1,;                  						  		  		// 03 -> Tabela para Enchoice 
					clTab2,;               									 		// 04 -> Tabela para GetDados
					alCpoEnch,;                 							  		// 05 -> Campos Enchoice
					clAwysT,;                 								  		// 06 -> CampoOk
					clAwysT,;                  								 		// 07 -> LinhaOk
					nlOpc,;                 										// 08 -> Opcao Enchoice
					nlOpc,;                  										// 09 -> Opcao GetDados
					A140ITudOk(),;             										// 10 -> TdOk
					.T.,;                  											// 11 -> Se carrega Campos Virtuais
					alCpoEnch,;                  									// 12 -> Campos alterar
					GetRodape(clCodFor,clLoja,clNota,clSerie,clTab1),;   			// 13 -> Array com as informacoes do Radape
					{clCodFor,clLoja,clNota,clSerie,SDS->DS_TIPO})   				// 14 -> Campos da Nota	
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ MONTA TELA MODELO 3   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Mod3XML(nlOpc,;               								  			// 01 -> Opcao 
				"NF-e - " + If((nlOpc == 4 .Or. nlOpc == 6),STR0009,If(nlOpc == 3,STR0011,If(nlOpc == 2,STR0010,STR0080))),; // 02 -> Titulo da Tela 
				clTab1,;                  						  		  		// 03 -> Tabela para Enchoice 
				clTab2,;               									 		// 04 -> Tabela para GetDados
				alCpoEnch,;                 							  		// 05 -> Campos Enchoice
				clAwysT,;                 								  		// 06 -> CampoOk
				clAwysT,;                  								 		// 07 -> LinhaOk
				nlOpc,;                 										// 08 -> Opcao Enchoice
				nlOpc,;                  										// 09 -> Opcao GetDados
				A140ITudOk(),;             										// 10 -> TdOk
				.T.,;                  											// 11 -> Se carrega Campos Virtuais
				alCpoEnch,;                  									// 12 -> Campos alterar
				GetRodape(clCodFor,clLoja,clNota,clSerie,clTab1),;   			// 13 -> Array com as informacoes do Radape
				{clCodFor,clLoja,clNota,clSerie,SDS->DS_TIPO})   				// 14 -> Campos da Nota	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   		//³ ALIMENTA VETORES PARA A ROTINA AUTOMATICA (MSExecAuto)   ³
	   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		   	alSF1:=F1Imp(clCodFor,clLoja,clNota,clSerie,clTab1)
			MsgRun(STR0029,,{|| IIF(!Empty(alSD1:=D1Imp(clCodFor,clLoja,clNota,clSerie,SDS->DS_STATUS)),llD1Imp:=.T.,llD1Imp:=.F. )})
			If llD1Imp
				// Verifica se existe NF na base com mesmo número e série
				DbSelectArea("SF1")
				DbSetOrder(1)
				If MsSeek(xFilial("SF1")+clNota+clSerie+clCodFor+clLoja)
					If ExistBlock("M140ISER")
						aSerAltern := ExecBlock("M140ISER",.F.,.F.,{clNota,clSerie,clCodFor,clLoja})
						If Valtype(aSerAltern) == 'A' .And. Len(aSerAltern) > 0
							For nI:=1 To Len(aSerAltern) 
								If Len(Alltrim(clSerie)) = cTamSerie // Serie atual com o mesmo tamanho do campo
									If aSerAltern[nI,2] = 1 // Prefixo (a frente da serie) Ex. '.1'
										cSerAltern := Substr(aSerAltern[nI,1],1,1)+Substr(clSerie,2,TamSerie-1)
									Else // Sufixo (apos a serie) Ex. '1.'
										cSerAltern := Substr(clSerie,1,TamSerie-1)+Substr(aSerAltern[nI,1],1,1)
									Endif
								Else // Serie atual com tamanho menor que o tamanho do campo
									If aSerAltern[nI,2] = 1 // Prefixo (a frente da serie) Ex. '.1'
										cSerAltern := Substr(aSerAltern[nI,1],1,1)+Alltrim(clSerie)
									Else // Sufixo (apos a serie) Ex. '1.'
										cSerAltern := Alltrim(clSerie)+Substr(aSerAltern[nI,1],1,1)
									Endif					
								Endif 
								If SF1->(MsSeek(xFilial("SF1")+clNota+Padr(cSerAltern,cTamSerie)+clCodFor+clLoja,.F.))
									If Len(aSerAltern) > nI // Ainda possui alternativas
										Loop
									Endif
									Help(" ",1,"EXISTNF")
									llD1Imp := .F.
									Exit
								Else // Quando não existir ainda, efetuar a alteração da série
									clSerie := cSerAltern
									Exit
								Endif
							Next nI
						Endif
					Else
						Help(" ",1,"EXISTNF")
						llD1Imp := .F.
					Endif
				EndIf
			EndIf 
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ GERA A PRE-NOTA   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If llD1Imp
				Begin Transaction            
	
					lMsErroAuto := .F.
					If SDS->DS_STATUS == "O" .And. MsgYesNo(STR0074,STR0019)
						lProcNFe := .T.
						MsgRun(STR0073,,{|| MSExecAuto({|x,y,z| MATA103(x,y,z)},alSF1,alSD1,3 )})
					ElseIf SDS->DS_STATUS # "O"
						lProcNFe := .T.
				   		MsgRun(STR0024,,{|| MSExecAuto({|x,y,z| MATA140(x,y,z)},alSF1,alSD1,3 )})    
				   	EndIf
				   	
				   	If !lMsErroAuto .And. lProcNFe
				   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ APOS EXECUTADA A ROTINA AUTOMATICA                 ³
						//³ ATUALIZA REGISTRO ( STATUS, DATA IMPORTACAO ...)   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
					   	dbSelectArea(clTab1)
					   	dbSetOrder(1)
					   	&(clTab1)->(dbGoTop())
					   	If dbSeek(xFilial(clTab1)+clNota+clSerie+clCodFor+clLoja)
					   		If RecLock(clTab1,.F.)
					   			Replace DS_USERPRE  With cUserName
					   			Replace DS_DATAPRE  With dDataBase
					   			Replace DS_HORAPRE  With Time()
					   			Replace DS_STATUS   With 'P' // P = PROCESSADA PELO PROTHEUS
					   			&(clTab1)->(MsUnLock())
					   	  		Aviso(STR0019, STR0025 ,{STR0004})
					   		EndIf
					   	EndIf		   	
					ElseIf lProcNFe
						DisarmTransaction()
						lMsErroAuto := .F.
						MostraErro()
					EndIf
				End Transaction
			EndIf
		EndIf
	EndIf
RestArea(aAreaSF1)

Return Nil              
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |  GetRodape ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Funcao que busca as inforamcoes do rodape da tela mod. 3         ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clCodFor  := Cod. Fornecedor/Cliente                             ³±±  
±±³          | clLoja    := Loja                                                ³±±
±±³          | clNota    := Num. Nota                                           ³±±
±±³          | clSerie   := Serie                                               ³±±
±±³          | clTab1    := Tabela SDS                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ Array alNFe				                                        ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ ExecTela	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Static Function GetRodape(clCodFor,clLoja,clNota,clSerie,clTab1)
Local alNFe 	:= {}

dbSelectArea(clTab1)  
dbSetOrder(1)
&(clTab1)->(dbGoTop())
If dbSeek(xFilial(clTab1)+clNota+clSerie+clCodFor+clLoja) 
	aAdd(alNFe, &(clTab1+"->DS_STATUS"  ))	//1
    aAdd(alNFe, &(clTab1+"->DS_ARQUIVO" ))	//2
    aAdd(alNFe, &(clTab1+"->DS_USERIMP" ))	//3
    aAdd(alNFe, &(clTab1+"->DS_DATAIMP" ))	//4
    aAdd(alNFe, &(clTab1+"->DS_HORAIMP" ))	//5
    aAdd(alNFe, &(clTab1+"->DS_CHAVENF" ))	//6
    aAdd(alNFe, &(clTab1+"->DS_VERSAO" ))	//7
    aAdd(alNFe, &(clTab1+"->DS_USERPRE" ))	//8
    aAdd(alNFe, &(clTab1+"->DS_DATAPRE" ))	//9
    aAdd(alNFe, &(clTab1+"->DS_HORAPRE" ))	//10
    If SDS->(FieldPos("DS_VALMERC")) > 0
    	aAdd(alNFe, &(clTab1+"->DS_VALMERC" ))	//11
    	aAdd(alNFe, &(clTab1+"->DS_DESPESA" ))	//12
    	aAdd(alNFe, &(clTab1+"->DS_FRETE"   ))	//13
    	aAdd(alNFe, &(clTab1+"->DS_SEGURO"  ))	//14
    	aAdd(alNFe, &(clTab1+"->DS_DESCONT" ))	//15
    	aAdd(alNFe, &(clTab1+"->(DS_VALMERC+DS_DESPESA+DS_FRETE+DS_SEGURO-DS_DESCONT)"))//16
    	aAdd(alNFe, &(clTab1+"->DS_DOCLOG"  ))	//17
    	aAdd(alNFe, &(clTab1+"->DS_TRANSP"  ))	//18
    	aAdd(alNFe, &(clTab1+"->DS_PBRUTO"  ))	//19
    	aAdd(alNFe, &(clTab1+"->DS_PLIQUI"  ))	//20
    	aAdd(alNFe, &(clTab1+"->DS_ESPECI1"))	//21
    	aAdd(alNFe, &(clTab1+"->DS_ESPECI2"))	//22
    	aAdd(alNFe, &(clTab1+"->DS_ESPECI3"))	//23
    	aAdd(alNFe, &(clTab1+"->DS_ESPECI4"))	//24
    	aAdd(alNFe, &(clTab1+"->DS_VOLUME1"))	//25
    	aAdd(alNFe, &(clTab1+"->DS_VOLUME2"))	//26
    	aAdd(alNFe, &(clTab1+"->DS_VOLUME3"))	//27
    	aAdd(alNFe, &(clTab1+"->DS_VOLUME4"))	//28
    	aAdd(alNFe, &(clTab1+"->DS_PLACA"  ))	//29
    	aAdd(alNFe, &(clTab1+"->DS_TPFRETE"))	//30
    EndIf
EndIf

Return alNFe
              
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |  Mod3XML   ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Rotina principal para importar Schema XML                        ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nlOpc       := Opcao do Uusario (2-Visualizar/3-Gerar Pre Nota)  ³±±  
±±³          | clTitle     := Titulo da Tela                                    ³±±    
±±³          | clTab1      := Alias da Enchoice                                 ³±±
±±³          | clTab2      := Alias da GetDados                                 ³±±
±±³          | alCpoEnch   := Cmpos da Enchoice                                 ³±±
±±³          | clAwysT     := cLinhaOk                                          ³±±
±±³          | clAwysT     := cFieldOk                                          ³±±
±±³          | nlOpc1      := Opcao Enchoice                                    ³±±
±±³          | nlOpc2      := Opcao GetDados                                    ³±±
±±³          | lRet		   := cTudoOk                                           ³±±
±±³          | llVirtual   := llVirtual (Campos Virtuais)                       ³±±
±±³          | alCpoEnch   := Campos Alteracao enchoice                         ³±±
±±³          | alInfRod    := Array com as informacoes do radpe 			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ llRet                                                            ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ ExecTela	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/     
Static Function Mod3XML(nlOpc,clTitle,clTab1,clTab2,alCpoEnch,clAwysT,clAwysT,nlOpc1,nlOpc2,lRet,llVirtual,alAltEnch,alInfRod,aCposNFe) 
	Local alAdvSz    := MsAdvSize(,.F.,400)
	Local alRNfe     := alInfRod
	Local olFld      := NIL
	Local lConfirma  := .F.  
	Local olFont     := TFont ():New(,,-11,.T.,.F.,5,.T.,5,.F.,.F.)
	Local olFont2    := TFont ():New(,,-11,.T.,.T.,5,.T.,5,.F.,.F.)   
	Local clPicture  := "@E 999,999,999.99"
	Local cChave     := ""
	Local olEnch     := NIL    
	Local olGetDd    := NIL  
	Local clGStatus  := IIf( Empty(Upper(alRNfe[1])),STR0027,STR0028)
	Local nPosDesc	 := 0 
	Local nPosProd	 := 0   
	Local cDescProd	 := ""
	Local aButtons	 := {}
	Local alItens    := {} 
	Local alCabec    := {"DT_ITEM","DT_COD","DT_PRODFOR","B1_DESC"}
	Local nLoop
	Local nLoops
	Local lPedDoc	:= .F.
	Local oPanelH
	Local cCombo	:= ""
	Local oCombo
	Local aCpos1   	:= {"DT_NFORI","DT_SERIORI","DT_ITEMORI"}
	Local aBackRot  := aClone(aRotina)
	Local aColsAnt := aClone(aCols)
	
	Private aTrocaF3  := {}        
	Private _opMoD3lg := NIL     
	Default aCposNFe  := {}
	                         
	DEFINE MSDIALOG _opMoD3lg FROM alAdvSz[7]+45,0 TO alAdvSz[6],alAdvSz[5] TITLE clTitle Of oMainWnd PIXEL
	
	oPanelH := tPanel():New(0,0,"",_opMoD3lg,,,,,,0,0)
	
	oPanelE := tPanel():New(0,0,"",oPanelH,,,,,,0,110)	
	oPanelF := tPanel():New(0,0,"",oPanelH,,,,,,0,80) 
	oPanelG := tPanel():New(0,0,"",oPanelH,,,,,,0,0)

	
	oPanelH:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPanelE:Align := CONTROL_ALIGN_TOP
	oPanelF:Align := CONTROL_ALIGN_BOTTOM
	oPanelG:Align := CONTROL_ALIGN_ALLCLIENT
	
	If SDS->(FieldPos("DS_VALMERC")) > 0	
		olFld := TFolder():New(0,0,{STR0145,STR0163,STR0026,STR0124,STR0125,STR0158},{},oPanelF,,,,.T.,.F.,0,0) //"Dados da Importação"#"Dados da Geração"#"Ocorrência"
	Else
		olFld := TFolder():New(0,0,{STR0026,STR0124,STR0125},{},oPanelF,,,,.T.,.F.,0,0)
	EndIf		
	olFld:Align := CONTROL_ALIGN_ALLCLIENT
	
	// AJUSTA TELA PARA TEMA P10
  	If (Alltrim(GetTheme()) == "TEMAP10") .Or. SetMdiChild()
		_opMoD3lg:nHeight+=025
	EndIf
	
	// Muda Consulta padrao do cmapo DS_FORNEC para tabela de Clientes - SA1
  	IF AllTrim(SDS->DS_TIPO)<>"N"
  		Aadd(aTrocaF3,{"DS_FORNEC", "SA1"} )
  	EndIf 
	
	 // ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 // ³ Monta enchoice e getDados 			  				  ³
	 // ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegToMemory(clTab1,.F.)
	olEnch := Msmget():New(clTab1,&(clTab1)->(Recno()),2,,,,alCpoEnch,,,3,,,,oPanelE,,.T.,,,,,,,,.T.)
	olEnch:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	
	If (nlOpc == 4 .Or. nlOpc == 6)
		DbSelectArea("SDT")
	    SDT->(dbSetOrder(3))
	    If SDT->(dbSeek(xFilial("SDT")+aCposNFe[1]+aCposNFe[2]+aCposNFe[3]+aCposNFe[4]))
	    	DbSelectArea("SB1")
	    	SB1->(dbSetOrder(1))
	    	While SDT->(!EOF()) .AND. (SDT->DT_FORNEC==aCposNFe[1]) .AND. (SDT->DT_LOJA==aCposNFe[2]) .AND. (SDT->DT_DOC==aCposNFe[3]) .AND. (SDT->DT_SERIE==aCposNFe[4])
	    		clDescProd:= Iif(!Empty(SDT->DT_COD),Posicione("SB1",1,(xFilial("SB1")+PadR(SDT->DT_COD,TamSX3("B1_COD")[1])),"B1_DESC"),SDT->DT_DESCFOR)
	    	    aAdd(alItens,{SDT->DT_ITEM , SDT->DT_COD, SDT->DT_PRODFOR ,clDescProd })
	    	    clDescProd:=""
	    		SDT->(dbSkip())
		   	EndDo
	  	EndIf 		
		AADD( aButtons, {"PEDIDO", {|| ProcPCxNFe(aCposNFe[1],aCposNFe[2],aCposNFe[3],aCposNFe[4],nlOpc,lPedDoc := .F.),}, IIF(nlOpc == 4,STR0055,STR0141),IIF(nlOpc == 4,STR0055,STR0141)}) //Pedido de Compra Item#Nota Original
		If nlOpc == 4 .And. SDS->(FieldPos("DS_VALMERC")) > 0
			AADD( aButtons, {"SOLICITA", {|| ProcPCxNFe(aCposNFe[1],aCposNFe[2],aCposNFe[3],aCposNFe[4],nlOpc,lPedDoc := .T.),},STR0153,STR0153}) //Pedido de Doc
		EndIf
	EndIf
	
	If !(Type("aHeader") == "U") .AND. !(Type("aCols") == "U") .AND. ((nPosDesc := GDFieldPos("DT_DESC", aHeader))>0) .AND. ((nPosProd := GDFieldPos("DT_COD", aHeader))>0)
		nLoops := Len( aCols  )
		For nLoop := 1 To nLoops
			cDescProd := Posicione("SB1",1,xFilial("SB1")+aCols[nLoop][nPosProd],"B1_DESC")
			GdFieldPut( "DT_DESC" , cDescProd , nLoop , aHeader , aCols )
		Next nLoop
	EndIf       
	
	 // ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 // ³ Linha adicionada para permitir a digitação do campos NF Origem ³
	 // ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 
	If SDS->DS_TIPO $ "CD"
		aRotina := {{"Visualizar","AxVisual",0,6,0,.F.},{"Visualizar","AxVisual",0,6,0,.F.}}
	EndIf
	olGetDd := MsGetDados():New(0,0,0,0,2,,,"",.T.,aCpos1,,,,,,,,oPanelG)
	olGetDd:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT	
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Monta Rodape         ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If SDS->(FieldPos("DS_VALMERC")) > 0
		// Totais
	 	@(alAdvSz[1]+010),(alAdvSz[2]+5) Say STR0150 Font olFont Pixel Of olFld:aDialogs[1]  //Valor Mercadoria
	 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+050),{|u| If(PCount()>0,alRNfe[11]:=u,alRNfe[11])}, olFld:aDialogs[1] ,60,10,"@E 999,999,999.99",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[11]")
	 	
	 	@(alAdvSz[1]+027),(alAdvSz[2]+5) Say STR0148 Font olFont Pixel Of olFld:aDialogs[1]  //Valor Frete
	 	TGet():New((alAdvSz[1]+25),(alAdvSz[2]+050),{|u| If(PCount()>0,alRNfe[13]:=u,alRNfe[13])}, olFld:aDialogs[1] ,60,10,"@E 999,999,999.99",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[13]")
	 	
	 	@(alAdvSz[1]+044),(alAdvSz[2]+5) Say STR0146 Font olFont Pixel Of olFld:aDialogs[1]  //Valor Descontos
	 	TGet():New((alAdvSz[1]+42),(alAdvSz[2]+050),{|u| If(PCount()>0,alRNfe[15]:=u,alRNfe[15])}, olFld:aDialogs[1] ,60,10,"@E 999,999,999.99",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[15]")
	
	 	@(alAdvSz[1]+010),(alAdvSz[2]+250) Say STR0149 Font olFont Pixel Of olFld:aDialogs[1]  //Valor Seguro
	 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+310),{|u| If(PCount()>0,alRNfe[14]:=u,alRNfe[14])}, olFld:aDialogs[1] ,60,10,"@E 999,999,999.99",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[14]")
	 	
	 	@(alAdvSz[1]+027),(alAdvSz[2]+250) Say STR0147 Font olFont Pixel Of olFld:aDialogs[1]  //Valor Despesas
	 	TGet():New((alAdvSz[1]+25),(alAdvSz[2]+310),{|u| If(PCount()>0,alRNfe[12]:=u,alRNfe[12])}, olFld:aDialogs[1] ,60,10,"@E 999,999,999.99",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[12]") 	
	 	
	 	@(alAdvSz[1]+049),(alAdvSz[2]+250) Say STR0151 Font olFont Pixel Of olFld:aDialogs[1]  //Valor Bruto
	 	TGet():New((alAdvSz[1]+48),(alAdvSz[2]+310),{|u| If(PCount()>0,alRNfe[16]:=u,alRNfe[16])}, olFld:aDialogs[1] ,60,10,"@E 999,999,999.99",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[16]") 	 	 	
	 	
	 	//Dados da DANFE
	 	@(alAdvSz[1]+010),(alAdvSz[2]+5) Say STR0166 Font olFont Pixel Of olFld:aDialogs[2]  //Cod.Transp
	 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+040),{|u| If(PCount()>0,alRNfe[18]:=u,alRNfe[18])}, olFld:aDialogs[2] ,35,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[18]")

	 	//Dados da DANFE
	 	@(alAdvSz[1]+010),(alAdvSz[2]+450) Say STR0180 Font olFont Pixel Of olFld:aDialogs[2]  //Tipo do Frete
	 	Do Case
			Case AllTrim(alRNfe[30]) == "C"
	 			cCombo := STR0181			//"C-CIF"
			Case AllTrim(alRNfe[30]) == "F"	
	 			cCombo := STR0182			//"F-FOB"
	 		Case AllTrim(alRNfe[30]) == "T"	
	 			cCombo := STR0183 			//"F-Por Conta Terceiros"
	 		Case AllTrim(alRNfe[30]) == "S"		 		
	 			cCombo := STR0184		//"S-Sem Frete"
	 	End	Case	 	
		oCombo:= TComboBox():New((alAdvSz[1]+08),(alAdvSz[2]+490),{|u|if(PCount()>0,alRNfe[30]:=u,alRNfe[30])},{cCombo},085,20,olFld:aDialogs[2],,,,,,.T.,,,,,,,,,"alRNfe[30]")
		oCombo:BWHEN := {||.F.}
	 	
	 	@(alAdvSz[1]+25),(alAdvSz[2]+5) Say STR0179 Font olFont Pixel Of olFld:aDialogs[2]  //Placa
	 	TGet():New((alAdvSz[1]+22),(alAdvSz[2]+040),{|u| If(PCount()>0,alRNfe[29]:=u,alRNfe[29])}, olFld:aDialogs[2] ,35,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[29]")
	 		 		 	
	 	@(alAdvSz[1]+41),(alAdvSz[2]+5) Say STR0167 Font olFont Pixel Of olFld:aDialogs[2]  //Peso Liquido
	 	TGet():New((alAdvSz[1]+37),(alAdvSz[2]+040),{|u| If(PCount()>0,alRNfe[20]:=u,alRNfe[20])}, olFld:aDialogs[2] ,50,10,"@E 999,999.9999",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[20]")
	 	
	 	@(alAdvSz[1]+057),(alAdvSz[2]+5) Say STR0168 Font olFont Pixel Of olFld:aDialogs[2]  //Peso Bruto
	 	TGet():New((alAdvSz[1]+53),(alAdvSz[2]+040),{|u| If(PCount()>0,alRNfe[19]:=u,alRNfe[19])}, olFld:aDialogs[2] ,50,10,"@E 999,999.9999",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[19]")
	 	
	 	@(alAdvSz[1]+011),(alAdvSz[2]+200) Say STR0169 Font olFont Pixel Of olFld:aDialogs[2]  //Especie1
	 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+230),{|u| If(PCount()>0,alRNfe[21]:=u,alRNfe[21])}, olFld:aDialogs[2] ,55,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[21]")
	 	
	 	@(alAdvSz[1]+024),(alAdvSz[2]+200) Say STR0170 Font olFont Pixel Of olFld:aDialogs[2]  //Especie2
	 	TGet():New((alAdvSz[1]+22),(alAdvSz[2]+230),{|u| If(PCount()>0,alRNfe[22]:=u,alRNfe[22])}, olFld:aDialogs[2] ,55,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[22]")

	 	@(alAdvSz[1]+038),(alAdvSz[2]+200) Say STR0171 Font olFont Pixel Of olFld:aDialogs[2]  //Especie3
	 	TGet():New((alAdvSz[1]+36),(alAdvSz[2]+230),{|u| If(PCount()>0,alRNfe[23]:=u,alRNfe[23])}, olFld:aDialogs[2] ,55,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[23]")	 	
	 	
	 	@(alAdvSz[1]+052),(alAdvSz[2]+200) Say STR0172 Font olFont Pixel Of olFld:aDialogs[2]  //Especie4
	 	TGet():New((alAdvSz[1]+50),(alAdvSz[2]+230),{|u| If(PCount()>0,alRNfe[24]:=u,alRNfe[24])}, olFld:aDialogs[2] ,55,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[24]")
	 		 	
	 	@(alAdvSz[1]+011),(alAdvSz[2]+300) Say STR0174 Font olFont Pixel Of olFld:aDialogs[2]  //Volume 1
	 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+330),{|u| If(PCount()>0,alRNfe[25]:=u,alRNfe[25])}, olFld:aDialogs[2] ,55,10,"@E 999999",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[25]")
	 	
	 	@(alAdvSz[1]+024),(alAdvSz[2]+300) Say STR0175 Font olFont Pixel Of olFld:aDialogs[2]  //Volume 2
	 	TGet():New((alAdvSz[1]+22),(alAdvSz[2]+330),{|u| If(PCount()>0,alRNfe[26]:=u,alRNfe[26])}, olFld:aDialogs[2] ,55,10,"@E 999999",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[26]")

	 	@(alAdvSz[1]+038),(alAdvSz[2]+300) Say STR0176 Font olFont Pixel Of olFld:aDialogs[2]  //Volume 3
	 	TGet():New((alAdvSz[1]+36),(alAdvSz[2]+330),{|u| If(PCount()>0,alRNfe[27]:=u,alRNfe[27])}, olFld:aDialogs[2] ,55,10,"@E 999999",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[27]")	 	
	 	
	 	@(alAdvSz[1]+052),(alAdvSz[2]+300) Say STR0177 Font olFont Pixel Of olFld:aDialogs[2]  //Volume 4
	 	TGet():New((alAdvSz[1]+50),(alAdvSz[2]+330),{|u| If(PCount()>0,alRNfe[28]:=u,alRNfe[28])}, olFld:aDialogs[2] ,55,10,"@E 999999",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[28]")	 	
	 	
	 	@(alAdvSz[1]+010),(alAdvSz[2]+5) Say STR0159 Font olFont Pixel Of olFld:aDialogs[6]  //Log de Ocorrencia	 	
	 	oTMultiGet := TMultiget():New((alAdvSz[1]+08),(alAdvSz[2]+060),{|u| if(Pcount()>0, alRNfe[17]:=u,alRNfe[17])}, olFld:aDialogs[6],340,55,,,,,,.T.,,,,,,.T.)
 	EndIf
	// Chave NF-e 
 	@(alAdvSz[1]+010),(alAdvSz[2]+5) Say STR0122 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1])
 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[6]:=u,alRNfe[6])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1]),170,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[6]")
 	
	// Status 
 	@(alAdvSz[1]+025),(alAdvSz[2]+5) Say STR0032 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1])
 	TGet():New((alAdvSz[1]+23),(alAdvSz[2]+050),{|u| if(PCount()>0,clGStatus:=u,clGStatus)}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1]),170,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"clGStatus")
 	// Arquivo
 	@(alAdvSz[1]+040),(alAdvSz[2]+5) Say STR0033 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1])
 	TGet():New((alAdvSz[1]+38),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[2]:=u,alRNfe[2])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1]),170,10,"@!",,,,,,,.T.,,,,,,,.T.,,,"alRNfe[2]")
 	// Versao
 	@(alAdvSz[1]+010),(alAdvSz[2]+280) Say STR0123 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1])
 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+310),{|u| if(PCount()>0,alRNfe[7]:=u,alRNfe[7])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[3],olFld:aDialogs[1]),70,10,,,,,,,,.T.,,,,,,,.T.,,,"alRNfe[7]")

 	// Usuario
 	@(alAdvSz[1]+010),(alAdvSz[2]+5) Say STR0034 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[4],olFld:aDialogs[2])
 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[3]:=u,alRNfe[3])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[4],olFld:aDialogs[2]), 100,10,,,,,,,,.T.,,,,,,,.T.,,,"alRNfe[3]")
 	// Data
 	@(alAdvSz[1]+025),(alAdvSz[2]+5) Say STR0035 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[4],olFld:aDialogs[2])
   	TGet():New((alAdvSz[1]+23),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[4]:=u,alRNfe[4])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[4],olFld:aDialogs[2]) ,50,10,,,,,,,,.T.,,,,,,,.T.,,,"alRNfe[4]")
 	// Hora
 	@(alAdvSz[1]+040),(alAdvSz[2]+5) Say STR0036 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[4],olFld:aDialogs[2])
   	TGet():New((alAdvSz[1]+38),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[5]:=u,alRNfe[5])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[4],olFld:aDialogs[2]) ,50,10,,,,,,,,.T.,,,,,,,.T.,,,"alRNfe[5]")
   	
   	// Usuario
 	@(alAdvSz[1]+010),(alAdvSz[2]+5) Say STR0034 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[5],olFld:aDialogs[3])
 	TGet():New((alAdvSz[1]+08),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[8]:=u,alRNfe[8])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[5],olFld:aDialogs[3]) ,100,10,,,,,,,,.T.,,,,,,,.T.,,,"alRNfe[8]")
 	// Data
 	@(alAdvSz[1]+025),(alAdvSz[2]+5) Say STR0035 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[5],olFld:aDialogs[3])
   	TGet():New((alAdvSz[1]+23),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[9]:=u,alRNfe[9])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[5],olFld:aDialogs[3]) ,50,10,,,,,,,,.T.,,,,,,,.T.,,,"alRNfe[9]")
 	// Hora
 	@(alAdvSz[1]+040),(alAdvSz[2]+5) Say STR0036 Font olFont Pixel Of IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[5],olFld:aDialogs[3])
   	TGet():New((alAdvSz[1]+38),(alAdvSz[2]+050),{|u| if(PCount()>0,alRNfe[10]:=u,alRNfe[10])}, IIf(SDS->(FieldPos("DS_VALMERC")) > 0,olFld:aDialogs[5],olFld:aDialogs[3]) ,50,10,,,,,,,,.T.,,,,,,,.T.,,,"alRNfe[10]")

	ACTIVATE MSDIALOG _opMoD3lg ON INIT(EnchoiceBar(_opMoD3lg,{|| (If(nlOpc > 2,lConfirma := IIF(nlOpc == 3,If(SDS->(FieldPos("DS_VALMERC")) > 0, A140IVlNFO(@alRNfe[11]),.T.),.T.),_opMoD3lg),IIF(IIF(SDS->DS_TIPO=="D",A140ITudoOk(),.T.),_opMoD3lg:End(),)) } , {|| IIF(SDS->DS_TIPO=="D",A140IGetAnt(aColsAnt),),_opMoD3lg:End()},,aButtons))
	If lConfirma
		If nlOpc == 4 .Or. nlOpc == 6
			SDT->(dbSetOrder(3))
			For nLoop := 1 To Len(aCols)
				SDT->(dbSeek(xFilial("SDT")+aCposNFe[1]+aCposNFe[2]+aCposNFe[3]+aCposNFe[4]+aCols[nLoop,GDFieldPos("DT_COD")]))
				RecLock("SDT",.F.)
				If nlOpc == 4 
					SDT->DT_PEDIDO := aCols[nLoop,GDFieldPos("DT_PEDIDO")]
					SDT->DT_ITEMPC := aCols[nLoop,GDFieldPos("DT_ITEMPC")]
				ElseIF nlOpc == 6
					SDT->DT_NFORI := aCols[nLoop,GDFieldPos("DT_NFORI")]
					SDT->DT_SERIORI := aCols[nLoop,GDFieldPos("DT_SERIORI")]
					SDT->DT_ITEMORI := aCols[nLoop,GDFieldPos("DT_ITEMORI")]
				EndIf
				SDT->(MsUnLock())
			Next nLoop
		ElseIf !SDS->(FieldPos("DS_VALMERC")) >0 .And. nlOpc == 5
			SDS->(DbSetOrder(2))	
			If SDS->(DbSeek(xFilial("SDS")+SDS->DS_CHAVENF))
				If SDS->DS_STATUS == "P"
					Aviso(STR0019,STR0095,{STR0004})		
				Else
					SDT->(DbSetOrder(1))
					If SDT->(DbSeek(xFilial("SDT")+SDS->(DS_CNPJ+DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)))
						Do While SDT->(!EOF()) .And. SDT->(DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE) == xFilial("SDT")+SDS->(DS_CNPJ+DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)
							RecLock("SDT")
							SDT->(DbDelete())
							SDT->(dbSkip())
						EndDo
					EndIf
					SDS->(FKCommit())
					SDS->(RecLock("SDS"))
					SDS->(DbDelete())
				EndIf
			EndIf
		EndIf
	EndIf

aRotina := aClone(aBackRot)

Return lConfirma .And. nlOpc == 3
     
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |  D1Imp     ³Autor ³ Rodrigo Toledo			   |Data ³ 20/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Carrega Array com os itens da nota fiscal para rotina automatica ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clCodFor = Cod. Fornecedor                                       ³±±  
±±³          | clLoja   = Loja                                                  ³±± 
±±³          | clNota   = Num. NOta                                             ³±±
±±³          | clSerie  = Serie                                                 ³±±     
±±³          | clStatus = Status                                                ³±±     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ alRet = array com os dados para execucao da rotina automatica    ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ ExecTela	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/  
Static Function D1Imp(clCodFor,clLoja,clNota,clSerie)
Local aAreaSDS	 := SDS->(GetArea())
Local aArea		 := GetArea()
Local alItens	 := {} 
Local alRet      := {}   
Local clStatNF	 := ""
Local lPCNFE	 := (SuperGetMv("MV_PCNFE",.F.,.F.) == .T.)
Local cTesPcNf	 := SuperGetMv("MV_TESPCNF",.F.,"")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Busca o tipo da NF 	  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SDS->(dbSetOrder(1))
If SDS->(dbSeek(xFilial("SDS")+clNota+clSerie+clCodFor+clLoja))
	clStatNF := SDS->DS_TIPO
EndIf

SDT->(dbSetOrder(2)	)
SDT->(dbGoTop())
If SDT->(dbSeek(xFilial("SDT")+clCodFor+clLoja+clNota+clSerie))
	While SDT->(!EOF()) .AND. SDT->(DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE) == xFilial("SDT")+clCodFor+clLoja+clNota+clSerie
		alItens:={}
		aAdd(alItens,{"D1_ITEM", SDT->DT_ITEM ,NIL})
		aAdd(alItens,{"D1_COD" ,  SDT->DT_COD ,NIL})
		If clStatNF == "C" .And. SDT->(FieldPos("DT_NFORI")) > 0
			aAdd(alItens,{"D1_VUNIT", SDT->DT_VUNIT, NIL})
			aAdd(alItens,{"D1_TOTAL", SDT->DT_VUNIT	, NIL})
			SA5->(DbSetOrder(1))
			If SA5->(DbSeek(xFilial("SA5")+SDT->DT_FORNEC+SDT->DT_LOJA+SDT->DT_COD)) .And. SA5->(FieldPos("A5_TESCP")) > 0
				If Empty(SA5->A5_TESCP)
					If SDS->(FieldPos("DS_VALMERC")) > 0
						SDS->(RecLock("SDS",.F.))
						Replace SDS->DS_DOCLOG With STR0143 //"Doc. Entrada Compl. Preço! Será necessário cadastrar o Tp.Entr. para nota Compl. Preço na rotina de Produto x Fornecedor."
						Replace SDS->DS_STATUS With 'E'
						SDS->(MsUnlock())
					Else
						Aviso(STR0019,STR0143,{STR0004},2)  //"Doc. Entrada Compl. Preço! Será necessário cadastrar o Tp.Entr. para nota Compl. Preço na rotina de Produto x Fornecedor."
					EndIf
					alRet := {}
					Exit
				Else
					aAdd(alItens,{"D1_TES", SA5->A5_TESCP, NIL})
				EndIf
			EndIf
			If Empty(SDT->DT_NFORI)
				If SDS->(FieldPos("DS_VALMERC")) > 0
					SDS->(RecLock("SDS",.F.))
					Replace SDS->DS_DOCLOG With STR0187 //"Por se tratar de uma Nota Fiscal de Compl. Preço, é obrigatório o vinculo da Nota Fiscal de Origem/Série. Para vincular o documento de origem utilize o botão Vinc. Docto, na sequência acione o botão NF Original na barra superior da tela."
					Replace SDS->DS_STATUS With 'E'
					SDS->(MsUnlock())
				Else
					Aviso(STR0019,STR0187,{STR0004},2)  //"Por se tratar de uma Nota Fiscal de Compl. Preço, é obrigatório o vinculo da Nota Fiscal de Origem/Série. Para vincular o documento de origem utilize o botão Vinc. Docto, na sequência acione o botão NF Original na barra superior da tela."
				EndIf			
				alRet := {}
				Exit			
			EndIf
			If !Empty(SDT->DT_PEDIDO)
				aAdd(alItens,{"D1_PEDIDO", SDT->DT_PEDIDO, NIL})
				aAdd(alItens,{"D1_ITEMPC", SDT->DT_ITEMPC, NIL})
			EndIf
			aAdd(alItens,{"D1_NFORI", 	 SDT->DT_NFORI, 	 NIL})
			aAdd(alItens,{"D1_SERIORI",  SDT->DT_SERIORI, 	 NIL})
			aAdd(alItens,{"D1_ITEMORI",  SDT->DT_ITEMORI, 	 NIL})
			aAdd(alItens,{"D1_VALDESC",  SDT->DT_VALDESC,   NIL})			
			aAdd(alItens,{"D1_VALFRE", 	 SDT->DT_VALFRE,	 NIL})
			aAdd(alItens,{"D1_SEGURO", 	 SDT->DT_SEGURO,  	 NIL})			
			aAdd(alItens,{"D1_DESPESA",	 SDT->DT_DESPESA,  	 NIL})
		ElseIf clStatNF == "O"
			aAdd(alItens,{"D1_QUANT", SDT->DT_QUANT,		 NIL}) 
			aAdd(alItens,{"D1_VUNIT", SDT->DT_VUNIT,		 NIL})
			aAdd(alItens,{"D1_TOTAL", Round(SDT->DT_VUNIT * SDT->DT_QUANT,TamSX3("D1_TOTAL")[2]), NIL})
			SA5->(DbSetOrder(1))
			If SA5->(DbSeek(xFilial("SA5")+SDT->DT_FORNEC+SDT->DT_LOJA+SDT->DT_COD)) .And. SA5->(FieldPos("A5_TESBP")) > 0
				If Empty(SA5->A5_TESBP)
					If SDS->(FieldPos("DS_VALMERC")) > 0
						SDS->(RecLock("SDS",.F.))
						Replace SDS->DS_DOCLOG With STR0096 //"Doc. Entrada Bonificação! Será necessário cadastrar o Tp.Entr. para Bonificação na rotina de Produtos x Forncedores."
						Replace SDS->DS_STATUS With 'E'
						SDS->(MsUnlock())
					Else
						Aviso(STR0019,STR0096,{STR0004},2)  //"Doc. Entrada Bonificação! Será necessário cadastrar o Tp.Entr. para Bonificação na rotina de Produtos x Forncedores."
					EndIf
					alRet := {}
					Exit
				Else
					aAdd(alItens,{"D1_TES", SA5->A5_TESBP,  NIL})
				EndIf
			EndIf
			If !Empty(SDT->DT_PEDIDO)
				aAdd(alItens,{"D1_PEDIDO", SDT->DT_PEDIDO,	 NIL})
				aAdd(alItens,{"D1_ITEMPC", SDT->DT_ITEMPC,	 NIL})
			EndIf
			If SDS->(FieldPos("DS_VALMERC")) > 0
				aAdd(alItens,{"D1_VALDESC", SDT->DT_VALDESC,	 NIL})			
				aAdd(alItens,{"D1_VALFRE", SDT->DT_VALFRE,		 NIL})
				aAdd(alItens,{"D1_SEGURO", SDT->DT_SEGURO,		 NIL})
				aAdd(alItens,{"D1_DESPESA",	 SDT->DT_DESPESA,  	 NIL})
			EndIf
			// Verifica se a TES de bonificação foi informada no caso de MV_PCNFE estar habilitado ou se o pedido de compras está preenchido
			If lPCNFE .And. !(SA5->A5_TESBP $ cTesPcNf) .And. Empty(SDT->DT_PEDIDO)				
				If SDS->(FieldPos("DS_VALMERC")) > 0
					SDS->(RecLock("SDS",.F.))
					Replace SDS->DS_DOCLOG With STR0157 //"Parâmetro MV_PCNFE habilitado! Vincule o Docto de Entrada há um Pedido de Compra.
					Replace SDS->DS_STATUS With 'E'
					SDS->(MsUnlock())
				Else
					Aviso(STR0019,STR0157,{STR0004},2)  //"Parâmetro MV_PCNFE habilitado! Vincule o Docto de Entrada há um Pedido de Compra.
				EndIf
				alRet := {}
				Exit
			EndIf
		Else	
			If !Empty(SDT->DT_PEDIDO)
				aAdd(alItens,{"D1_PEDIDO", SDT->DT_PEDIDO,	 NIL})
				aAdd(alItens,{"D1_ITEMPC", SDT->DT_ITEMPC,	 NIL})
			EndIf
			aAdd(alItens,{"D1_QUANT", SDT->DT_QUANT,		 NIL})
			aAdd(alItens,{"D1_VUNIT", SDT->DT_VUNIT,		 NIL})
			aAdd(alItens,{"D1_TOTAL", Round(SDT->DT_VUNIT * SDT->DT_QUANT,TamSX3("D1_TOTAL")[2]),NIL})
			If SDS->(FieldPos("DS_VALMERC")) > 0
				If clStatNF == "D"	.And. SDT->(FieldPos("DT_NFORI")) > 0 .And. !Empty(SDT->DT_NFORI)
					aAdd(alItens,{"D1_NFORI", SDT->DT_NFORI,	 NIL})
					aAdd(alItens,{"D1_SERIORI", SDT->DT_SERIORI	,NIL})
					aAdd(alItens,{"D1_ITEMORI", SDT->DT_ITEMORI	,NIL})			
				EndIf			
				aAdd(alItens,{"D1_VALDESC", SDT->DT_VALDESC,	 NIL})
				aAdd(alItens,{"D1_VALFRE", SDT->DT_VALFRE,		 NIL})
				aAdd(alItens,{"D1_SEGURO", SDT->DT_SEGURO,		 NIL})
				aAdd(alItens,{"D1_DESPESA",	 SDT->DT_DESPESA,  	 NIL})
			EndIf
		EndIf		
   		aAdd(alRet,alItens)
   		SDT->(dbSkip())	
	EndDo
EndIf

RestArea(aAreaSDS)
RestArea(aArea)
Return alRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | F1Imp   	  ³Autor ³ Demetrio Fontes De Los Rios |Data ³ 30/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Carrega Array com o cabecalho da nota fiscal para rotina automat.³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ clCodFor = Cod. Fornecedor                                       ³±±  
±±³          | clLoja   = Loja                                                  ³±± 
±±³          | clNota   = Num. NOta                                             ³±±
±±³          | clSerie  = Serie                                                 ³±±     
±±³          | clTab    = Tabela de cabecalho - SDS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ alCabec = array com os dados para execucao da rotina automatica  ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ ExecTela	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/  
Static Function F1Imp(clCodFor,clLoja,clNota,clSerie,clTab)
Local alCabec	 := {} 
Local cCondPagto := "" 
Local aAreaSDS 	 := SDS->(GetArea())

dbSelectArea(clTab)
dbSetOrder(1)
&(clTab)->(dbGoTop())    
If dbSeek(xFilial(clTab)+clNota+clSerie+clCodFor+clLoja)   
	aAdd(alCabec,{"F1_FILIAL"      ,SDS->DS_FILIAL         ,Nil})
	aAdd(alCabec,{"F1_TIPO"        ,IIF(SDS->DS_TIPO=="O","N",SDS->DS_TIPO),Nil})
	aAdd(alCabec,{"F1_FORMUL"      ,SDS->DS_FORMUL         ,Nil})
	aAdd(alCabec,{"F1_DOC"         ,SDS->DS_DOC            ,Nil})
	aAdd(alCabec,{"F1_SERIE"       ,SDS->DS_SERIE          ,Nil})
	aAdd(alCabec,{"F1_EMISSAO"     ,SDS->DS_EMISSA		 	,Nil})	
	aAdd(alCabec,{"F1_FORNECE"     ,SDS->DS_FORNEC         ,Nil})
	aAdd(alCabec,{"F1_LOJA"        ,SDS->DS_LOJA           ,Nil})
	aAdd(alCabec,{"F1_ESPECIE"     ,SDS->DS_ESPECI         ,Nil})
	aAdd(alCabec,{"F1_DTDIGIT"     ,SDS->DS_DATAIMP			,Nil})
	aAdd(alCabec,{"F1_EST"         ,SDS->DS_EST				,Nil})
	aAdd(alCabec,{"F1_HORA"        ,SubStr(Time(),1,5)		,Nil})   
	aAdd(alCabec,{"F1_CHVNFE"      ,SDS->DS_CHAVENF			,Nil})
	If SDS->(FieldPos("DS_VALMERC")) > 0 
		aAdd(alCabec,{"F1_VALMERC"     ,SDS->DS_VALMERC		 	,Nil})	
		aAdd(alCabec,{"F1_FRETE"       ,SDS->DS_FRETE          ,Nil})
		aAdd(alCabec,{"F1_DESPESA"     ,SDS->DS_DESPESA		    ,Nil})
		aAdd(alCabec,{"F1_DESCONT"     ,SDS->DS_DESCONT		 	,Nil})
		aAdd(alCabec,{"F1_SEGURO"      ,SDS->DS_SEGURO			,Nil})
		aAdd(alCabec,{"F1_VALBRUT"     ,SDS->(DS_VALMERC-DS_DESCONT+DS_SEGURO+DS_DESPESA+DS_FRETE),Nil})	
	EndIf
	If SDS->(FieldPos("DS_TRANSP")) > 0 .And. !SDS->DS_TIPO $ "CO"
		aAdd(alCabec,{"F1_TRANSP"      ,SDS->DS_TRANSP		 	,Nil})		
		aAdd(alCabec,{"F1_PLACA"       ,SDS->DS_PLACA		 	,Nil})	
		aAdd(alCabec,{"F1_PLIQUI"      ,SDS->DS_PLIQUI		 	,Nil})
		aAdd(alCabec,{"F1_PBRUTO"      ,SDS->DS_PBRUTO		 	,Nil})
		aAdd(alCabec,{"F1_ESPECI1"     ,SDS->DS_ESPECI1	 		,Nil})		
		aAdd(alCabec,{"F1_VOLUME1"     ,SDS->DS_VOLUME1	 		,Nil})
		aAdd(alCabec,{"F1_ESPECI2"     ,SDS->DS_ESPECI2	 		,Nil})
		aAdd(alCabec,{"F1_VOLUME2"     ,SDS->DS_VOLUME2	 		,Nil})
		aAdd(alCabec,{"F1_ESPECI3"     ,SDS->DS_ESPECI3	 		,Nil})
		aAdd(alCabec,{"F1_VOLUME3"     ,SDS->DS_VOLUME3	 		,Nil})
		aAdd(alCabec,{"F1_ESPECI4"     ,SDS->DS_ESPECI4	 		,Nil})
		aAdd(alCabec,{"F1_VOLUME4"     ,SDS->DS_VOLUME4	 		,Nil})
		aAdd(alCabec,{"F1_TPFRETE"     ,SDS->DS_TPFRETE		 	,Nil})
	EndIf
							
	If SDS->(FieldPos("DS_VALMERC")) > 0 .And. SDS->DS_TIPO == "C"
		//-- Ponto de entrada para cutomizacao da condicao de pagamento
		If ExistBlock("A140ICOND")
			cCondPagto := ExecBlock("A140ICOND",.F.,.F.)
			SE4->(DbSetOrder(1))
			If ValType(cCondPagto) # "C" .Or. !SE4->(dbSeek(xFilial("SE4")+cCondPagto))
				cCondPagto := ""
			EndIf			
		Else
			SDT->(dbSetOrder(2))
			If SDT->(dbSeek(xFilial("SF1")+	SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)))
				SF1->(dbSetOrder(1))
				If SF1->(dbSeek(xFilial("SF1")+SDT->(DT_NFORI+DT_SERIORI+DT_FORNEC+DT_LOJA)))
					cCondPagto := AllTrim(SF1->F1_COND)
				EndIf
			EndIf
		EndIf
		aAdd(alCabec,{"F1_COND", cCondPagto, Nil})
	EndIf
EndIf  

If clTab <> "SDS"
	&(clTab)->(dbCloseArea())
EndIf

//-- Flag colab para tratamentos especificos
aAdd(alCabec,{"COLAB","S",NIL})

RestArea(aAreaSDS)
Return alCabec         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpXML_NFeºAutor  ³Demetrio Fontes 	 º Data ³  14/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para leitura de XMLs de NFe no diretorio de downloadº±±
±±º			 ³ e geracao da pre-nota de entrada.						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpXML_NFe(cFile,lJob,aProc,aErros,lNFeTransp,oFullXML,lNfeCompl,cXmlOri,aErroERP,aFilDest)
Local cXML       := ""
Local cError     := ""
Local cWarning   := ""
Local cCGC	     := ""
Local cTipoNF    := ""
Local cTabEmit   := ""
Local cDoc	     := ""
Local cSerie     := ""
Local cCodigo    := ""
Local cLoja	     := ""
Local cNomeFor   := ""
Local cCampo1    := ""
Local cCampo2    := ""
Local cCampo3    := ""
Local cCampo4    := ""
Local cCampo5    := ""
Local cQuery     := ""
Local cTpNfPE 	 := ""
Local cFilSeek	 := ""
Local cLote		 := ""
Local cPedido	 := Space(TamSx3("DT_PEDIDO")[1])
Local cItemPed	 := Space(TamSx3("DT_ITEMPC")[1])
Local cNFECFAP   := SuperGetMV("MV_XMLCFPC",.F.,"")
Local cNFECFBN   := SuperGetMV("MV_XMLCFBN",.F.,"")
Local cNFECFDV   := SuperGetMV("MV_XMLCFDV",.F.,"")
Local cNFECFND   := SuperGetMV("MV_XMLCFND",.F.,"")
Local cNFECFNO   := SuperGetMV("MV_XMLCFNO",.F.,"")
Local cCFOP      :='N'
Local lVldSdt    := SDT->(FieldPos("DT_CFOP")) > 0
Local lA140ICFOP := ExistBlock("A140ICFOP")
Local lA140IVPC	 := .F.
Local lFound     := .F.
Local lProces    := .T.
Local lCFOPEsp   := .T.
Local lDelFile   := .T.
Local lNoFilial  := .F.
Local lMovSolu	 := .F.
Local lSoluConf  := SuperGetMV("MV_XMLSOLU",.F.,.F.)
Local lLote		 := SDT->(FieldPos("DT_LOTE")) > 0 .And. SDT->(FieldPos("DT_DTVALID")) > 0
Local nX		 := 0
Local nY		 := 0
Local nI		:= 0
Local oAuxXML    := NIL
Local oXML	     := NIL
Local aItens     := {}
Local aTotal     := {}
Local aHeadSDS   := {}
Local aItemSDT   := {}
Local lProdFor	 := .F.
Local cProduto	 := ""
Local lMensExib  := .F.
Local nQuant	 := 0
Local nPrecUni	 := 0
Local nVrCalc	 := 0
Local cCNPJTran  := ""
Local cCodTransp := ""
Local cPlacaTran := ""
Local nPesoLiq   := 0
Local nPesoBruto := 0
Local cTipoFrete := ""
Local aQtdVol	 := {} 
Local aEspVol	 := {} 
Local nHandle	 := 0
Local nLength	 := 0
Local nFilImp	 := 0
Local nQtdCNPJ	 := 0
Local nQtdINSC	 := 0
Local cGrpEmpImp := ""
Local cCodFilImp := ""
Local cFciCod	:= ""
Local lFciCod	:= SDT->(FieldPos("DT_FCICOD")) > 0
Local nTamFci := If(lFciCod,(TamSx3("DT_FCICOD")[1]),0)	
Local dValidLote := StoD("")
Local cCodCFOP	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³IMPOSTOS dos itens ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Local nIPIItem := 0
Local nICMItem := 0
Local nISSItem := 0    
Local nPISItem := 0
Local nCOFItem := 0
Local nIMCSTIt := 0

Local nAlIPIItem  := 0
Local nAlICMItem  := 0
Local nAlISSItem  := 0    
Local nAlPISItem  := 0
Local nALCOFItem  := 0
Local nALIMCSTIt  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Variáveis SIGATMS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Local cCGCDes	 	 := ""
Local cQueryDUL	 := ""
Local lIncluiDUL	 := .T.
Local cInsc	 	 	 := ""
Local cInsDes	 	 := ""
Local cMotivo	 	 := ""                                             
Local cSeqEnd	 	 := ""
Local cAliasDUL	 := "" 
Local cChvNfe		 := "" 
Local cDetalhe		 := ""
Local nNumDet		 := 0
Local cPulaLinha	 := CHR(13) + CHR(10)
Local aSm0			 := FWLoadSM0()
Local cStrXML		 := ""
Local aProdutos	 := {}       
Local cUmNfe		 := ''
Local lAchouForn	:= .F.
Local lNewColab   := Findfunction("ColUsaColab") .And. ColUsaColab('6')
Local lTrataImp := ColTratImp()
Local aDirFilial	:= {}
Local a140IDOC	:= {}
Local nQCNPJ	:= 0
Local nQINSC	:= 0
Local a140VPed	:= {}
Local a140PedAux	:= {}
Local nQtdVPed	:= 0
Local nPos140Ped	:= 0
Local l140VPed	:= .F.
Local cNFOriComp	:= ""
Local cSerOriComp	:= ""
Local cItOriComp	:= ""
Local cChvNFComp	:= ""
Local lSemCad		:= .F.
Local lValQtd		:= .T.
Local lSemIE		:= .F.
Local cHrEmis		:= ""

Static lConvAsc	:= FindFunction("ConvAsc")

Private lMsErroAuto := .F.
Default lJob   	  := .T.
Default aProc  	  := {}
Default aErros 	  := {}
Default aErroERP	:= {}
Default lNFeTransp  := .F.
Default oFullXML    := NIL
Default lNfeCompl	:= .F.
Default cXmlOri	    := ""
Default aFilDest	:= {"","","","",""}	// Variavel passada pela funcionalidade de solucao de conflitos COMXCOL

If !lNewColab
	If !File(DIRXML + If(Empty(aFilDest[1]),DIRALER,DIRSOLU) +cFile)
		If !lJob
			Aviso(STR0082,STR0083 +cFile +STR0084,{STR0004},2,"ImpXML_NFe") //"Erro"#"Arquivo "#" inexistente."#"OK"
		EndIf
		lProces := .F.
	Endif
Endif

If lProces
	If lNewColab
		If !Empty(cXMLOri)
			If SubStr(cXMLOri,1,1) != "<"
				nPosPesq := At("<",cXMLOri)
				cXMLOri  := SubStr(cXMLOri,nPosPesq,Len(cXMLOri))	// Remove caracteres estranhos antes da abertura da tag inicial do arquivo
			EndIf
			cXML := DecodeUTF8(cXMLOri)
			
			If Empty(cXML)
				cXML := cXMLOri
			EndIf
			
			If lConvAsc
				cXML := ConvAsc(cXML) //remove acentuação
			EndIf
			
			cXML := A140IRemASC(cXML)	//remove caracteres especiais não aceitos pelo encode
		
			cXML := EncodeUtf8(cXML)
			
			If Empty(cXML)
				cXML := cXMLOri
			EndIf
		EndIf 
	Else
		nHandle := FOpen(DIRXML + If(Empty(aFilDest[1]),DIRALER,DIRSOLU) +cFile)
		nLength := FSeek(nHandle,0,FS_END)
		FSeek(nHandle,0)
		If nHandle > 0
			FRead(nHandle, cXMLOri, nLength)
			FClose(nHandle)
			
			If !Empty(cXMLOri)
				
				If SubStr(cXMLOri,1,1) != "<"
					nPosPesq := At("<",cXMLOri)
					cXMLOri  := SubStr(cXMLOri,nPosPesq,Len(cXMLOri))	// Remove caracteres estranhos antes da abertura da tag inicial do arquivo
				EndIf
				
				cXML := DecodeUTF8(cXMLOri)
				
				If Empty(cXML)
					cXML := cXMLOri
				EndIf
				
				If lConvAsc
					cXML := ConvAsc(cXML) //remove acentuação
				EndIf
				
				cXML := A140IRemASC(cXML)	//remove caracteres especiais não aceitos pelo encode
			
				cXML := EncodeUtf8(cXML)
				
				If Empty(cXML)
					cXML := cXMLOri
				EndIf
			EndIf 
		EndIf
	Endif
		//-- Nao processa conhecimentos de transporte
	If !("</NFE>" $ Upper(cXML))
		lProces 	:= .F.
		lDelFile 	:= .F.
	EndIf
Endif

If lProces
	oFullXML := XmlParser(cXML,"_",@cError,@cWarning)
	//-- Erro na sintaxe do XML
	If Empty(oFullXML) .Or. !Empty(cError)
		If lJob
			aAdd(aErros,{cFile,"COM001 - " + STR0101+cError,STR0102}) //"Erro de sintaxe no arquivo XML: "#"Entre em contato com o emissor do documento e comunique a ocorrência."
		Else
			Aviso(STR0082,cError,{STR0004},2,"ImpXML_NFe") //"Erro"#"OK"
		EndIf			
		aAdd(aErroErp,{cFile,"COM001"})		
		lProces := .F.
	Else			
		oXML    := oFullXML
		oAuxXML := oXML			
		//-- Resgata o no inicial da NF-e
		If	lNfeCompl
			oXML := oFullXML:_INVOIC_NFE_COMPL:_NFE_SEFAZ:_NFE
		Else
			While !lFound
				oAuxXML := XmlChildEx(oAuxXML,"_NFE") 
				If !(lFound := oAuxXML # NIL)
					For nX := 1 To XmlChildCount(oXML)
						oAuxXML  := XmlChildEx(XmlGetchild(oXML,nX),"_NFE")
						lFound := oAuxXML:_InfNfe# Nil
						If lFound
							oXML := oAuxXML
							Exit
						EndIf
					Next nX
				EndIf				
				If lFound 
					oXML := oAuxXML
					Exit
				EndIf
			EndDo			
		EndIf
		
		//Hora emissão da NF-e
		oXMLProtNFe := XmlChildEx(oFullXML:_NFEPROC:_PROTNFE,"_INFPROT")
		If Valtype(XmlChildEx(oXMLProtNFe,"_DHRECBTO")) <> "U"
			cHrEmis := Substr(oXMLProtNFe:_DhRecbto:Text,12)
		Endif
		
		oAuxXml := XmlChildEx(oXml,"_INFNFE")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Emitente				   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If XmlChildEx(oAuxXml:_EMIT,"_CNPJ") # NIL
			cCGC := oAuxXml:_EMIT:_CNPJ:TEXT
		Else
			cCGC := oAuxXml:_EMIT:_CPF:TEXT
		EndIf	
		If XmlChildEx(oAuxXml:_EMIT,"_IE") # NIL
			cInsc := oAuxXml:_EMIT:_IE:TEXT
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Destinatario			   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If XmlChildEx(oAuxXml:_DEST,"_CNPJ") # NIL
			cCGCDes := oAuxXml:_DEST:_CNPJ:TEXT
		ElseIf XmlChildEx(oAuxXml:_DEST,"_CPF") # NIL
			cCGCDes := oAuxXml:_DEST:_CPF:TEXT
		EndIf
		If XmlChildEx(oAuxXml:_DEST,"_IE") # NIL
			cInsDes := oAuxXml:_DEST:_IE:TEXT					
		EndIf
 		If !lNFeTransp
 			If lNewColab 
 				aDirFilial := DirFilial(cFile,cCGCDes,cInsDes,lJob)
 				If !aDirFilial[1]
 					If !aDirFilial[2]
 						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Ponto de entrada para validar se o arquivo deve ser importado    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("A140IIMP")
							If !ExecBlock("A140IIMP",.F.,.F.,{oFullXML})
								lProces  := .F.
							EndIf
						Else	
							If !lJob
								Aviso(STR0082,STR0085,{STR0004},2,"ImpXML_NFe")	//"Erro"#""Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente." "#"OK"
							Else
								aAdd(aErros,{cFile,"COM002 - " + STR0218,STR0219}) // Nao foi localizada nenhuma empresa/filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de inconsistencias.
								aAdd(aErroErp,{cFile,"COM002"})
							EndIf
							lProces:= .F.
						Endif
 					Else
 						lProces  := .F.
 					Endif
				Endif
			Else
				// Verifica se existe mais de uma filial com mesmo CNPJ, neste caso a validação para importação da nota será feita pela inscricao estadual
				For nX := 1 To Len(aSm0)
					If cCGCDes $ aSm0[nX][SM0_CGC]
						nQtdCNPJ++
					EndIf
					If Len(aSM0[1]) > 21 .And. cInsDes $ aSm0[nX][22]
						nQtdINSC++
					EndIf
				Next nX
	
				// Verifica se a nota nao pertence a nenhuma filial, neste caso o XML sera movido para pasta ERR e sera enviado workflow de inconsistencia
				If aScan( aSM0, {|x| x[SM0_CGC] == cCGCDes } ) > 0
					lNoFilial := .F.
				ElseIf Len(aSM0[1]) > 21 .And. aScan( aSM0, {|x| cInsDes $ x[22] } ) > 0
					lNoFilial := .F.
				Else
					lNoFilial := .T.
				EndIf
	
				If lSoluConf .And. Empty(aFilDest[1]) .And. nQtdCNPJ > 1 .And. ( nQtdINSC > 1 .Or. nQtdINSC == 0 )
					aFilDest := A140IConfl(oXML,cCGC,cCGCDes,cNFECFAP,cNFECFBN,cNFECFDV,,,aSM0)
				EndIf
	
		 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ04¿
				//³VARRE O NÓ DO XML PARA OBTER INFORMAÇÕES DO REMETENTE E DESTINATARIO ³ 
				//³E VALIDAR SE A NF SERÁ UTILIZADO NO COMPRAS OU NO TMS				³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ04Ù											
				// Verifica a filial correta para importacao da nota primeiro pelo CNPJ, depois pela incricao estadual e em ultimo caso com ponto de entrada
				If (nFilImp := (ASCan(aSm0,{|x| x[SM0_CGC] == cCGCDes }))) > 0 .And. nQtdCNPJ == 1	// Identifica CNPJ no array de filiais # Se houver mais de uma filial com mesmo CNPJ, a validação será feita pela inscricao estadual
					cGrpEmpImp := AllTrim(aSm0[nFilImp][SM0_GRPEMP])				// Identifica grupo correto para importacao da nota
					cCodFilImp := AllTrim(aSm0[nFilImp][SM0_CODFIL])				// Identifica filial correta para importacao da nota
					If cGrpEmpImp != AllTrim(SM0->M0_CODIGO) .Or.;					// Se a filial que esta sendo processada nao for a correta, nao importa a nota
					   cCodFilImp != AllTrim(SM0->M0_CODFIL)
							//Nao processa XML de outra empresa/filial
							If !lJob
								Aviso(STR0082,STR0085,{STR0004},2,"ImpXML_NFe")	//"Erro"#""Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente." "#"OK"
							Else
								lDelFile := .F.
							EndIf
							lProces := .F.
					EndIf
				ElseIf (!(AllTrim(SM0->M0_INSC) $ cInsDes) .And. !(cInsDes $ AllTrim(SM0->M0_INSC))) .Or. nQtdINSC > 1 .Or. nQtdINSC == 0	// Se nao encontrou o CNPJ da nota no SIGAMAT ou houver mais de uma filial com mesmo CNPJ, faz a verificacao pela Incricao Estadual
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Ponto de entrada para validar se o arquivo deve ser importado   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("A140IIMP")
							If !ExecBlock("A140IIMP",.F.,.F.,{oFullXML})
								lProces  := .F.
								lDelFile := .F.
							EndIf
						ElseIf Empty(aFilDest[1])
							//Nao processa XML de outra empresa/filial
							If !lJob
								Aviso(STR0082,STR0085,{STR0004},2,"ImpXML_NFe") //"Erro"#""Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente." "#"OK"
							Else
								lDelFile := .F.
							EndIf
							lProces := .F.
							If lNoFilial
								aAdd(aErros,{cFile,STR0218,STR0219}) // Nao foi localizada nenhuma empresa/filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de inconsistencias.
								lDelFile := .T.
							EndIf
							If lSoluConf .And. nQtdCNPJ > 1 .And. ( nQtdINSC > 1 .Or. nQtdINSC == 0 )
								aAdd(aErros,{cFile,STR0220,STR0221}) // Foi encontrada mais de uma filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de solucao de conflitos.
								lMovSolu := .T.
							EndIf
						EndIf
				EndIf
			Endif
 		ElseIf AliasIndic("DEV")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¤[¿
			//³IMPORTACAO VIA TMS	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¤[Ù
			//Se nao existe a tag TRANSPORTA nao fara a importacao e nao movera o arquivo
			If XmlChildEx(oAuxXml:_TRANSP,"_TRANSPORTA") # NIL 
				If XmlChildEx(oAuxXml:_TRANSP:_Transporta,"_CNPJ") # NIL
					cCGCTransp := oAuxXml:_TRANSP:_Transporta:_CNPJ:TEXT
				ElseIf XmlChildEx(oAuxXml:_TRANSP:_Transporta,"_CPF") # NIL
					cCGCTransp := oAuxXml:_TRANSP:_Transporta:_CPF:TEXT					
				EndIf 	                                      
				//Se o Cnpj do Transportor no XML for diferente da filial atual varremos o SM0 para saber de 
				If AllTrim(SM0->M0_CGC) <> AllTrim(cCGCTransp)
					If (nFilImp := (ASCan(aSm0,{|x| x[SM0_CGC] == cCGCTransp })) )>0
						If cEmpAnt == aSm0[nFilImp,SM0_GRPEMP]						
							cFilAnt := 	aSm0[nFilImp,SM0_CODFIL]
						Else
							lProces := lDelFile	:= .F.
						EndIf	   						                  
					Else
						lProces := lDelFile	:= .F.
					EndIf
				EndIf					
			Else
				lProces := lDelFile := .F.				
			EndIf
		Else
			lProces := lDelFile := .F.									
		EndIf
	EndIf
EndIf

If lProces
	//-- Se tag _InfNfe:_Det valida
	//-- Extrai CGC do fornecedor/cliente
	aItens := IIF(ValType(oXML:_InfNfe:_Det) == "O",{oXML:_InfNfe:_Det},oXML:_InfNfe:_Det)			
	If AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "1"
		cTipoNF := "N"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a NF eh compl. de preco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VPROD:Text) == 0  .And.;
			(Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VICMS:Text) > 0 .Or.;
			 Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VIPI:Text)  > 0 .Or.;
			 Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VST:Text)   > 0)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Move arquivo XML de Compl. de Preco ICMS/IPI  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aErros,{cFile,"COM003 - " + STR0199,STR0200}) //"Documento complemento de preço icms/ipi não é tratado pelo TOTVS Colaboração.#""Gere o documento complementeo de preço icms/ipi de forma manual através da rotina documento de entrada."
			aAdd(aErroErp,{cFile,"COM003"})
			lProces	:= .F.
		EndIf
		
		If lA140ICFOP		// Ponto de entrada para identificar o tipo da nota através do CFOP quando não for possível identificar através dos parâmetros MV_XMLCFPC/MV_XMLCFBN/MV_XMLCFDV
			cTpNfPE := ExecBlock("A140ICFOP",.F.,.F.,{oXML})
			If ValType(cTpNfPE) == "C" .And. cTpNfPE $ "O#B#D"
				cTipoNF := cTpNfPE
			EndIf
		Else
			//-- Valida o tipo da nf
			For nX := 1 To Len(aItens)
				If aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFAP
					cTipoNF := "O"
				ElseIf aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFBN
					cTipoNF := "B"
				ElseIf aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFDV
					cTipoNF := "D"
				EndIf
				If cTipoNF <> "N"
					Exit
				EndIf
			Next nX
		EndIf
	ElseIf AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "2" .And. SDS->(FieldPos("DS_VALMERC")) > 0
		cTipoNF := "C"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a NF eh compl. de preco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		 If Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VPROD:Text) == 0  .And.;
			(Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VICMS:Text) > 0 .Or.;
			 Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VIPI:Text)  > 0 .Or.;
			 Val(oXML:_InfNFe:_TOTAL:_ICMSTOT:_VST:Text)   > 0)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Move arquivo XML de Compl. de Preco ICMS/IPI  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aErros,{cFile,"COM003 - " + STR0199,STR0200}) //"Documento complemento de preço icms/ipi não é tratado pelo TOTVS Colaboração.#""Gere o documento complementeo de preço icms/ipi de forma manual através da rotina documento de entrada."
			aAdd(aErroErp,{cFile,"COM003"})
			lProces	:= .F.
		 EndIf
	ElseIf AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "3"
		aAdd(aErros,{cFile,"COM004 - " + STR0201,STR0202}) //"Tipo NF-e de ajustes não será tratado pelo TOTVS Colaboração."#"Gere o documento de ajustes de forma manual através da rotina documento de entrada."
		aAdd(aErroErp,{cFile,"COM004"})
		lProces	:= .F.
	ElseIf AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "4"
		If lA140ICFOP		// Ponto de entrada para identificar o tipo da nota através do CFOP quando não for possível identificar através dos parâmetros MV_XMLCFPC/MV_XMLCFBN/MV_XMLCFDV
			cTpNfPE := ExecBlock("A140ICFOP",.F.,.F.,{oXML})
			If ValType(cTpNfPE) == "C" .And. cTpNfPE $ "N#B#D"
				cTipoNF := cTpNfPE
			EndIf
		Else
			For nX := 1 To Len(aItens)
				
				If aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFNO // Tratamento para modificar o tipo da nota para N = Normal, quando TAG FINNFE = 4.
					
					cTipoNF := "N"
					
					Exit
					
				ElseIf aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFBN
					
					cTipoNF := "B"
					
					Exit
					
				EndIf
				
			Next nX
			
			If Empty(cTipoNF)
				cTipoNF := "D"
			Endif
		Endif
	EndIf

	//-- Verifica se este ID ja foi processado	
	If !lNFeTransp
		DbSelectArea("SDS")
		SDS->(DbSetOrder(2))
		cFilSeek := A140IFSeek("SDS",aFilDest)
		lFound := SDS->(DbSeek(cFilSeek+Right(AllTrim(oXML:_InfNfe:_Id:Text),44)))//Filial + Chave de acesso
	Else
		DbSelectArea("DEV")
		DEV->(DbSetOrder(1))
		lFound := DEV->(DbSeek(xFilial("DEV")+Right(AllTrim(oXML:_InfNfe:_Id:Text),44))) .And. DEV->DEV_STATUS == '1'//Filial + Chave de acesso
	EndIf
	If lFound
		If lJob .And. !lNFeTransp
			cFilSeek := A140IFSeek("SA2",aFilDest)
			aAdd(aErros,{cFile,"COM005 - " + STR0105 +SDS->(DS_DOC+"/"+DS_SERIE); //"ID de NF-e já registrado na NF "
			+STR0106 +Posicione("SA2",1,cFilSeek+SDS->(DS_FORNEC+DS_LOJA),"A2_NOME"); //" do fornecedor "
			+" (" +SDS->(DS_FORNEC +"/" +DS_LOJA)+ ").",STR0107}) //"Exclua o documento registrado na ocorrência."
			aAdd(aErroErp,{cFile,"COM005"})
		ElseIf lJob                                                
			cChvNfe	:= Right(AllTrim(oAuxXml:_ID:TEXT),44)
			cMotivo  := STR0105//--"ID de NF-e já registrado na NF "
			nNumDet  += 1
			cDetalhe += Str(nNumDet,1)+("º " + STR0105 +DEV->(DEV_DOC+"/"+DEV_SERIE) +". CNPJ :" + " (" +DEV->DEV_CGCREM+ ")." )+ cPulaLinha //--"Erro: "//--"O Cliente Emitente não está cadastrado.//-- Favor cadastrá-lo!"
			aAdd(aErros,{cFile,"COM006 - " + STR0105 +DEV->(DEV_DOC+"/"+DEV_SERIE); //"ID de NF-e já registrado na NF "
			+" o CNPJ :" + " (" +DEV->DEV_CGCREM+ ").",STR0107})//"Do Cliente # //"Exclua o documento registrado na ocorrência."			
			aAdd(aErroErp,{cFile,"COM006"})
		Else
			Aviso(STR0082,STR0086 +SDS->(DS_DOC+"/"+DS_SERIE);
			+ STR0087 +SDS->(DS_FORNEC+"/"+DS_LOJA) +".",{STR0004},2,"ImpXML_NFe")
			lMensExib := .T.
		EndIf
		lProces	:= .F.
	EndIf	
	
	cDoc     := StrZero(Val(AllTrim(oXML:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
	cSerie   := PadR(oXML:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])
	
	If !lNFeTransp .And. lProces
		//-- Se tag CGC valida
		//-- Busca fornecedor/cliente na base
		lAchouForn :=.F.
		cTabEmit := If (Empty(cTabEmit),If(cTipoNF $ "DB","SA1","SA2"),cTabEmit)
		(cTabEmit)->(dbSetOrder(3)) 	
		cFilSeek := A140IFSeek(cTabEmit,aFilDest)

		If (cTabEmit)->(dbSeek(cFilSeek+cCGC))
			While !(cTabEmit)->(EOF()) .And. cCGC $ A140ICAES((cTabEmit)->&(Substr(cTabEmit,2,2)+"_CGC"))
				If (cTabEmit)->&(Substr(cTabEmit,2,2)+"_MSBLQL") <> "1" .And. (A140INSC(cInsc,(cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR")) .Or. Empty(A140ICAES(Alltrim((cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR")))) .Or. "ISENT" $ A140ICAES(Alltrim((cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR"))))
					If A140INSC(cInsc,(cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR"))
						cCodigo 	:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_COD")
						cLoja   	:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_LOJA")
						cNomeFor 	:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_NOME")
						nQCNPJ++
						nQINSC++
						lAchouForn := .T.
					ElseIf Empty(A140ICAES(Alltrim((cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR")))) .And. nQINSC = 0
						cCodigo	:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_COD")
						cLoja		:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_LOJA")
						cNomeFor 	:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_NOME")
						nQCNPJ++
						lAchouForn := .T.
					ElseIf 'ISENT' $ A140ICAES(Alltrim((cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR"))) .And. nQINSC = 0
						cCodigo	:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_COD")
						cLoja		:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_LOJA")
						cNomeFor 	:= (cTabEmit)->&(Substr(cTabEmit,2,2)+"_NOME")
						nQCNPJ++
						lAchouForn := .T.
					ElseIf Empty(A140ICAES(Alltrim((cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR")))) .And. nQINSC <> 0 
						nQCNPJ++
						lAchouForn := .T.
					EndIf
				//Achou CNPJ mas IE esta cadastrado errado
				Elseif (cTabEmit)->&(Substr(cTabEmit,2,2)+"_MSBLQL") <> "1" .And. !Empty(A140ICAES(Alltrim((cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR")))) .And. !A140INSC(cInsc,(cTabEmit)->&(Substr(cTabEmit,2,2)+"_INSCR"))
					lAchouForn := .T.
					lSemIE := .T.
				EndIf
				(cTabEmit)->(dbSkip())
			EndDo
		
			//Ponto de Entrada para informar o fornecedor/cliente correto, 
			//caso não seja possível identificar o fornecedor/cliente através do CNPJ e Inscrição Estadual.	
			If nQCNPJ > 1 .And. nQINSC <> 1 .And. ExistBlock("A140IFOR")
				aFornec := ExecBlock("A140IFOR",.F.,.F.,{cTabEmit, cCGC, cInsc, oXML})
				If ValType(aFornec) == "A" .And. Len(aFornec) >= 3
					cCodigo := aFornec[1]
					cLoja	 := aFornec[2]
					cNomeFor:= aFornec[3]
					(cTabEmit)->(dbSetOrder(1))
					If (cTabEmit)->(dbSeek(cFilSeek+cCodigo+cLoja)) .And. cCGC $ A140ICAES((cTabEmit)->&(Substr(cTabEmit,2,2)+"_CGC"))
						nQCNPJ := 1
						nQINSC := 1
						lAchouForn := .T.
					EndIf
				endIf
			EndIf
		Else
			lSemCad := .T.
		EndIf	
		
		If nQCNPJ > 1 .And. nQINSC <> 1 //CNPJ duplicado
			If lJob
				aAdd(aErros,{cFile,"COM028 - " + STR0227 + Transform(cCGC,"@R 99.999.999/9999-99") + STR0228, STR0229})
			ElseIf !lMensExib
				Aviso(STR0082,STR0227 + Transform(cCGC,"@R 99.999.999/9999-99") + STR0228 ,{STR0004},2,"ImpXML_NFe")
				lMensExib := .T.				
			EndIf
			aAdd(aErroErp,{cFile,"COM028"})
			lProces := .F.
		Elseif lSemCad .Or. (lAchouForn .And. lSemIE) //CPNJ inexistente ou encontrou CNPJ mas não encontrou com a IE correta.
			If lJob
				If lSemCad
					aAdd(aErros,{cFile,"COM007 - " + IIF(cTipoNF $ "DB", STR0041 +oXML:_INFNFE:_EMIT:_XNOME:Text, STR0040 +oXML:_INFNFE:_EMIT:_XNOME:Text) +" [" + Transform(cCGC,"@R 99.999.999/9999-99") +"] "+ STR0109, IIF(cTipoNF $ "DB",STR0136,STR0110)}) //"Fonecedor/Cliente"#"inexistente na base."#"Gere cadastro para este fornecedor/cliente."
				ElseIf lSemIE
					aAdd(aErros,{cFile,"COM033 - " + IIF(cTipoNF $ "DB", STR0237 + STR0041 + oXML:_INFNFE:_EMIT:_XNOME:Text, STR0237 + STR0040 + oXML:_INFNFE:_EMIT:_XNOME:Text) +" [" + Transform(cCGC,"@R 99.999.999/9999-99") +"] "+ STR0238, STR0239 + IIF(cTipoNF $ "DB",STR0041,STR0040)}) //"Inscrição Estadual do Fornecedor/Cliente não identificada. Verifique o cadastro do Fornecedor/Cliente."
				EndIf
			ElseIf !lMensExib
				If lSemCad
					Aviso(STR0082,If(cTipoNF $ "DB",STR0041,STR0040) + STR0090 + Transform(cCGC,"@R 99.999.999/9999-99") +STR0091,{STR0004},2,"ImpXML_NFe")
				ElseIf lSemIE
					Aviso(STR0082,STR0237 + If(cTipoNF $ "DB",STR0041,STR0040) + STR0090 + Transform(cCGC,"@R 99.999.999/9999-99") +STR0238,{STR0004},2,"ImpXML_NFe")
				EndIf
				lMensExib := .T.				
			EndIf
			If lSemCad
				aAdd(aErroErp,{cFile,"COM007"})
			ElseIf lSemIE
				aAdd(aErroErp,{cFile,"COM033"})
			EndIf
			lProces := .F.
		ElseIf !lAchouForn .And. !lSemCad //Fornecedor bloqueado
			If lJob
				aAdd(aErros,{cFile,"COM030 - " + IIF(cTipoNF $ "DB", STR0233 +oXML:_INFNFE:_EMIT:_XNOME:Text, STR0232 +oXML:_INFNFE:_EMIT:_XNOME:Text) +" [" + Transform(cCGC,"@R 99.999.999/9999-99") +"] "+ STR0234, IIF(cTipoNF $ "DB",STR0236,STR0235)}) //"Cliente"#"Fornecedor"#"bloqueado na base."#"Faça o desbloqueio do cadastro deste cliente."#"Faça o desbloqueio do cadastro deste fornecedor."
			ElseIf !lMensExib
				Aviso(STR0082,If(cTipoNF $ "DB",STR0233,STR0232) + STR0090 + Transform(cCGC,"@R 99.999.999/9999-99") +STR0234,{STR0004},2,"ImpXML_NFe")
				lMensExib := .T.				
			EndIf
			aAdd(aErroErp,{cFile,"COM030"})
			lProces := .F.
		EndIf
		
	ElseIf lProces
		cChvNfe	:= Right(AllTrim(oAuxXml:_ID:TEXT),44)
		SA1->(dbSetOrder(3))             			
		//--Verifica se o Emitente está cadastrado como Cliente caso não esteja a importação não ocorrerá
		If !SA1->(dbSeek(xFilial('SA1')+AllTrim(cCGC)))		
			cMotivo := IIf(Empty(cMotivo), STR0188, STR0210)//--"Cliente Emitente"//--Ocorreram erros na Importacao do XML.
			nNumDet  += 1
			cDetalhe += Str(nNumDet,1)+("º " + STR0189 + STR0190 + STR0191) + cPulaLinha //--"Erro: "//--"O Cliente Emitente não está cadastrado.//-- Favor cadastrá-lo!"
			aAdd(aErros,{cFile,"COM008 - " + STR0190+ ": " + oXML:_INFNFE:_EMIT:_XNOME:Text +" [" + Transform(cCGC,"@R 99.999.999/9999-99") +"] ", STR0192})  //--"O Cliente Emitente não está cadastrado: " //--"Inclua-o Emitente manualmente."
			aAdd(aErroErp,{cFile,"COM008"})
			lProces := .F.
		Else		
			cCodigo 	:= ("SA1")->&(Substr("SA1",2,2)+"_COD")
			cLoja   	:= ("SA1")->&(Substr("SA1",2,2)+"_LOJA")
			cNomeFor := ("SA1")->&(Substr("SA1",2,2)+"_NOME")	
	   EndIf	   	   	   
   		//--Verifica se o Destinatário está cadastrado como Cliente caso não esteja cadastraremos
		If !SA1->(dbSeek(xFilial('SA1')+AllTrim(cCGCDes)))
			If !(TMSAE80Inc(oAuxXml,1,,,@cMotivo,@nNumDet,@cDetalhe))	//Inclui o Cliente - Destinatario
				aAdd(aErros,{cFile,"COM009 - " + STR0193,STR0192}) //"Não foi possível incluir o destinatário." //"#"Inclua-o  manualmente."
				aAdd(aErroErp,{cFile,"COM009"})
				lProces := .F.
			EndIf
		EndIf		
		//Se existir TAG ENTREGA
		If XmlChildEx(oAuxXml,"_ENTREGA") # NIL
			DUL->(dbSetOrder(2))
			SA1->(dbSeek(xFilial('SA1')+AllTrim(cCGC)))
			If !(DUL->(dbSeek(xFilial("DUL")+SA1->(A1_COD+A1_LOJA))))
				If !(TMSAE80Inc(oAuxXml,2,,,@cMotivo,@nNumDet,@cDetalhe))
					aAdd(aErros,{cFile,"COM010 - " + STR0194,STR0192}) //"Não foi possível incluir o local de entrega"#//"Inclua-o  manualmente."
					aAdd(aErroErp,{cFile,"COM010"})
					lProces := .F.					
				EndIf
			Else
				//SE EXISTIR DUL VERIFICAREMOS SE O ENDERECO ESTA ATUALIZADO
				cAliasDUL := GetNextAlias()
				cQueryDUL := "SELECT DUL_END,DUL_BAIRRO, DUL_MUN, DUL_EST, DUL_SEQEND "
				cQueryDUL += " FROM " + RetSqlName("DUL")+ " DUL "
				cQueryDUL += " WHERE "
				cQueryDUL += " DUL_FILIAL = '"+xFilial("DUL")+"' AND "
				cQueryDUL += " DUL_CODCLI = '"+SA1->A1_COD+"' AND "
				cQueryDUL += " DUL_LOJCLI = '"+SA1->A1_LOJA+"' AND "
				cQueryDUL += " DUL.D_E_L_E_T_ = ' ' "
				
				cQueryDUL := ChangeQuery(cQueryDUL)
				DbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryDUL),cAliasDUL, .T., .T.)

				(cAliasDUL)->(DbGoTop())
				While (cAliasDUL)->(!Eof()) // (01)//While !cAliasDUL->(EOF())
					If AllTrim(oAuxXml:_ENTREGA:_XLGR:TEXT) $ AllTrim((cAliasDUL)->DUL_END)
						lIncluiDUL := .F.
						Exit
					EndIf
					(cAliasDUL)->(dbSkip())
				End
				//CASO O ENDEREÇO NÃO ESTEJA ATUALIZADO CRIAREMOS UM NOVO DUL
				If lIncluiDUL
					If !(TMSAE80Inc(oAuxXml,2,,,@cMotivo,@nNumDet,@cDetalhe,@cSeqEnd))
						aAdd(aErros,{cFile,"COM011 - " + STR0195,STR0196}) //"Não foi possível atualizar o local de entrega"#"Atualize-o manualmente."
						aAdd(aErroErp,{cFile,"COM011"})
						lProces := .F.
					EndIf
				Else
					cSeqEnd := 	(cAliasDUL)->DUL_SEQEND
				EndIf
				(cAliasDUL)->(dbCloseArea())
			EndIf
		EndIf	
	EndIf
	/* ----------------------------------------------------------------------
	SE FOR PARA O EDI TEREMOS QUE AMARRAR COM O CLIENTE  OU COM EMBARCADOR
	------------------------------------------------------------------------*/
	If cTipoNF $ "DB" .Or. lNFeTransp
		cCampo1 := "A7_PRODUTO"
		cCampo2 := "A7_FILIAL"
		cCampo3 := "A7_CLIENTE"
		cCampo4 := "A7_LOJA"
		cCampo5 := "A7_CODCLI"
		If lNFeTransp
			cCampo6 := "DE7_CODPRO"
			cCampo7 := "DE7_FILIAL"
			cCampo8 := "DE7_CODCLI"
			cCampo9 := "DE7_LOJCLI"
			cCampo10:= "DE7_PRDEMB"
		EndIf				
	Else                                        
		//-- Processa cabeçalho e itens
		cCampo1 := "A5_PRODUTO"
		cCampo2 := "A5_FILIAL"
		cCampo3 := "A5_FORNECE"
		cCampo4 := "A5_LOJA"
		cCampo5 := "A5_CODPRF"
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o tipo do frete ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Do Case 
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "0"
			cTipoFrete := "C"
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "1"
			cTipoFrete := "F"
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "2"
			cTipoFrete := "T"			
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "3"
			cTipoFrete := "S"
	End Case
	
	// Verifica existência de documento com mesma numeração.
	If lProces	
		
		If ExistBlock("A140IDOC") //Manipula numero e serie do documento
			aA140IDOC := ExecBlock("A140IDOC",.F.,.F.,{cDoc, cSerie, cCodigo, cLoja})
			If ValType(aA140IDOC) == 'A' .And. Len(aA140IDOC) >= 2
				cDoc   := aA140IDOC[1]
				cSerie	:= aA140IDOC[2]
			EndIf
		EndIf
		
		dbSelectArea("SDS")
		dbSetorder(1)
		If msSeek(xFilial("SDS")+cDoc+cSerie+cCodigo+cLoja)
			If lJob
				aAdd(aErros,{cFile,"COM025 - " + STR0223+" "+cDoc+", "+STR0224+" "+cSerie+" , "+STR0225,STR0226}) //Documento cdoc, serie cSerie, já cadastrado. verifique se o documento já foi importado para o ERP. 
			Else
				Aviso(STR0001,STR0223+" "+cDoc+", "+STR0224+""+cSerie+" , "+STR0225+" "+STR0226,2,"ImpXML_CTe")
			EndIf
			aAdd(aErroErp,{cFile,"COM025"})
			lProces := .F.
		EndIf
	EndIF	
		
	
	If !lNFeTransp .And. lProces
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os Dados da DANFE ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCNPJTran  := ""
		cCodTransp := ""
		cPlacaTran := ""
		nVolume    := 0
		cEspecie   := ""
		nPesoLiq   := 0
		nPesoBruto := 0
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara o Array aEspVol para gravar os campos Vol/Esp ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aEspVol,{"DS_ESPECI1",""})
		aAdd(aEspVol,{"DS_ESPECI2",""})
		aAdd(aEspVol,{"DS_ESPECI3",""})
		aAdd(aEspVol,{"DS_ESPECI4",""})
		aAdd(aEspVol,{"DS_VOLUME1",0})
		aAdd(aEspVol,{"DS_VOLUME2",0})
		aAdd(aEspVol,{"DS_VOLUME3",0})
		aAdd(aEspVol,{"DS_VOLUME4",0})				
		If ValType(XmlChildEx(oXML:_InfNFe,"_TRANSP")) == "O" 			
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_TRANSPORTA")) == "O"
				If ValType(XmlChildEx(oXML:_InfNFe:_Transp:_Transporta,"_CPF")) == "O"
					cCNPJTran := oXML:_InfNfe:_Transp:_Transporta:_CPF:Text	
				ElseIf ValType(XmlChildEx(oXML:_InfNFe:_Transp:_Transporta,"_CNPJ")) == "O"
					cCNPJTran := oXML:_InfNfe:_Transp:_Transporta:_CNPJ:Text
				EndIf
				SA4->(dbSetOrder(3))
				cFilSeek := A140IFSeek("SA4",aFilDest)
				If SA4->(dbSeek(cFilSeek+cCNPJTran))
					cCodTransp := SA4->A4_COD
				EndIf
			EndIf
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_VEICTRANSP")) == "O"
				If ValType(XmlChildEx(oXML:_InfNFe:_Transp:_VeicTransp,"_PLACA")) == "O"
					cPlacaTran := oXML:_InfNFe:_Transp:_VeicTransp:_Placa:Text
				EndIf
			EndIf
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_VOL")) == "O"
				aQtdVol := {oXML:_InfNfe:_Transp:_Vol}
			ElseIf ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_VOL")) == "A"
				aQtdVol := oXML:_InfNfe:_Transp:_Vol
			EndIf
			For nX := 1 To Len(aQtdVol)
				If ValType(XmlChildEx(aQtdVol[nX],"_PESOB")) == "O"
					nPesoBruto += Val(aQtdVol[nX]:_PESOB:TEXT)
				EndIf
				If ValType(XmlChildEx(aQtdVol[nX],"_PESOL")) == "O"
					nPesoLiq += Val(aQtdVol[nX]:_PESOL:TEXT)
				EndIf
				If nX <= 4
					If ValType(XmlChildEx(aQtdVol[nX],"_ESP")) == "O"
						aEspVol[nX][2] := aQtdVol[nX]:_Esp:TEXT
					EndIf
					If ValType(XmlChildEx(aQtdVol[nX],"_QVOL")) == "O"
						aEspVol[nX+4][2] := Val(aQtdVol[nX]:_QVol:TEXT)
					EndIf
				EndIf
			Next nX
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida tag da data de emissao      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ValType(XmlChildEx(oXML:_InfNfe:_Ide,"_DEMI")) == "O"
			dEmis := StoD(StrTran(AllTrim(oXML:_InfNfe:_Ide:_DEmi:Text),"-",""))
		ElseIf ValType(XmlChildEx(oXML:_InfNfe:_Ide,"_DHEMI")) == "O"
			dEmis := StoD(StrTran(Substr((oXML:_InfNfe:_Ide:_DhEmi:Text),1,10),"-",""))
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os Dados do Cabecalho - SDS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFilSeek := A140IFSeek("SDS",aFilDest)
		DbSelectArea("SDS")
		 AADD(aHeadSDS,{{"DS_FILIAL"	,cFilSeek																		     	},; //Filial
						    {"DS_CNPJ"		,cCGC																				},; //CGC
						    {"DS_DOC"		,cDoc 																				},; //Numero do Documento
						    {"DS_SERIE"		,cSerie 																			},; //Serie
						    {"DS_FORNEC"	,cCodigo																			},; //Fornecedor
						    {"DS_LOJA"		,cLoja 																				},; //Loja do Fornecedor
						    {"DS_NOMEFOR"	,cNomeFor																			},; //Nome do Fornecedor
						    {"DS_EMISSA"	,dEmis																				},; //Data de Emissão
						    {"DS_EST"		,oXML:_INFNFE:_EMIT:_ENDEREMIT:_UF:TEXT												},; //Estado de emissao da NF
						    {"DS_TIPO"		,cTipoNF													 						},; //Tipo da Nota
						    {"DS_FORMUL"	,"N" 																		 		},; //Formulario proprio
						    {"DS_ESPECI"	,"SPED"																		  		},; //Especie
						    {"DS_ARQUIVO"	,AllTrim(cFile)																   		},; //Arquivo importado
						    {"DS_STATUS"	,If(cTipoNF <> "N",cTipoNF," ")														},; //Status
						    {"DS_CHAVENF"	,Right(AllTrim(oXML:_InfNfe:_Id:Text),44)											},; //Chave de Acesso da NF
						    {"DS_VERSAO"	,oXML:_InfNfe:_versao:text 															},; //Versão
						    {"DS_USERIMP"	,IIf(!lJob,cUserName,STR0137)														},; //Usuario na importacao
						    {"DS_DATAIMP"	,dDataBase																			},; //Data importacao do XML
						    {"DS_HORAIMP"	,SubStr(Time(),1,5)																	},; //Hora importacao XML
						    {"DS_FRETE"		,Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vFrete:TEXT)									},; //Valor Frete
						    {"DS_SEGURO"	,Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vSeg:TEXT)										},; //Valor Seguro
						    {"DS_DESPESA"	,Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vOutro:TEXT)									},; //Valor Desconto
						    {"DS_DESCONTO"	,Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vDesc:TEXT)										},; //Valor Desconto
						    {"DS_VALMERC"	,Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vProd:TEXT)										},; //Valor Mercadoria
						    {"DS_TPFRETE"	,cTipoFrete																			},; //Tipo de Frete
						    {"DS_TRANSP"	,cCodTransp																			},; //Codigo da Transportadora
						    {"DS_PLACA"		,cPlacaTran																			},; //Placa
						    {"DS_PLIQUI"	,nPesoLiq																			},; //Peso Liquido
						    {"DS_PBRUTO"	,nPesoBruto																			},; //Peso Bruto
						    {"DS_ESPECI1"	,cValToChar(aEspVol[1][2])															},; //Especie1
							{"DS_VOLUME1"	,aEspVol[5][2]																		},; //Volume1
							{"DS_ESPECI2"	,cValToChar(aEspVol[2][2])															},; //Especie2
							{"DS_VOLUME2"	,aEspVol[6][2]																		},; //Volume2
							{"DS_ESPECI3"	,cValToChar(aEspVol[3][2])															},; //Especie3
							{"DS_VOLUME3"	,aEspVol[7][2]																		},; //Volume3
						   	{"DS_ESPECI4"	,cValToChar(aEspVol[4][2])															},; //Especie4
							{"DS_VOLUME4"	,aEspVol[8][2]																		},; //Volume4
							{"DS_HORNFE"  ,cHrEmis																				}}) //Hora emissão NF-e
			
	EndIf
	If lProces
		IIF(cTipoNF $ "DB",SA7->(DbSetOrder(1)),SA5->(DbSetOrder(1)))
		For nX := 1 To Len(aItens)
			cProduto := ""
			
			//-- Ponto de entrada para cutomizacao da identificacao do produto
			If ExistBlock("A140IPRD")
				cProduto := ExecBlock("A140IPRD",.F.,.F.,{cCodigo,cLoja,AllTrim(aItens[nX]:_Prod:_cProd:Text),aItens[nX],IIf(cTipoNF $ "DB","SA7","SA5")})
				SB1->(DbSetOrder(1))
				If ValType(cProduto) # "C" .Or. !SB1->(dbSeek(xFilial("SB1")+cProduto))
					cProduto := ""
				EndIf
			EndIf
			
			If Empty(cProduto)			
				#IFDEF TOP
					If lNFeTransp //--Se for importacao do SIGATMS verifica primeiro a tabela DE7 (Produto x Embarcador)
						cQuery := "SELECT " +cCampo6 + " FROM " +RetSqlName("DE7")
						cQuery += " WHERE D_E_L_E_T_ <> '*' AND "
						cQuery += cCampo7 +" = '" +xFilial("DE7") +"' AND "
						cQuery += cCampo8 +" = '" +cCodigo +"' AND "
						cQuery += cCampo9+" = '" +cLoja +"' AND "
						cQuery += cCampo10+" = '" +AllTrim(UPPER(aItens[nX]:_Prod:_cProd:Text)) +"' AND "
						cQuery += cCampo6 +" <> ' '"					
						
						If Select("TRB") > 0
							TRB->(dbCloseArea())
						EndIf        					
						TcQuery cQuery new Alias "TRB"            
					   If !TRB->(EOF())
							cProduto := TRB->(&cCampo6)
						EndIf
					EndIf
					cFilSeek := A140IFSeek(If(cTipoNF $ "DB","SA7","SA5"),aFilDest)
					If !lNFeTransp .Or. Empty(cProduto)
						cQuery := "SELECT " +cCampo1 + " FROM " +RetSqlName(If(cTipoNF $ "DB" .Or. lNFeTransp,"SA7","SA5"))
						cQuery += " WHERE D_E_L_E_T_ <> '*' AND "
						cQuery += cCampo2 +" = '" +cFilSeek +"' AND "
						cQuery += cCampo3 +" = '" +cCodigo +"' AND "
						cQuery += cCampo4 +" = '" +cLoja +"' AND "
						cQuery += cCampo5 +" = '" +AllTrim(UPPER(StrTran(aItens[nX]:_Prod:_cProd:Text,"'"))) +"' AND "
						cQuery += cCampo1 +" <> ' '"
					    					
						If Select("TRB") > 0
							TRB->(dbCloseArea())
						EndIf        
						
						TcQuery cQuery new Alias "TRB"
					             
					   If !TRB->(EOF())
							cProduto := TRB->(&cCampo1)
						ElseIf !lNfeTransp 
							If lJob
								aAdd(aErros,{cFile,IIF(cTipoNF $ "DB","COM027 - ","COM012 - ")+IIF(cTipoNF $ "DB",STR0041,STR0108) + oXML:_INFNFE:_EMIT:_XNOME:Text +" [" +Transform(cCGC,"@R 99.999.999/9999-99")+"]"; //"Fornecedor "
														+IIF(cTipoNF $ "DB",STR0138,STR0111); //" sem cadastro de Produto X Fornecedor"
														+STR0112 +AllTrim(StrTran(aItens[nX]:_Prod:_cProd:Text,"'")) +". " + STR0043 + ": " + AllTrim(aItens[nX]:_Prod:_xProd:Text) + ". " + STR0015 + cDoc + ".",STR0113}) //" para o código "#"Gere cadastro para esta relação."
							Else
								If !lMensExib
									Aviso(STR0082,IIF(cTipoNF $ "DB",STR0041,STR0108) + oXML:_INFNFE:_EMIT:_XNOME:Text +" [" +Transform(cCGC,"@R 99.999.999/9999-99")+"]";//"Erro"#"Fornecedor"
															+IIF(cTipoNF $ "DB",STR0138,STR0111); //" sem cadastro de Produto X Fornecedor"
															+STR0115 +AllTrim(StrTran(aItens[nX]:_Prod:_cProd:Text,"'")) +". " + STR0043 + ": " + AllTrim(aItens[nX]:_Prod:_xProd:Text) + ". " + STR0015 + cDoc + ".",{"OK"},2,"ImpXML_NFe") //" para o código "
									lMensExib := .T.
								EndIf
							EndIf											
							aAdd(aErroErp,{cFile,IIF(cTipoNF $ "DB","COM027","COM012")})										
							lProces := .F.
						EndIf
					EndIf	
				#ELSE
					aStruTRB := {}
					AADD(aStruTRB,{ "PRODUTO","C",15,0})
		
					clArqSQL := CriaTrab(aStruTRB, .T.)			
					DbUseArea(.T.,,clArqSQL,"TRB",.F.,.F.)
					dbSelectArea("TRB")
	
					lProdFor := .F.									
					While SA5->(!EOF()) .AND. SA5->(A5_FILIAL+A5_FORNECE+A5_LOJA) == xFilial("SA5")+cCodigo+cLoja
						If SA5->A5_CODPRF == AllTrim(aItens[nX]:_Prod:_cProd:Text)
							lProdFor := .T.	
							Exit
						EndIf
						SA5->(DbSkip())
					EndDo
	                    
	    			If lProdFor
						TRB->(MsUnLock())
					ElseIf !lNfeTransp
						If lJob
							aAdd(aErros,{cFile,IIF(cTipoNF $ "DB","COM027 - ","COM012 - ")+IIF(cTipoNF $ "DB",STR0041,STR0108) + oXML:_INFNFE:_EMIT:_XNOME:Text +" [" +Transform(cCGC,"@R 99.999.999/9999-99")+"]"; //"Fornecedor "
													+IIF(cTipoNF $ "DB",STR0138,STR0111); //" sem cadastro de Produto X Fornecedor"
													+STR0112 +AllTrim(aItens[nX]:_Prod:_cProd:Text) +". " + STR0043 + ": " + AllTrim(aItens[nX]:_Prod:_xProd:Text) + ". " + STR0015 + cDoc + ".",STR0113}) //" para o código "#"Gere cadastro para esta relação."
						ElseIf !lMensExib
							Aviso(STR0082,IIF(cTipoNF $ "DB",STR0041,STR0108) + oXML:_INFNFE:_EMIT:_XNOME:Text +" [" +Transform(cCGC,"@R 99.999.999/9999-99")+"]";//"Erro"#"Fornecedor"
													+IIF(cTipoNF $ "DB",STR0138,STR0111); //" sem cadastro de Produto X Fornecedor"
													+STR0115 +AllTrim(aItens[nX]:_Prod:_cProd:Text) +". " + STR0043 + ": " + AllTrim(aItens[nX]:_Prod:_xProd:Text) + ". " + STR0015 + cDoc + ".",{"OK"},2,"ImpXML_NFe") //" para o código "
							lMensExib := .T.
						EndIf
						aAdd(aErroErp,{cFile,IIF(cTipoNF $ "DB","COM027","COM012")})
						lProces := .F.
					EndIf				
				#ENDIF				
				TRB->(dbCloseArea())
			EndIf
			nQuant := Val(aItens[nX]:_Prod:_qCom:Text) 
			If (nPrecUni := Val(aItens[nX]:_Prod:_vUnCom:Text)) == 0 .And. cTipoNF <> "C"
				If lJob
					aAdd(aErros,{cFile,"COM013 - " + STR0212,STR0213})	// Nota fiscal possui itens com valor zerado./Verifique a nota recebida do fornecedor.
				ElseIf !lMensExib
					Aviso(STR0082,cFile + " " + STR0212,{STR0004},2,"ImpXML_NFe")	// Nota fiscal possui itens com valor zerado.
					lMensExib := .T.
				EndIf
				aAdd(aErroErp,{cFile,"COM013"})
				lProces := .F.
			EndIf
			
			If lProces .And. cTipoNF $ "NC"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe a Tag para pedido de compra                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_XPED")) == "O"
					cPedido := aItens[nX]:_Prod:_xPed:Text
					If Len(cPedido) > TamSx3("DT_PEDIDO")[1]
						cPedido := RIGHT(cPedido,TamSx3("DT_PEDIDO")[1])
					Else
						cPedido := PADR(cPedido,TamSx3("DT_PEDIDO")[1])
					EndIf
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_NITEMPED")) == "O"
					cItemPed:= aItens[nX]:_Prod:_nItemPed:Text
					If Len(cItemPed) > TamSx3("DT_ITEMPC")[1]
						cItemPed := RIGHT(cItemPed,TamSx3("DT_ITEMPC")[1])
					Else
						cItemPed := PADL(cItemPed,TamSx3("DT_ITEMPC")[1],"0")
					EndIf
				EndIf
				
				If ExistBlock("A140IVPED")
					l140VPed := .F.
					a140VPed := ExecBlock("A140IVPED",.F.,.F.,{cCodigo,cLoja,cProduto,nQuant})
					If ValType(a140VPed) == "A" .And. Len(a140VPed) > 0 .And. Len(a140VPed[1]) >= 3
						
						If Len(a140PedAux) == 0
							For nI := 1 To Len(a140VPed)
								aAdd(a140PedAux,{a140VPed[nI,1],a140VPed[nI,2],a140VPed[nI,3]})
							Next nI
						Else
							For nI := 1 To Len(a140PedAux)
								nPos140Ped := aScan(a140VPed,{|x| AllTrim(x[1]) + AllTrim(x[2]) == AllTrim(a140PedAux[nI,1]) + AllTrim(a140PedAux[nI,2])})
								If nPos140Ped > 0
									aDel(a140VPed,nPos140Ped)
									aSize(a140VPed,Len(a140VPed)-1)
								Endif
							Next nI
						Endif
						
						If Len(a140VPed) == 1
							nQtdVPed := 0
							For nI := 1 To Len(a140VPed)
								nQtdVPed += a140VPed[nI,3]
								
								lValQtd := Iif(Len(a140VPed[nI]) > 3, a140VPed[nI,4], .T.) // Verifica se valida a quantidade do pedido de compra.
							Next nI
							
							If nQtdVPed > nQuant .And. lValQtd
								If lJob
									aAdd(aErros,{cFile,"COM029 - " + STR0231,STR0230}) //"Quantidade nos Pedidos (A140IVPED) é maior que a quantidade do XML"#"Verificar problema"
								ElseIf !lMensExib
									Aviso(STR0082,cFile + " " + STR0231,{STR0004},2,"ImpXML_NFe") //"Quantidade nos Pedidos (A140IVPED) é maior que a quantidade do XML"
									lMensExib := .T.
								EndIf
								aAdd(aErroErp,{cFile,"COM029"})
								lProces := .F.
							Elseif nQtdVPed < nQuant
								aAdd(a140VPed,{"","",nQuant-nQtdVPed})
							Else
								cPedido	:= a140VPed[1,1]
								cItemPed	:= a140VPed[1,2]
							Endif
							l140VPed := .T.
						Elseif Len(a140VPed) > 1
							nQtdVPed := 0
							For nI := 1 To Len(a140VPed)
								nQtdVPed += a140VPed[nI,3]
								
								lValQtd := Iif(Len(a140VPed[nI]) > 3, a140VPed[nI,4], .T.) // Verifica se valida a quantidade do pedido de compra.
							Next nI
							
							If nQtdVPed > nQuant .And. lValQtd
								If lJob
									aAdd(aErros,{cFile,"COM029 - " + STR0231,STR0230}) //"Quantidade nos Pedidos (A140IVPED) é maior que a quantidade do XML"#"Verificar problema"
								ElseIf !lMensExib
									Aviso(STR0082,cFile + " " + STR0231,{STR0004},2,"ImpXML_NFe") //"Quantidade nos Pedidos (A140IVPED) é maior que a quantidade do XML"
									lMensExib := .T.
								EndIf
								aAdd(aErroErp,{cFile,"COM029"})
								lProces := .F.
							Elseif nQtdVPed < nQuant
								aAdd(a140VPed,{"","",nQuant-nQtdVPed})
							Endif
							l140VPed := .T.
						Endif
						
					Endif
				EndIf
					
				If !Empty(cPedido) .And. !Empty(cItemPed)
					DbSelectArea("SC7")
					DbSetOrder(1)
					cFilSeek := A140IFSeek("SC7",aFilDest)
					If MsSeek(cFilSeek+cPedido+cItemPed)
						If	SC7->C7_FORNECE == cCodigo .And. SC7->C7_LOJA == cLoja .And.;
							SC7->C7_PRODUTO == cProduto .And.;
							(SC7->C7_QUANT - SC7->C7_QUJE - SC7->C7_QTDACLA) > 0 .And.;
							SC7->C7_ENCER != "E" .And. SC7->C7_RESIDUO != "S"
							lProces := .T.
						Else
							cPedido := Space(TamSx3("DT_PEDIDO")[1])
							cItemPed:= Space(TamSx3("DT_ITEMPC")[1])
						EndIf
					Else
						cPedido := Space(TamSx3("DT_PEDIDO")[1])
						cItemPed:= Space(TamSx3("DT_ITEMPC")[1])
					EndIf
				Else
					cPedido := Space(TamSx3("DT_PEDIDO")[1])
					cItemPed:= Space(TamSx3("DT_ITEMPC")[1])
				EndIf
				
				//Verifica NF Origem - NF de Complemento
				If cTipoNF == "C"
					If ValType(XmlChildEx(oXML:_INFNFE,"_IDE")) == "O"
						If ValType(XmlChildEx(oXML:_INFNFE:_IDE,"_NFREF")) == "O"
							If ValType(XmlChildEx(oXML:_INFNFE:_IDE:_NFREF,"_REFNFE")) == "O"
								cChvNFComp := PadR(oXML:_INFNFE:_IDE:_NFREF:_REFNFE:TEXT,TamSX3("F1_CHVNFE")[1])
								
								If !Empty(cChvNFComp)
									cNFOriComp		:= Posicione("SF1",8,xFilial("SF1") + cChvNFComp,"F1_DOC")
									cSerOriComp	:= Posicione("SF1",8,xFilial("SF1") + cChvNFComp,"F1_SERIE")
									cItOriComp		:= Posicione("SD1",1,xFilial("SD1") + cNFOriComp + cSerOriComp + cCodigo + cLoja + cProduto,"D1_ITEM")
								Endif
							Endif
						Endif
					Endif		
				Endif
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe a Tag para códido do FCI                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFciCod	
				cFciCod := ""
				If lProces .and. ValType(XmlChildEx(aItens[nX]:_Prod,"_NFCI")) == "O"
					cFciCod := aItens[nX]:_Prod:_nFCI:Text
					If Len(cFciCod) > nTamFCI
						cFciCod := RIGHT(cFciCod,nTamFci)
					Else
						cFciCod := PADR(cFciCod,nTamFci)
					EndIf
				EndIf
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Informacoes de Lote e Validade do Lote                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lProces .And. lLote
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_MED")) == "O"
					cLote      := aItens[nX]:_Prod:_Med:_Nlote:Text
					dValidLote := StoD(StrTran(AllTrim(aItens[nX]:_Prod:_Med:_Dval:Text),"-",""))
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se Unid. Medida foi preenchida na relacao Prod. x Forn. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
			If !lNFeTransp .And. lProces
				If cTipoNF == "N"
					cFilSeek := A140IFSeek("SA5",aFilDest)
					If SA5->(DbSeek(cFilSeek+cCodigo+cLoja+cProduto)) .And. SA5->A5_UMNFE == "2"
						nQuant := ConvUM(cProduto,Val(aItens[nX]:_Prod:_qCom:Text),Val(aItens[nX]:_Prod:_qCom:Text),1)
						SB1->(dbSetOrder(1))
						cFilSeek := A140IFSeek("SB1",aFilDest)
						If SB1->(dbSeek(cFilSeek+cProduto))
							nPrecUni := If(SB1->B1_TIPCONV == "M", (nPrecUni*SB1->B1_CONV), (nPrecUni/SB1->B1_CONV))
						EndIf
					EndIf
				ElseIf cTipoNF $ "B*D" 
					cFilSeek := A140IFSeek("SA7",aFilDest)
					If SA7->(DbSeek(cFilSeek+cCodigo+cLoja+cProduto)) .And. SA7->A7_UMNFE == "2"
						nQuant := ConvUM(cProduto,Val(aItens[nX]:_Prod:_qCom:Text),Val(aItens[nX]:_Prod:_qCom:Text),1)
						SB1->(dbSetOrder(1))
						cFilSeek := A140IFSeek("SB1",aFilDest)
						If SB1->(dbSeek(cFilSeek+cProduto))
							nPrecUni := If(SB1->B1_TIPCONV == "M", (nPrecUni*SB1->B1_CONV), (nPrecUni/SB1->B1_CONV))
						EndIf
					EndIf	
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe a Tag para os valores de frete/seguro/despesa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nFretItem  := 0
				nDespItem  := 0
				nSegItem   := 0    
				nDescItem  := 0
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VFRETE")) == "O"
					nFretItem := Val(aItens[nX]:_Prod:_vFrete:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VOUTRO")) == "O"
					nDespItem := Val(aItens[nX]:_Prod:_vOutro:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VSEG")) == "O"
					nSegItem := Val(aItens[nX]:_Prod:_vSeg:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VDESC")) == "O"
					nDescItem := Val(aItens[nX]:_Prod:_vDesc:Text)
				EndIf
				cCfop := 'N'
				If aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFND
					cCfop:='S'
				EndIF
				
				If lTrataImp
					cCodCFOP := ""
					If !Empty(aItens[nX]:_PROD:_CFOP:TEXT)
						cCodCFOP := aItens[nX]:_PROD:_CFOP:TEXT
					EndIF
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existe a Tag para os valores de impostos. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nIPIItem  := 0
					nICMItem  := 0
					nISSItem  := 0    
					nPISItem  := 0
					nCOFItem  := 0
					nIMCSTIt  := 0
					
					nAlIPIItem  := 0
					nAlICMItem  := 0
					nAlISSItem  := 0    
					nAlPISItem  := 0
					nALCOFItem  := 0
					nALIMCSTIt  := 0

					//--IPI
					If ValType(XmlChildEx(aItens[nX]:_Imposto,"_IPI")) == "O"
						If ValType(XmlChildEx(aItens[nX]:_Imposto:_IPI,"_IPITRIB")) == "O"
							nIPIItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_IPI:_IPITRIB,"_VIPI")) == "O", Val(aItens[nX]:_Imposto:_IPI:_IPITrib:_vIPI:Text), 0)
							nAlIPIItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_IPI:_IPITRIB,"_PIPI")) == "O", Val(aItens[nX]:_Imposto:_IPI:_IPITrib:_pIPI:Text), 0)
						Endif
					EndIf
					//--ICMS
					If ValType(XmlChildEx(aItens[nX]:_Imposto,"_ICMS")) == "O"
						If ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS00")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS00,"_VICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS00:_vICMS:Text), 0)
							nAlICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS00,"_PICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS00:_pICMS:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS10")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS10,"_VICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS10:_vICMS:Text), 0)
							nAlICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS10,"_PICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS10:_pICMS:Text), 0)
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS10,"_VICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS10:_vICMSST:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS10,"_PICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS10:_pICMSST:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS20")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS20,"_VICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS20:_vICMS:Text), 0)
							nAlICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS20,"_PICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS20:_pICMS:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS30")) == "O"
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS30,"_VICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS30:_vICMSST:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS30,"_PICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS30:_pICMSST:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS51")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS51,"_VICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS51:_vICMS:Text), 0)
							nAlICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS51,"_PICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS51:_pICMS:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS60")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS60,"_VICMSSTRET")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS60:_vICMSSTRet:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS70")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS70,"_VICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS70:_vICMS:Text), 0)
							nAlICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS70,"_PICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS70:_pICMS:Text), 0)
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS70,"_VICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS70:_vICMSST:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS70,"_PICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS70:_pICMSST:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMS90")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS90,"_VICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS90:_vICMS:Text), 0)
							nAlICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS90,"_PICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS90:_pICMS:Text), 0)	
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS90,"_VICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS90:_vICMSST:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMS90,"_PICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMS90:_pICMSST:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMSPART")) == "O"
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSPART,"_VICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSPART:_vICMSST:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSPART,"_PICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSPART:_pICMSST:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMSST")) == "O" 
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSST,"_VICMSSTRET")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSST:_vICMSSTRet:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMSSN201")) == "O"	
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN201,"_VICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN201:_vICMSST:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN201,"_PICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN201:_pICMSST:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMSSN202")) == "O"
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN202,"_VICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN202:_vICMSST:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN202,"_PICMSST")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN202:_pICMSST:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMSSN500")) == "O"	
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN500,"_VICMSSTRET")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN500:_vICMSSTRet:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS,"_ICMSSN900")) == "O"
							nICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN900,"_VICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN900:_vICMS:Text), 0)
							nAlICMItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN900,"_PICMS")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN900:_pICMS:Text), 0)	
							nIMCSTIt	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN900,"_VICMSSTRET")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN900:_vICMSSTRet:Text), 0)
							nALIMCSTIt  := If(ValType(XmlChildEx(aItens[nX]:_Imposto:_ICMS:_ICMSSN900,"_PICMSSTRET")) == "O", Val(aItens[nX]:_Imposto:_ICMS:_ICMSSN900:_pICMSSTRet:Text), 0)
						EndIf
					EndIf
					/*
					//--ISS
					If ValType(XmlChildEx(aItens[nX]:_Imposto,"_ISS")) == "O"
						nISSItem := Val(aItens[nX]:_Imposto:_IPI:Text)
					EndIf*/
					//--PIS
					If ValType(XmlChildEx(aItens[nX]:_Imposto,"_PIS")) == "O"
						If ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS,"_PISALIQ")) == "O"  
							nPISItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS:_PISALIQ,"_VPIS")) == "O", Val(aItens[nX]:_Imposto:_PIS:_PISAliq:_vPIS:Text), 0)
							nAlPISItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS:_PISALIQ,"_PPIS")) == "O", Val(aItens[nX]:_Imposto:_PIS:_PISAliq:_pPIS:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS,"_PISQTDE")) == "O"
							nPISItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS:_PISQTDE,"_VPIS")) == "O", Val(aItens[nX]:_Imposto:_PIS:_PISQtde:_vPIS:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS,"_PISOUTR")) == "O"
							nPISItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS:_PISOUTR,"_VPIS")) == "O", Val(aItens[nX]:_Imposto:_PIS:_PISOutr:_vPIS:Text), 0)
							nAlPISItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_PIS:_PISOUTR,"_PPIS")) == "O", Val(aItens[nX]:_Imposto:_PIS:_PISOutr:_pPIS:Text), 0)
						Endif
					EndIf
					//--COFINS
					If ValType(XmlChildEx(aItens[nX]:_Imposto,"_COFINS")) == "O"
						If ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS,"_COFINSALIQ")) == "O"
							nCOFItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS:_COFINSALIQ,"_VCOFINS")) == "O", Val(aItens[nX]:_Imposto:_COFINS:_COFINSAliq:_vCOFINS:Text), 0)
							nAlCOFItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS:_COFINSALIQ,"_PCOFINS")) == "O", Val(aItens[nX]:_Imposto:_COFINS:_COFINSAliq:_pCOFINS:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS,"_COFINSQTDE")) == "O"
							nCOFItem 	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS:_COFINSQTDE,"_VCOFINS")) == "O", Val(aItens[nX]:_Imposto:_COFINS:_COFINSQtde:_vCOFINS:Text), 0)
						ElseIf ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS,"_COFINSOUTR")) == "O"
							nCOFItem 	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS:_COFINSOUTR,"_VCOFINS")) == "O", Val(aItens[nX]:_Imposto:_COFINS:_COFINSOutr:_vCOFINS:Text), 0)
							nAlCOFItem	:= If(ValType(XmlChildEx(aItens[nX]:_Imposto:_COFINS:_COFINSOUTR,"_PCOFINS")) == "O", Val(aItens[nX]:_Imposto:_COFINS:_COFINSOutr:_pCOFINS:Text), 0)
						EndIf
					EndIf
				Endif
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Dados dos Itens - SDT	   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SDT")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³  DADOS DO PRODUTO      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                     
				cFilSeek := A140IFSeek("SDT",aFilDest)
				If Empty(cPedido) .And. Empty(cItemPed) .And. l140VPed
					For nI := 1 To Len(a140VPed)
						aAdd(aItemSDT,{{"DT_FILIAL" 	,cFilSeek															},; //Filial
								{"DT_CNPJ"		,cCGC																},; //CGC
					 			{"DT_COD"		,cProduto															},; //Codigo do produto
					 			{"DT_PRODFOR"	,aItens[nX]:_PROD:_CPROD:TEXT										},; //Cdgo do pduto do Fornecedor
				 				{"DT_DESCFOR"	,aItens[nX]:_PROD:_XPROD:TEXT										},; //Dcao do pduto do Fornecedor
				 				{"DT_ITEM"   	,PadL(Len(aItemSDT)+1,TamSX3("D1_ITEM")[1],"0")				},; //Item
				 				{"DT_QUANT"  	,a140VPed[nI,3]														},; //Qtde
					 			{"DT_VUNIT"		,IIF(cTipoNF == "C" .And. a140VPed[nI,3] == 0,Val(aItens[nX]:_Prod:_vProd:Text),nPrecUni)	},; //Vlor Unitário
					 			{"DT_FORNEC"	,cCodigo															},; //Forncedor
					 			{"DT_LOJA"   	,cLoja																},; //Lja
						 		{"DT_DOC"    	,cDoc																},; //DocmTo
				 				{"DT_SERIE"		,cSerie							   									},; //Serie
				 				{"DT_VALFRE"	,nFretItem															},; //Valor Frete
				 				{"DT_DESPESA"	,nDespItem							   								},; //Valor Despesa
				 				{"DT_SEGURO"	,nSegItem								  							},; //Valor Seguro
				 				{"DT_VALDESC"	,nDescItem															},; //Valor Desconto
				 				{"DT_TOTAL"		,IIF(cTipoNF == "C".And. a140VPed[nI,3] == 0,Val(aItens[nX]:_Prod:_vProd:Text),(nQuant * nPrecUni))},; //Vlor Total
				 				{"DT_PEDIDO"	,a140VPed[nI,1]							   								},; //Pedido
				 				{"DT_ITEMPC"	,a140VPed[nI,2]								  							},; //Item do pedido
				 				{"DT_FCICOD"	,cFciCod															}})	//Codigo FCI (alteração)
				 				
				 				If cTipoNF == "C" .And. !Empty(cNFOriComp) .And. !Empty(cSerOriComp) .And. !Empty(cItOriComp)
				 					aAdd(aItemSDT[Len(aItemSDT)],{"DT_NFORI"	, cNFOriComp}) // NF Origem
				 					aAdd(aItemSDT[Len(aItemSDT)],{"DT_SERIORI", cSerOriComp}) // Serie Origem
				 					aAdd(aItemSDT[Len(aItemSDT)],{"DT_ITEMORI", cItOriComp}) // Item Origem
				 				Endif				 					
			 			 		If lVldSdt
								   aAdd(aItemSDT[Len(aItemSDT)],{"DT_CFOP"  , cCFOP}) // Confirma CFOP de Retorno de Beneficiamento 'S' ou 'N'
								EndIf 
								If lFciCod 
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_FCICOD"	,cFciCod										}) // Codigo FCI
								EndIf 
								If lLote
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_LOTE"	,cLote											}) // Lote
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_DTVALID"	,dValidLote										}) // Validade do Lote
								EndIf

								//-- Adiciona impostos
								If lTrataImp 
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_CODCFOP" , cCodCFOP})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XMLIPI"  , nIPIItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XMLICM"  , nICMItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XMLISS"  , nISSItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XMLPIS"  , nPISItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XMLCOF"  , nCOFItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XMLICST" , nIMCSTIt})
									 
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XALQIPI"  , nAlIPIItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XALQICM"  , nAlICMItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XALQISS"  , nAlISSItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XALQPIS"  , nAlPISItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XALQCOF"  , nAlCOFItem})
									aAdd(aItemSDT[Len(aItemSDT)],{"DT_XALICST"  , nALIMCSTIt})
									
								EndIf
					Next nI
				
				Else
	    	     	aAdd(aItemSDT,{{"DT_FILIAL" 	,cFilSeek															},; //Filial
								{"DT_CNPJ"		,cCGC																},; //CGC
					 			{"DT_COD"		,cProduto															},; //Codigo do produto
					 			{"DT_PRODFOR"	,aItens[nX]:_PROD:_CPROD:TEXT										},; //Cdgo do pduto do Fornecedor
				 				{"DT_DESCFOR"	,aItens[nX]:_PROD:_XPROD:TEXT										},; //Dcao do pduto do Fornecedor
				 				{"DT_ITEM"   	,PadL(Len(aItemSDT)+1,TamSX3("D1_ITEM")[1],"0")				},; //Item
				 				{"DT_QUANT"  	,nQuant																},; //Qtde
					 			{"DT_VUNIT"		,IIF(cTipoNF == "C" .And. nQuant == 0,Val(aItens[nX]:_Prod:_vProd:Text),nPrecUni)	},; //Vlor Unitário
					 			{"DT_FORNEC"	,cCodigo															},; //Forncedor
					 			{"DT_LOJA"   	,cLoja																},; //Lja
						 		{"DT_DOC"    	,cDoc																},; //DocmTo
				 				{"DT_SERIE"		,cSerie							   									},; //Serie
				 				{"DT_VALFRE"	,nFretItem															},; //Valor Frete
				 				{"DT_DESPESA"	,nDespItem							   								},; //Valor Despesa
				 				{"DT_SEGURO"	,nSegItem								  							},; //Valor Seguro
				 				{"DT_VALDESC"	,nDescItem															},; //Valor Desconto
				 				{"DT_TOTAL"		,IIF(cTipoNF == "C" .And. nQuant == 0,Val(aItens[nX]:_Prod:_vProd:Text),(nQuant * nPrecUni))},; //Vlor Total
				 				{"DT_PEDIDO"	,cPedido							   								},; //Pedido
				 				{"DT_ITEMPC"	,cItemPed								  							},; //Item do pedido
				 				{"DT_FCICOD"	,cFciCod															}})	//Codigo FCI (alteração)
				 				
				 				If cTipoNF == "C" .And. !Empty(cNFOriComp) .And. !Empty(cSerOriComp) .And. !Empty(cItOriComp)
				 					aAdd(aItemSDT[Len(aItemSDT)],{"DT_NFORI"	, cNFOriComp}) // NF Origem
				 					aAdd(aItemSDT[Len(aItemSDT)],{"DT_SERIORI", cSerOriComp}) // Serie Origem
				 					aAdd(aItemSDT[Len(aItemSDT)],{"DT_ITEMORI", cItOriComp}) // Item Origem
				 				Endif
			 			 		If lVldSdt
								   aAdd(aItemSDT[nX],{"DT_CFOP"  , cCFOP}) // Confirma CFOP de Retorno de Beneficiamento 'S' ou 'N'
								EndIf 
								If lFciCod 
									aAdd(aItemSDT[nX],{"DT_FCICOD"	,cFciCod										}) // Codigo FCI
								EndIf 
								If lLote
									aAdd(aItemSDT[nX],{"DT_LOTE"	,cLote											}) // Lote
									aAdd(aItemSDT[nX],{"DT_DTVALID"	,dValidLote										}) // Validade do Lote
								EndIf

								//-- Adiciona impostos
								If lTrataImp 
									aAdd(aItemSDT[nX],{"DT_CODCFOP"  , cCodCFOP})
									aAdd(aItemSDT[nX],{"DT_XMLIPI"  , nIPIItem})
									aAdd(aItemSDT[nX],{"DT_XMLICM"  , nICMItem})
									aAdd(aItemSDT[nX],{"DT_XMLISS"  , nISSItem})
									aAdd(aItemSDT[nX],{"DT_XMLPIS"  , nPISItem})
									aAdd(aItemSDT[nX],{"DT_XMLCOF"  , nCOFItem})
									aAdd(aItemSDT[nX],{"DT_XMLICST" , nIMCSTIt})
									 
									aAdd(aItemSDT[nX],{"DT_XALQIPI"  , nAlIPIItem})
									aAdd(aItemSDT[nX],{"DT_XALQICM"  , nAlICMItem})
									aAdd(aItemSDT[nX],{"DT_XALQISS"  , nAlISSItem})
									aAdd(aItemSDT[nX],{"DT_XALQPIS"  , nAlPISItem})
									aAdd(aItemSDT[nX],{"DT_XALQCOF"  , nAlCOFItem})
									aAdd(aItemSDT[nX],{"DT_XALICST"  , nALIMCSTIt})
								EndIf
				Endif
									
			ElseIf lProces						
				SA7->(DbSetOrder(1))
				DE7->(DbSetOrder(1))
				If SA7->(DbSeek(xFilial("SA7")+cCodigo+cLoja+cProduto))
					cUmNfe := SA7->A7_UMNFE 
					If SA7->A7_UMNFE == "2"
						nQuant := ConvUM(cProduto,Val(aItens[nX]:_Prod:_qCom:Text),Val(aItens[nX]:_Prod:_qCom:Text),1)
					EndIf	
				ElseIf DE7->(DbSeek(xFilial("DE7")+cCodigo+cLoja+cProduto)) .And. DE7->DE7_UMNFE == "2"
					cUmNfe := DE7->DE7_UMNFE 
					If DE7-DE7_UMNFE == "2" 
						nQuant := ConvUM(cProduto,Val(aItens[nX]:_Prod:_qCom:Text),Val(aItens[nX]:_Prod:_qCom:Text),1)
					EndIf	
				EndIf	                                                      				
				AAdd(aProdutos,{cProduto,aItens[nX]:_Prod:_uCom:Text,nQuant,IIf(ValType(oXML:_InfNfe:_Det)=='A',Val(oXML:_InfNfe:_Det[nX]:_PROD:_vPROD:Text),Val(oXML:_INFNFE:_DET:_PROD:_VPROD:TEXT)),cUmNfe})
			EndIf    
		Next nX 
		If lNFeTransp .And. lProces
			If !(TMSAE80Inc(oXml,3,aProdutos,aItens[1]:_PROD:_CFOP:TEXT,@cMotivo,@nNumDet,@cDetalhe,cSeqEnd))
				lProces := .F.
				aAdd(aErros,{cFile,"COM015 - " + cDetalhe,STR0198}) //"Verifique as informações da Nf-e."
				aAdd(aErroErp,{cFile,"COM015"})
			EndIf	
		EndIf
		
		//Valida tamanho dos campos
		If lProces
			If (TamSx3("DS_PLIQUI")[1] - (TamSx3("DS_PLIQUI")[2]+1) < Len(AllTrim(STR(Int(nPesoLiq)))) .Or. TamSx3("DS_PLIQUI")[2] < Len(AllTrim(Str(nPesoLiq - Int(nPesoLiq))))-2) 
				aAdd(aErros,{cFile,"COM016 - DS_PLIQUI " + STR0211, STR0222}) //"DS_PLIQUI - O tamanho do campo não suporta o valor fornecido "
				aAdd(aErroErp,{cFile,"COM016"})
				lProces := .F.
			ElseIf (TamSx3("DS_PBRUTO")[1] - (TamSx3("DS_PBRUTO")[2]+1) < Len(AllTrim(STR(Int(nPesoBruto)))) .Or. TamSx3("DS_PBRUTO")[2] < Len(AllTrim(Str(nPesoBruto - Int(nPesoBruto))))-2) 
				aAdd(aErros,{cFile,"COM017 - DS_PBRUTO - " + STR0211, STR0222}) //"DS_PBRUTO - O tamanho do campo não suporta o valor fornecido "
				aAdd(aErroErp,{cFile,"COM017"})
				lProces := .F. 
			ElseIf TamSx3("DS_VOLUME1")[1] < Len(AllTrim(STR(Int(aEspVol[5][2])))) 
				aAdd(aErros,{cFile,"COM026 - DS_VOLUME1 - " + STR0211, STR0222}) //"DS_VOLUME1 - O tamanho do campo não suporta o valor fornecido "
				aAdd(aErroErp,{cFile,"COM026"})
				lProces := .F.
			ElseIf TamSx3("DS_VOLUME2")[1] < Len(AllTrim(STR(Int(aEspVol[6][2]))))
				aAdd(aErros,{cFile,"COM026 - DS_VOLUME2 - " + STR0211, STR0222}) //"DS_VOLUME2 - O tamanho do campo não suporta o valor fornecido "
				aAdd(aErroErp,{cFile,"COM026"})
				lProces := .F.	
			ElseIf TamSx3("DS_VOLUME3")[1] < Len(AllTrim(STR(Int(aEspVol[7][2]))))
				aAdd(aErros,{cFile,"COM026 - DS_VOLUME3 - " + STR0211, STR0222}) //"DS_VOLUME3- O tamanho do campo não suporta o valor fornecido "
				aAdd(aErroErp,{cFile,"COM026"})
				lProces := .F.
			ElseIf TamSx3("DS_VOLUME4")[1] < Len(AllTrim(STR(Int(aEspVol[8][2]))))
				aAdd(aErros,{cFile,"COM026 - DS_VOLUME4 - " + STR0211, STR0222}) //"DS_VOLUME4 - O tamanho do campo não suporta o valor fornecido "
				aAdd(aErroErp,{cFile,"COM026"})
				lProces := .F.
			EndIf
		EndIf
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os dados do cabeçalho e itens da nota importada do XML³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lProces  .And. !lNFeTransp
		Begin Transaction
		
		aHeadSDS:=aHeadSDS[1]
		//--Grava cabeçalho
		RecLock("SDS",.T.)
		For nX:=1	To Len(aHeadSDS)
			SDS->&(aHeadSDS[nX][1]):= aHeadSDS[nX][2]
		Next
		dbCommit()
		MsUnlock()
		//--Grava Itens
		For nX:=1 To Len(aItemSDT)
			RecLock("SDT",.T.)
			For nY:=1 To Len(aItemSDT[nX])
				SDT->&(aItemSDT[nX][nY][1]):= aItemSDT[nX][nY][2]
			Next
			dbCommit()
			MsUnlock()
		Next
		If !lNewColab
			//-- Move arquivo para pasta dos processados	
			Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRLIDO+cFile)
			FErase(DIRXML+DIRALER+cFile)			
			If lSoluConf .And. !lMovSolu
				Copy File &(DIRXML+DIRSOLU+cFile) To &(DIRXML+DIRLIDO+cFile)
				FErase(DIRXML+DIRSOLU+cFile)			
			EndIf
		Endif
		aAdd(aProc,{cDoc,cSerie,cNomeFor,If(!Empty(aFilDest[1]),aFilDest[1],cFilAnt)})
		End Transaction
	ElseIf lProces
		If !lNewColab
			//-- Move arquivo para pasta dos processados	pelo SIGATMS
			Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRLIDO+cFile)
			FErase(DIRXML+DIRALER+cFile)
		Endif
		aAdd(aProc,{cDoc,cSerie,Posicione("SA1",1,xFilial("SA1")+cCodigo+cLoja,"A1_NOME")})		
	EndIf

	//-- Ponto de entrada para ajustes apos a inclusao dos dados na tabela SDS e SDT.
	If ExistBlock("A140IGRV")
		ExecBlock("A140IGRV",.F.,.F.,{cDoc,cSerie,cCodigo,cLoja,oXml})
	EndIf   
EndIf	

If lNFeTransp .And. !Empty(cDetalhe)
	TMSAE80GRV(cFile,cChvNfe,cDoc,cSerie,cCGC,cMotivo,cDetalhe)
EndIf

If !lProces .And. lDelFile .And. !lNewColab .And. !lMovSolu
	//-- Move arquivo para pasta dos erros
	Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRERRO+cFile)
	FErase(DIRXML+DIRALER+cFile)
EndIf

If !lProces .And. lSoluConf .And. lMovSolu
	//-- Move arquivo para pasta de solucao de conflitos
	Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRSOLU+cFile)
	FErase(DIRXML+DIRALER+cFile)
EndIf

//-------------------------------------------------------//
// Atualiza calculo dos impostos no documento importado. //
//-------------------------------------------------------//
If lProces .And. lTrataImp
	ColCalcImp()
Endif

// ------------------------------------------------------------------------------------------ //
// Limpa o Objeto: oFullXMl Conforme orientado pelo Framework, se faz necessário a utilização //
// do DesClassIntf para que o Objeto realmente seje limpo.                                    //
// Caso contrário, em situações onde existir um grande numero de XMLS Parseados, ocorrera a   //
// mensagem: XML dynamic Nodes Overflow                                                       //
// Antes de executar o comando: DesClassIntf, coloque o objeto como NIL                       //
// ------------------------------------------------------------------------------------------ //
oXML	:=Nil
oAuxXml	:=Nil
oFullXML:=Nil
DelClassIntf()

Return lProces



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | At140IVlPd ³Autor ³ Rodrigo de Toledo Silva 	   |Data ³ 01/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Validacao dos campos Qtde e Preco Unit. do pedido de compra com  ³±± 
±±³			 | o documento NFe.						                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| clCodFor  = Cod. Fornec./Cli.                                    ³±±  
±±³          | clLoja    = Loja                                                 ³±±  
±±³          | clNota    = Num. Nota                                            ³±±    
±±³          | clSerie   = Serie da Nota                                        ³±±   
±±³          | lPedDoc   = Pedido por Documento                                 ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ lRetorno                                                         ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ At140IVlPd                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/ 
Static Function At140IVlPd(clCodFor,clLoja,clNota,clSerie,cCodProd,lPedDoc)
Local aAreaSDT	:= SDT->(GetArea())
Local lRetorno := .T.
Local nRecSDT  := SDT->(Recno())

// Ponto de entrada para validacao do pedido selecionado
If ExistBlock("COMCOLPC")
	lRetorno := ExecBlock("COMCOLPC",.F.,.F.,{aCols,"TMP"})
ElseIf !lPedDoc
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// | VERIFICA SE A QTDE E VALORES SAO DIVERGENTES DA NOTA  |
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SDT->(DbSetOrder(3))
	If !Empty(TMP->MMARK) .And. !Empty(TMP->PED)
	    If SDT->(DbSeek(xFilial("SDT")+clCodFor+clLoja+clNota+clSerie+cCodProd))
	    	If (SDT->DT_QUANT <> TMP->QTDDISP) .Or. (SDT->DT_VUNIT <> TMP->PRECO)
				If !MsgYesNo(STR0098,STR0005)  // "A quantidade e ou preco unitario do pedido selecionado é divergente do item da NFe. Confirma a seleção?"#"ATENÇÃO!"
					lRetorno := .F.
				EndIf
			EndIf					
	    EndIf			
	EndIF
EndIf

SDT->(dbGoTo(nRecSDT))
RestArea(aAreaSDT)
Return lRetorno      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A140ITudOk ³ Autor ³Rodrigo Toledo		³ Data ³11.07.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao dos arquivos de retornos recebidos do NeoGrid    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A140ITudOk()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ False caso ocorra algum problema na Valida‡„o, True C.C.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA140I                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A140ITudOk(nlOpc)
Local lRet  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Execblock A140ITudOk para validacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If ExistBlock("A140ITOk")
		lRet:=ExecBlock("A140ITOk",.F.,.F.)
	EndIf
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT140ILege³Autor  ³Rodrigo Toledo	Silva   ³ Data ³11.07.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina monta uma dialog com a descricao das cores da   ³±±
±±³          ³ Mbrowse.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AT140ILege()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nil														   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA140I                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AT140ILege()     
Local aCores 	 := {}
Local aA140ILege := {}

aAdd(aCores,{"BR_VERDE"	,STR0012})
aAdd(aCores,{"BR_AZUl",	STR0072})
If SDS->(FieldPos("DS_VALMERC")) > 0
	aAdd(aCores,{"BR_AMARELO",STR0139})
	aAdd(aCores,{"BR_CINZA",STR0140})
	aAdd(aCores,{"BR_PINK",STR0142}) 
	aAdd(aCores,{"BR_VERMELHO",STR0013})
	aAdd(aCores,{"BR_PRETO",STR0160})   
EndIf

If ExistBlock("A140ILeg")
	aA140ILege:=ExecBlock("A140ILeg",.F.,.F.,{aCores})
	If ValType(aA140ILege) == "A"
		aEval(aA140ILege,{|x| aAdd(aCores,x)})
	EndIf
EndIf

BrwLegenda(STR0007,STR0008,aCores)
												   	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | MT140ITSS  ³Autor ³ Rodrigo Toledo			   |Data ³ 11/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Esse arquivo contém funçoes responsáveis pelo funcionamento da   ³±±   
±±³          | opção de importação de XML de Nota Fiscal Eletronica localizada  ³±± 
±±³			 | na rotina Pré-Nota de Entrada(MATA140).							³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³Retorno   ³  Nil                                                             ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATA140I                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Function MT140ITSS(lRemessa,cFile,cXML)
Local oWSMonitor
Local oWS
Local cUsaColab	  := GetNewPar("MV_SPEDCOL","N")
Local cUSERNEOG	  := GetNewPar("MV_USERCOL","")
Local cPASSWORD	  := GetNewPar("MV_PASSCOL","")
Local cCONFALL	  := GetNewPar("MV_CONFALL","N")
Local nRetCol	  := GetNewPar("MV_NRETCOL",10) 
Local nAmbNFE	  := GetNewPar("MV_AMBICOL",2) 
Local cTSSVersao  := ""
Local cMSG		  := ""
Local cURL        := PadR(GetNewPar("MV_SPEDURL","http://"),250)
Local lNfeCancEv  := GetNewPar("MV_NFECAEV",.F.)	//-- Cancelamento de NF-e por Evento
Local nX 		  := 0 
Local cQuebra	  := ""
Local oReturn
Default lRemessa  := .F.
Default cFile	  := ""
Default cXML	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o ambiente de execucao do Totvs Colaboração    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(cId_ENT := GetIdEnt())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o ambiente de execucao do Totvs Services SPED                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cId_ENT
	oWS:nAmbiente  := 0	
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	If (lOk := oWS:CfgAmbiente())
		If (lOk := oWs:CfgTSSVersao())
			lOk := !Empty(cTSSVersao := oWs:cCfgTssVersaoResult	)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a modalidade de comunicacao com a SEFAZ TSS ou TOTVS Colaboracao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOk .And. cTSSVersao >= "1.28" .And. cUsaColab == "S"
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cId_ENT
		oWS:cUSACOLAB  := cUsaColab
		oWS:nNUMRETNF  := nRetCol
		oWS:nAMBIENTE  := 0
		oWS:nMODALIDADE:= 0
		oWS:cVERSAONFE := ""
		oWS:cVERSAONSE := ""
		oWS:cVERSAODPEC:= ""
		oWS:cVERSAOCTE := ""
		oWS:cUSERNEOG  := cUSERNEOG
		oWS:cPASSWORD  := cPASSWORD
		oWS:cCONFALL   := cCONFALL
		//-- Cancelamento por Evento
		If cTSSVersao >= "2.15"
			oWS:lNFeCancEvento := lNfeCancEv
		Endif
		oWS:nAMBNFECOLAB := nAmbNFE
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If (lOk := oWS:CFGPARAMSPED())
			cMSG := SubStr(oWS:cCFGPARAMSPEDRESULT,1,3)
		EndIf
	Else
		ConOut(Replicate("=",80))
		ConOut("SPED Error:")
		ConOut("Ocorrencia TSS: " +IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
		ConOut(Replicate("=",80))
	EndIf
EndIf

If cMSG == "007"
	oWSMonitor := WSNFESBRA():New()
	oWSMonitor:cUSERTOKEN := "TOTVS"
	oWSMonitor:cID_ENT := cId_ENT
	oWSMonitor:_URL := AllTrim(cURL)+"/NFeSBRA.apw"
	If !lRemessa
		oWSMonitor:cCNPJDESTINICIAL := Replicate("0",14)
		oWSMonitor:cCNPJDESTFINAL := Replicate("9",14)
		oWSMonitor:dDATADE := STOD("20010101")
		oWSMonitor:dDATAATE := STOD("20490101")
		oWSMonitor:nFLAGCOLAB := 1
		oWSMonitor:cSTATUSDOC := "0"
		
		If (lOk := oWSMonitor:MonitorTotvsColab())
			oReturn := oWSMonitor:oWSMonitorTotvsColabResult:oWSMonitorTCNFe
			For nX := 1 To Len(oReturn)
				If Substr(oReturn[nX]:cStatus,1,1) == "4" .And. oReturn[nX]:cCancelado == "N"
	  				If cQuebra <> oReturn[nX]:CID
						If !Empty(cQuebra)
							FClose(nHandle)
						EndIf              
						nHandle := FCreate("\" +DIRXML +DIRALER + oReturn[nX]:CID + ".xml")
						cQuebra := oReturn[nX]:CID
					EndIf
					FWrite(nHandle,oReturn[nX]:cXmlNFeRec)
					FClose(nHandle)
					If nX == Len(oReturn)
						FClose(nHandle)
					EndIf
				EndIf
			Next nX			
		Else
			ConOut(Replicate("=",80))
			ConOut("SPED Error:")
			ConOut("Ocorrencia TSS: " +IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
			ConOut(Replicate("=",80))
		EndIf
	Else 								
		oWsMonitor:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()		
		aAdd(oWsMonitor:oWsNFe:oWsNotas:oWSNFES,NFESBRA_NFES():New())				
		oWsMonitor:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cFile					
		oWsMonitor:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cXml)
		
		If (lOk := oWSMonitor:RemessaTotvsColab())
			oReturn := oWSMonitor:oWSRemessaTotvsColabResult
			If !Empty(oReturn:owsid:cSTRing) .And. len(oReturn:owsid:cSTRing) > 0 .And. cFile == oReturn:owsid:cSTRing[1]
				Aviso(STR0019,STR0128,{STR0004}) //"Aviso"#"Remessa foi realizada com sucesso. Aguarde o retorno do arquivo validado via TOTVS Colaboracao."#"Ok"
			Else 
				Aviso(STR0019, IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0004})
			EndIf
		Else
			Aviso(STR0019, IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0004})
		EndIf
	EndIf
Else
	ConOut(Replicate("=",80))
	ConOut("SPED Error:")
	ConOut("Ocorrencia TSS: " +IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
	ConOut(Replicate("=",80))
EndIf
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GetIdEnt  ³ Autor ³Eduardo Riera          ³ Data ³18.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Obtem o codigo da entidade apos enviar o post para o Totvs  ³±±
±±³          ³Service                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Codigo da entidade no Totvs Services                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetIdEnt()
Local aArea  := GetArea()
Local cIdEnt := ""
Local cURL   := PadR(GetNewPar("MV_SPEDURL","http://"),250)
Local oWs
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS := WsSPEDAdm():New()
oWS:cUSERTOKEN := "TOTVS"
	
oWS:oWSEMPRESA:cCNPJ       := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")	
oWS:oWSEMPRESA:cCPF        := IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
oWS:oWSEMPRESA:cIE         := SM0->M0_INSC
oWS:oWSEMPRESA:cIM         := SM0->M0_INSCM		
oWS:oWSEMPRESA:cNOME       := SM0->M0_NOMECOM
oWS:oWSEMPRESA:cFANTASIA   := SM0->M0_NOME
oWS:oWSEMPRESA:cENDERECO   := FisGetEnd(SM0->M0_ENDENT)[1]
oWS:oWSEMPRESA:cNUM        := FisGetEnd(SM0->M0_ENDENT)[3]
oWS:oWSEMPRESA:cCOMPL      := FisGetEnd(SM0->M0_ENDENT)[4]
oWS:oWSEMPRESA:cUF         := SM0->M0_ESTENT
oWS:oWSEMPRESA:cCEP        := SM0->M0_CEPENT
oWS:oWSEMPRESA:cCOD_MUN    := SM0->M0_CODMUN
oWS:oWSEMPRESA:cCOD_PAIS   := "1058"
oWS:oWSEMPRESA:cBAIRRO     := SM0->M0_BAIRENT
oWS:oWSEMPRESA:cMUN        := SM0->M0_CIDENT
oWS:oWSEMPRESA:cCEP_CP     := Nil
oWS:oWSEMPRESA:cCP         := Nil
oWS:oWSEMPRESA:cDDD        := Str(FisGetTel(SM0->M0_TEL)[2],3)
oWS:oWSEMPRESA:cFONE       := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
oWS:oWSEMPRESA:cFAX        := AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
oWS:oWSEMPRESA:cEMAIL      := UsrRetMail(RetCodUsr())
oWS:oWSEMPRESA:cNIRE       := SM0->M0_NIRE
oWS:oWSEMPRESA:dDTRE       := SM0->M0_DTRE
oWS:oWSEMPRESA:cNIT        := IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
oWS:oWSEMPRESA:cINDSITESP  := ""
oWS:oWSEMPRESA:cID_MATRIZ  := ""
oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"
If oWs:ADMEMPRESAS()
	cIdEnt  := oWs:cADMEMPRESASRESULT
Else
	ConOut(Replicate("=",80))
	ConOut("SPED Error:")
	ConOut("Ocorrencia TSS: " +IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
	ConOut(Replicate("=",80))
EndIf

RestArea(aArea)

Return(cIdEnt)



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | AT140IRepr ³Autor ³ Rodrigo Toledo			   |Data ³ 18/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Carrega na MarkBrowse os arquivos NF-e com inconsistencias para  ³±±   
±±³          | que o usuario possa reprocessar novamente.						³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³Retorno   ³ Nil                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ AT140IRepr                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

Static Function AT140IRepr()
Local aFiles    := {}
Local nX	    := 0
Local oFullXML  := NIL
Local cError    := ""
Local cWarning  := ""
Local aArquivo	:= {}
Local alSize    := MsAdvSize() 
Local lProc		:= .F.
Local aHeadCols := {" ",STR0118,STR0119,STR0120,STR0121} //"Arquivo","Documento","Serie","Razão Social"
Local oBrowse   := {}
Local oOK := LoadBitmap(GetResources(),'LBOK')
Local oNO := LoadBitmap(GetResources(),'LBNO')
Local cXMLOri	:= ""
Local cXMLEncod := ""
Local nHandle	:= 0
Local nLength	:= 0
Local cStrXML	:= ""
Local nPosPesq	:= 0

Private opDlgRepr   := NIL 
	
aFiles := Directory("\" +DIRXML +DIRERRO +"*.xml")
For nX := 1 To Len(aFiles)
	nHandle := FOpen(DIRXML +DIRERRO +aFiles[nX,1])
	nLength := FSeek(nHandle,0,FS_END)
	FSeek(nHandle,0)
	If nHandle > 0
		FRead(nHandle, cXMLOri, nLength)
		FClose(nHandle)
		If !Empty(cXMLOri)
			If SubStr(cXMLOri,1,1) != "<"
				nPosPesq := At("<",cXMLOri)
				cXMLOri  := SubStr(cXMLOri,nPosPesq,Len(cXMLOri))		// Remove caracteres estranhos antes da abertura da tag inicial do arquivo
			EndIf
		EndIf
		cXMLEncod := EncodeUtf8(cXMLOri)

		// Verifica se o encode ocorreu com sucesso, pois alguns caracteres especiais provocam erro na funcao de encode, neste caso e feito o tratamento pela funcao A140IRemASC
		If Empty(cXMLEncod)
			cStrXML := cXMLOri
			cXMLOri := A140IRemASC(cStrXML)
			cXMLEncod := EncodeUtf8(cXMLOri)
		EndIf
		If Empty(cXMLEncod)
			cXMLEncod := cXMLOri
		EndIf
	EndIf
	If !Empty(cXMLEncod)
		oFullXML := XmlParser(cXMLEncod,"_",@cError,@cWarning)
	EndIf
	//-- Se nao houver Erro na sintaxe do XML adiciona no array
	If !Empty(oFullXML) .And. Empty(cError) .And. ValType(XmlChildEx(oFullXML,"_NFEPROC")) == "O" .And. Trim(oFullXML:_NFEPROC:_NFE:_INFNFE:_DEST:_CNPJ:Text) == Trim(SM0->M0_CGC)
		aAdd(aArquivo,{})
		aAdd(aArquivo[Len(aArquivo)],.F.) //Nome do arquivo
		aAdd(aArquivo[Len(aArquivo)],aFiles[nX,1]) //Nome do arquivo
		Aadd(aArquivo[Len(aArquivo)],StrZero(Val(AllTrim(oFullXML:_NFEPROC:_NFE:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1]))  //Numero do Doc.
		Aadd(aArquivo[Len(aArquivo)],PadR(oFullXML:_NFEPROC:_NFE:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])) //Serie Doc.
		Aadd(aArquivo[Len(aArquivo)],PadR(oFullXML:_NFEPROC:_NFE:_InfNfe:_Emit:_xNome:Text,TamSX3("A2_NOME")[1])) //Razao Social do fornecedir*/
	EndIf	
	// ------------------------------------------------------------------------------------------ //
	// Limpa o Objeto: oFullXMl Conforme orientado pelo Framework, se faz necessário a utilização //
	// do DesClassIntf para que o Objeto realmente seje limpo.                                    //
	// Caso contrário, em situações onde existir um grande numero de XMLS Parseados, ocorrera a   //
	// mensagem: XML dynamic Nodes Overflow                                                       //
	// Antes de executar o comando: DesClassIntf, coloque o objeto como NIL                       //
	// ------------------------------------------------------------------------------------------ //
   	oFullXML:=Nil
	DelClassIntf()   
Next nX
	
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	 
	// |  CAMPOS PARA TAB TEMP. |	
   	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
   	
   	DEFINE MSDIALOG opDlgRepr TITLE STR0117 From alSize[1],alSize[2] to alSize[1]+450,alSize[2]+797 PIXEL //"Reprocessar arquivos (NF-e)" 
   	
	aItems:= {STR0155,STR0154} //'DOCUMENTOS COM ERROS' 'DOCUMENTOS EXCLUÍDOS'
	cCombo:= aItems[1]
	oComboLin := TComboBox():New(211,130,{|u|if(PCount()>0,cCombo:=u,cCombo)},aItems,085,20,opDlgRepr,,{|| AT140IAtBr(@aArquivo,@oBrowse,@oOK,@oNO,cCombo)},,,,.T.,,,,,,,,,'cCombo')
	
	oBrowse := TCBrowse():New(01,01,400,205,,aHeadCols,,opDlgRepr,,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T.)
    oBrowse:SetArray(aArquivo)
    If Len(aArquivo) > 0
		oBrowse:bLine := { || {If(aArquivo[oBrowse:nAT,1],oOK,oNO),aArquivo[oBrowse:nAt,02],aArquivo[oBrowse:nAt,03],aArquivo[oBrowse:nAt,04],aArquivo[oBrowse:nAt,05]}}
    Else
    	Aviso(STR0019,STR0116,{STR0004}) //"Atencao"#"Não existem arquivos com erros para serem reprocessados."#"OK"
    EndIf
    // Marca a coluna no duplo click do mouse
    oBrowse:bLDblClick := {|| aArquivo[oBrowse:nAt][1] := !aArquivo[oBrowse:nAt][1], oBrowse:DrawSelect()}
	oBrowse:Refresh()
	oTButMarDe := TButton():New( alSize[1]+210, alSize[2]+5, STR0126,opDlgRepr,{|| AT140IMarc(@aArquivo,@oBrowse)},50,11,,,.F.,.T.,.F.,,.F.,,,.F.) //"Marca/Desmarca"
	oTButPesqu := TButton():New( alSize[1]+210, alSize[2]+60, STR0129,opDlgRepr,{|| AT140IPesq(@aArquivo,@oBrowse)},50,11,,,.F.,.T.,.F.,,.F.,,,.F.) //"Pesquisar"
	DEFINE SBUTTON FROM alSize[1]+210,alSize[2]+330 TYPE 1 ACTION (eVal( {|| lProc := .T., opDlgRepr:End()})) ENABLE Of opDlgRepr
	DEFINE SBUTTON FROM alSize[1]+210,alSize[2]+364 TYPE 2 ACTION opDlgRepr:End() ENABLE Of opDlgRepr
	
	ACTIVATE MSDIALOG opDlgRepr CENTERED

If Len(aArquivo) > 0	
	If lProc
		For nX := 1 To Len(aArquivo)                                             
			If aArquivo[nX,1]
				//-- Move arquivo para pasta new
				If cCombo $ STR0154
					Copy File &(DIRXML+DIRLIDO+aArquivo[nX,2]) To &(DIRXML+DIRALER+aArquivo[nX,2])
					FErase(DIRXML+DIRLIDO+aArquivo[nX,2])
				Else
					Copy File &(DIRXML+DIRERRO+aArquivo[nX,2]) To &(DIRXML+DIRALER+aArquivo[nX,2])
					FErase(DIRXML+DIRERRO+aArquivo[nX,2])
				EndIf
			EndIf
		Next nX  
	EndIf
EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AT140IMarc ³ Autor ³Rodrigo Toledo		³ Data ³19.07.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca todas as linhas com evento de clique no cabeçalho da ³±±
±±³			 ³ browse.											     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AT140IMarc()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA140I                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT140IMarc(aArquivo,oBrowse)

If aScan(aArquivo, {|x| !x[1] .And. x[2] <> "P"}) > 0	
	aEval(@aArquivo, {|x| IF(x[2] <> "P", x[1] := .T., x[1] := .F.)})
Else
	aEval(@aArquivo, {|x| x[1] := .F.})
EndIf

oBrowse:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A140IPictºAutor  ³ Rodrigo Toledo     º Data ³  20/07/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna a picture de acordo com o tipo do fornecedor.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA140I                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A140IPict()
Return PicPes(Posicione("SA2",1,xFilial("SA2")+M->(DS_FORNEC+DS_LOJA),"A2_TIPO"))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | MATA140IRe ³Autor ³ Rodrigo Toledo			   |Data ³ 27/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Funcao responsavel por enviar os arquivos XML para o metodo      ³±±  
±±³			 | REMESSATOTVSCOLAB fazer a remessa para NEOGRID.				    ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±        
±±³Retorno   ³ NIL                                                              ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATA140I		                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/  
Function MATA140IRe()
Local cPathR	:= cGetFile("*.xml","XML File",1,"C:\",.T.,GETF_LOCALHARD,.F.,.T.)
Local cFile		:= cPathR
Local cXML		:= ""
Local lRet		:= .T.
Local lA140irem := ExistBlock("A140IREM")
Local oXml		:= Nil
Local cError    := ""
Local cWarning  := ""
Local nHandle	:= 0
Local nLength	:= 0

If !Empty(cPathR)
	While At("\",cFile) > 0
		cFile := Substr(cFile,At("\",cFile)+1)
	End    
	//Prepara o arquivo XML 
	nHandle := FOpen(cPathR)
	nLength := FSeek(nHandle,0,FS_END)
	FSeek(nHandle,0)
	If nHandle > 0
		FRead(nHandle, cXML, nLength)
		FClose(nHandle)
	EndIf

	If lA140irem                                    		
		oXml:=XmlParser(cXML,"_",@cError,@cWarning)
		lRet:=ExecBlock("A140IREM",.F.,.F.,{oXml,cError,cWarning})
		If ValType(lRet) != "L"
			lRet:=.T.
		EndIf
	EndIf
	If lRet	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama funcao MT140ITSS para fazer a remessa dos arquivos xml³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		MsgRun(STR0130,STR0131,{|| MT140ITSS(.T.,cFile,cXML)}) //"Aguarde, estabelecendo comunicação com TSS # Processando"
	EndIf
EndIf

Return( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AT140IPesqºAutor  ³Rodrigo Toledo      º Data ³  08/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza pesquisa na MBrowse                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA140I                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AT140IPesq(aItens, oBrwNFe)
Local aCboOrdens := {}
Local cOrdem     := ''
Local cCpoPesq   := Space(50)
Local lSeek      := .F.
Local nOrdem     := 1
Local nSeek      := 0
Local oDlgPesq
Local oCboOrdens
Local oCpoPesq

//--Adiciona as Ordens de Pesquisa...
AAdd( aCboOrdens, STR0118 ) //--"Arquivo"
AAdd( aCboOrdens, STR0119 ) //--"Documento"
AAdd( aCboOrdens, STR0120 ) //--"Serie"
AAdd( aCboOrdens, STR0121 ) //--"Razao Social"

Define MSDialog oDlgPesq Title STR0129 From 00,00 To 100,490 Pixel //--"Pesquisar"

@ 05,05 ComboBox oCboOrdens Var cOrdem Items aCboOrdens Size 206,36 Pixel Of oDlgPesq On Change (nOrdem := oCboOrdens:nAT)
@ 22,05 MSGet oCpoPesq Var cCpoPesq Picture '@!' Size 206,10 Pixel Of oDlgPesq
Define SButton From 05,215 Type 1 Of oDlgPesq Enable Action ( lSeek := .T., oDlgPesq:End() )	
Define SButton From 20,215 Type 2 Of oDlgPesq Enable Action ( lSeek := .F., oDlgPesq:End() )

Activate MSDialog oDlgPesq Center

If lSeek
	cCpoPesq := AllTrim( cCpoPesq )
	If nOrdem == 1
		//--Arquivo
		ASort( aItens,,,{|x,y| x[2] < y[2]} )
		nSeek := AScan( aItens, {|x| AllTrim(x[2]) == cCpoPesq } )	
	ElseIf nOrdem == 2
		//--Documento
		ASort( aItens,,,{|x,y| x[3] < y[3]} )
		nSeek := AScan( aItens, {|x| Left( x[3], Len( cCpoPesq ) ) == cCpoPesq } )
	ElseIf nOrdem == 3
		//--Serie
		ASort( aItens,,,{|x,y| x[4] < y[4]} )
		nSeek := AScan( aItens, {|x| AllTrim(x[4])== cCpoPesq } )
	ElseIf nOrdem == 4
		//--Razao Social
		ASort( aItens,,,{|x,y| x[5] < y[5]} )
		nSeek := AScan( aItens, {|x| AllTrim(x[5]) == cCpoPesq } )
	EndIf
	If	nSeek > 0
		oBrwNfe:nAT := nSeek
	EndIf
	oBrwNfe:Refresh()
	oBrwNfe:SetFocus()
EndIf
Return

/*/						
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX5³ Autor ³ Rodrigo Toledo		³ Data ³30/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusão dos eventos 052 e 053 para o TOTVS COLABORACAO    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA140I			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX5()
Local aArea := GetArea() 
Local aRegX5 := {}

aAdd(aRegX5,{xFilial("SX5"),"E3","052","Aviso de inconsistências da NF-e [TOTVS COLABORAÇÃO]",;
								   "Notificación de las inconsistencias de importación NF-e [TOTVS COLABORACIÓN]",;
									"Notice of NF-e importation inconsistencies [TOTVS COLLABORATION]"})
									
aAdd(aRegX5,{xFilial("SX5"),"E3","053","NF-e disponíveis [TOTVS COLABORAÇÃO]",;
                                   "NF-e disponibles [TOTVS COLABORACIÓN]",;
                                   "NF-e available [TOTVS COLLABORATION]"})
                                   	
dBSelectArea("SX5")
If DbSeek(xFilial("SX5")+"E3049") .And. AllTrim(X5_DESCRI) == "Aviso de inconsitências NF-e [TOTVS Colaboração]"
	RecLock("SX5",.F.)
	DbDelete()
	MsUnlock()
	
	RecLock("SX5",.T.)
	REPLACE X5_FILIAL WITH aRegX5[1][1]
	REPLACE X5_TABELA WITH aRegX5[1][2]
	REPLACE X5_CHAVE WITH aRegX5[1][3]
	REPLACE X5_DESCRI WITH aRegX5[1][4]
	REPLACE X5_DESCSPA WITH aRegX5[1][5]
	REPLACE X5_DESCENG WITH aRegX5[1][6]
	MsUnlock()
	
	//Altera o evento 049 para o 052 na tabela SAN
	SAN->(DbSetOrder(3))
	If SAN->(MsSeek(xFilial("SAN")+"049"))
		RecLock("SAN",.F.)
		REPLACE AN_EVENTO WITH "052"
		MsUnlock()
	EndIf
ElseIf !DbSeek(xFilial("SX5")+"E3052")
	RecLock("SX5",.T.)
	REPLACE X5_FILIAL WITH aRegX5[1][1]
	REPLACE X5_TABELA WITH aRegX5[1][2]
	REPLACE X5_CHAVE WITH aRegX5[1][3]
	REPLACE X5_DESCRI WITH aRegX5[1][4]
	REPLACE X5_DESCSPA WITH aRegX5[1][5]
	REPLACE X5_DESCENG WITH aRegX5[1][6]
	MsUnlock()	
EndIf

If DbSeek(xFilial("SX5")+"E3050") .And. AllTrim(X5_DESCRI) == "NF-e disponíveis [TOTVS Colaboração]"
	RecLock("SX5",.F.)
	DbDelete()
	MsUnlock()
	
	RecLock("SX5",.T.)
	REPLACE X5_FILIAL WITH aRegX5[2][1]
	REPLACE X5_TABELA WITH aRegX5[2][2]
	REPLACE X5_CHAVE WITH aRegX5[2][3]
	REPLACE X5_DESCRI WITH aRegX5[2][4]
	REPLACE X5_DESCSPA WITH aRegX5[2][5]
	REPLACE X5_DESCENG WITH aRegX5[2][6]
	MsUnlock()
	
	//Altera o evento 050 para o 053 na tabela SAN
	SAN->(DbSetOrder(3))
	If SAN->(MsSeek(xFilial("SAN")+"050"))
		RecLock("SAN",.F.)
		REPLACE AN_EVENTO WITH "053"
		MsUnlock()
	EndIf		
ElseIf !DbSeek(xFilial("SX5")+"E3053")
	RecLock("SX5",.T.)
	REPLACE X5_FILIAL WITH aRegX5[2][1]
	REPLACE X5_TABELA WITH aRegX5[2][2]
	REPLACE X5_CHAVE WITH aRegX5[2][3]
	REPLACE X5_DESCRI WITH aRegX5[2][4]
	REPLACE X5_DESCSPA WITH aRegX5[2][5]
	REPLACE X5_DESCENG WITH aRegX5[2][6]
	MsUnlock()
EndIf	

RestArea(aArea)
Return

/*/						
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3³ Autor ³ Rodrigo Toledo Silva  ³ Data ³04/10/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Correcao na coluna X3_RELACAO da tabela SDS 			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA140I			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX3()
Local aArea := GetArea() 

dbSelectArea('SX3')
dbSetOrder(2)

If DbSeek("DS_NOMEFOR") .And. (AllTrim(SX3->X3_RELACAO) <> "A140IBusFC(SDS->DS_TIPO)" .Or. SX3->X3_DESCRIC == "Nome do Fornecedor")
	Reclock("SX3",.F.)
	REPLACE X3_TAMANHO  WITH TamSX3("A2_NOME")[1]
	REPLACE X3_DESCRIC 	WITH 'Nome Fornecedor/Cliente'
	REPLACE X3_DESCSPA 	WITH 'Nome Proveedor/Cliente'
	REPLACE X3_DESCENG 	WITH 'Nome Customer/Supplier'  
	REPLACE X3_RELACAO  WITH 'A140IBusFC(SDS->DS_TIPO)'
	REPLACE X3_BROWSE   WITH 'S'
	REPLACE X3_VISUAL   WITH 'V'
	REPLACE X3_CONTEXT  WITH 'V'
	REPLACE X3_WHEN  	WITH ''
	MsUnlock()
		
	PutSX1Help("PDS_NOMEFOR",;
		{"Nome do fornecedor/cliente."},;
		{"Nombre del proveedor/cliente."},;
		{"Supplier/Customer name."},;		
		.T.)
		
EndIf

If DbSeek("DS_FORNEC") .And. SX3->X3_TITULO == "Fornecedor"
	Reclock("SX3",.F.)
	REPLACE X3_TITULO 	WITH 'Forn/Cliente'
	REPLACE X3_TITSPA 	WITH 'Prov/Cliente'
	REPLACE X3_TITENG 	WITH 'Sup/Cust'
	REPLACE X3_DESCRIC 	WITH 'Codigo do Forn/Cliente'
	REPLACE X3_DESCSPA 	WITH 'Codigo de Prov/Cliente'
	REPLACE X3_DESCENG 	WITH 'Supplier/Customer Code'
	MsUnlock()
	
	PutSX1Help("PDS_FORNEC",;
		{"Código identificador do fornecedor"," ou cliente."},;
		{"Código de identificación del proveedor", " o cliente."},;
		{"SIdentification code of supplier"," or client."},;
		.T.)					
EndIf

If DbSeek("DS_LOJA") .And. SX3->X3_DESCRIC == "Loja"
	Reclock("SX3",.F.)
	REPLACE X3_DESCRIC 	WITH 'Loja do Forn/Cliente'
	REPLACE X3_DESCSPA 	WITH 'Tienda de Prov/Cliente'
	REPLACE X3_DESCENG 	WITH 'Supplier/Customer Store'
	MsUnlock()
EndIf

If DbSeek("DS_CNPJ") .And. SX3->X3_DESCRIC == "CNPJ do Fornecedor"
	Reclock("SX3",.F.)
	REPLACE X3_TITULO 	WITH 'CNPJ For/Cli'
	REPLACE X3_TITSPA 	WITH 'CNPJ Pro/Cli'
	REPLACE X3_TITENG 	WITH 'CNPJ Cus/Sup'
	REPLACE X3_DESCRIC 	WITH 'CNPJ Fornecedor/Cliente'
	REPLACE X3_DESCSPA 	WITH 'CNPJ Proveedor/Cliente'
	REPLACE X3_DESCENG 	WITH 'CNPJ Customer/Supplier'          
	MsUnlock()
	
	PutSX1Help("PDS_CNPJ",;
		{"CNPJ do Fornecedor/Cliente."},;
		{"CNPJ del Proveedor/Cliente."},;
		{"Supplier/Customer CNPJ (Legal Entity Registration Number)."},;
		.T.)
ElseIf DbSeek("DS_CNPJ") .And. AllTrim(SX3->X3_PICTVAR) == 'CPNJPict()' 
	Reclock("SX3",.F.)
	REPLACE X3_PICTVAR	WITH 'A140IPict()'
	MsUnlock()
EndIf

If DbSeek("DT_NFORI")
	If (AllTrim(X3_VALID) $ "NaoVazio()")
		Reclock("SX3",.F.)
		REPLACE X3_VALID WITH ("IIF(FindFunction("+'"NFORIValid"'+"),NFORIValid(),A140IValNF())")
		MsUnlock()
	EndIf
EndIf

If DbSeek("DT_ITEMORI")
	If !(AllTrim(X3_VALID) $ "IIF(FindFunction("+'"NFORIValid"'+"),NFORIValid(),A140IValNF())")
		Reclock("SX3",.F.)
		REPLACE X3_VALID WITH ("IIF(FindFunction("+'"NFORIValid"'+"),NFORIValid(),A140IValNF())")
		MsUnlock()
	EndIf
EndIf

RestArea(aArea)
Return         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A140IVlNFO ³ Autor ³Rodrigo Toledo Silva ³ Data ³10.04.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida nota origem quando o tipo da nota for compl. preco  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A140IVlNFO()		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ False caso ocorra algum problema na Valida‡„o.   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA140I                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A140IVlNFO()
Local lRet := .T.
Local nX   := 0

If SDS->DS_TIPO $ "C"
	For nX := 1 To Len(aCols)
		If Empty(aCols[nX,GDFieldPos("DT_NFORI")])
			Help(" ",1,"A100COMPIP")
			lRet := .F.
			Exit
		EndIf
	Next
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AT140IAtBr ³ Autor ³Rodrigo Toledo Silva ³ Data ³17.04.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca os arquivos antigos do diretorio OLD, e carregam 	  ³±±
±±³			 ³ novamente na browse para que os mesmos posteriormente sejam³±±
±±³			 ³ reprocessados pela rotina.							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AT140IAtBr(aArquivo,oBrowse)                               ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA140I                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT140IAtBr(aArquivo,oBrowse,oOK,oNO, cCombo)
Local aAreaSDS	:= SDS->(GetArea())
Local aFiles	:= {} 
Local nX		:= 0
Local cError    := ""
Local cWarning  := "" 
Local aArqBkp 	:= {}
Local lCheck	:= .F.   
Local oFullXML  := NIL
Local cXMLOri	:= ""
Local cXMLEncod := ""
Local nHandle	:= 0
Local nLength	:= 0

aArqBkp  := aClone(aArquivo)
aArquivo := {}
If cCombo $ STR0154
	SDS->(DbSetOrder(2))
	aFiles := Directory("\" +DIRXML +DIRLIDO +"*.xml")
	For nX := 1 To Len(aFiles)
		nHandle := FOpen(DIRXML +DIRLIDO +aFiles[nX,1])
		nLength := FSeek(nHandle,0,FS_END)
		FSeek(nHandle,0)
		If nHandle > 0
			FRead(nHandle, cXMLOri, nLength)
			FClose(nHandle)
			If !Empty(cXMLOri)
				If SubStr(cXMLOri,1,1) != "<"
					nPosPesq := At("<",cXMLOri)
					cXMLOri  := SubStr(cXMLOri,nPosPesq,Len(cXMLOri))		// Remove caracteres estranhos antes da abertura da tag inicial do arquivo
				EndIf
			EndIf
			cXMLEncod := EncodeUtf8(cXMLOri)

			// Verifica se o encode ocorreu com sucesso, pois alguns caracteres especiais provocam erro na funcao de encode, neste caso e feito o tratamento pela funcao A140IRemASC
			If Empty(cXMLEncod)
				cStrXML := cXMLOri
				cXMLOri := A140IRemASC(cStrXML)
				cXMLEncod := EncodeUtf8(cXMLOri)
			EndIf
		EndIf
		If !Empty(cXMLEncod)
			oFullXML := XmlParser(cXMLEncod,"_",@cError,@cWarning)
		EndIf
		//-- Se nao houver Erro na sintaxe do XML adiciona no array
		If !Empty(oFullXML) .And. Empty(cError) .And. ValType(XmlChildEx(oFullXML,"_NFEPROC")) == "O" .And. Trim(oFullXML:_NFEPROC:_NFE:_INFNFE:_DEST:_CNPJ:Text) == Trim(SM0->M0_CGC)
			If SDS->(!DbSeek(xFilial("SDS")+Right(AllTrim(oFullXML:_NFEPROC:_NFE:_InfNfe:_Id:Text),44)))
				aAdd(aArquivo,{})
				aAdd(aArquivo[Len(aArquivo)],.F.) //Nome do arquivo
				aAdd(aArquivo[Len(aArquivo)],aFiles[nX,1]) //Nome do arquivo
				Aadd(aArquivo[Len(aArquivo)],StrZero(Val(AllTrim(oFullXML:_NFEPROC:_NFE:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1]))  //Numero do Doc.
				Aadd(aArquivo[Len(aArquivo)],PadR(oFullXML:_NFEPROC:_NFE:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])) //Serie Doc.
				Aadd(aArquivo[Len(aArquivo)],PadR(oFullXML:_NFEPROC:_NFE:_InfNfe:_Emit:_xNome:Text,TamSX3("A2_NOME")[1])) //Razao Social do fornecedir*/
			EndIf
		EndIf 
		oFullXML:=Nil	
		DelClassIntf()
	Next nX	
Else  
	aFiles := Directory("\" +DIRXML +DIRERRO +"*.xml")
	For nX := 1 To Len(aFiles)
		nHandle := FOpen(DIRXML +DIRERRO +aFiles[nX,1])
		nLength := FSeek(nHandle,0,FS_END)
		FSeek(nHandle,0)
		If nHandle > 0
			FRead(nHandle, cXMLOri, nLength)
			FClose(nHandle)
			If !Empty(cXMLOri)
				If SubStr(cXMLOri,1,1) != "<"
					nPosPesq := At("<",cXMLOri)
					cXMLOri  := SubStr(cXMLOri,nPosPesq,Len(cXMLOri))		// Remove caracteres estranhos antes da abertura da tag inicial do arquivo
				EndIf
			EndIf
			cXMLEncod := EncodeUtf8(cXMLOri)
			// Verifica se o encode ocorreu com sucesso, pois alguns caracteres especiais provocam erro na funcao de encode, neste caso e feito o tratamento pela funcao A140IRemASC
			If Empty(cXMLEncod)
				cStrXML := cXMLOri
				cXMLOri := A140IRemASC(cStrXML)
				cXMLEncod := EncodeUtf8(cXMLOri)
			EndIf
		EndIf
		If !Empty(cXMLEncod)
			oFullXML := XmlParser(cXMLEncod,"_",@cError,@cWarning)
		EndIf
		//-- Se nao houver Erro na sintaxe do XML adiciona no array
		If !Empty(oFullXML) .And. Empty(cError) .And. ValType(XmlChildEx(oFullXML,"_NFEPROC")) == "O" .And. Trim(oFullXML:_NFEPROC:_NFE:_INFNFE:_DEST:_CNPJ:Text) == Trim(SM0->M0_CGC)
			aAdd(aArquivo,{})
			aAdd(aArquivo[Len(aArquivo)],.F.) //Nome do arquivo
			aAdd(aArquivo[Len(aArquivo)],aFiles[nX,1]) //Nome do arquivo
			Aadd(aArquivo[Len(aArquivo)],StrZero(Val(AllTrim(oFullXML:_NFEPROC:_NFE:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1]))  //Numero do Doc.
			Aadd(aArquivo[Len(aArquivo)],PadR(oFullXML:_NFEPROC:_NFE:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])) //Serie Doc.
			Aadd(aArquivo[Len(aArquivo)],PadR(oFullXML:_NFEPROC:_NFE:_InfNfe:_Emit:_xNome:Text,TamSX3("A2_NOME")[1])) //Razao Social do fornecedir*/
		EndIf
		oFullXML:=Nil
		DelClassIntf()
	Next nX
Endif

If Len(aArquivo) < 1
	Aviso(STR0019,STR0165 ,{STR0004}) //"Atencao"#"Não há documentos excluídos para serem reprocessados."#"OK"
	aArquivo  := {}
EndIf

oBrowse:SetArray(aArquivo)
oBrowse:bLine := { || {If(aArquivo[oBrowse:nAT,1],oOK,oNO),aArquivo[oBrowse:nAt,02],aArquivo[oBrowse:nAt,03],aArquivo[oBrowse:nAt,04],aArquivo[oBrowse:nAt,05]}}
oBrowse:Refresh()

RestArea(aAreaSDS)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | MATA140I	  ³Autor ³ Rodrigo Toledo Silva		   |Data ³ 09/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Busca o nome do cliente quando o tipo da nota for devolucao ou   ³±±   
±±³			 | beneficiamento caso contrario busca o nome do fornecedor.   		³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³Parametros³ cTipoNF = Tipo da Nota fiscal (SDS->DS_TIPO)                     ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³Retorno   ³ Nome do fornecedor/cliente                                       ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATA140	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

Function A140IBusFC(cTipoNF)
Local aArea	  := GetArea()
Local cNomeFC := ""
                                          
If cTipoNF $ "DB"
	cNomeFC := Posicione("SA1",1,xFilial("SA1")+SDS->(DS_FORNEC+DS_LOJA),"A1_NOME")
Else
	cNomeFC := Posicione("SA2",1,xFilial("SA2")+SDS->(DS_FORNEC+DS_LOJA),"A2_NOME")
EndIf

RestArea(aArea)
Return (cNomeFC)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | A140IValNF ³Autor ³ Rodrigo Toledo Silva		   |Data ³ 02/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Valida o preenchimento da NF de Origem quando a nota for Dev.    ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±     
±±³Retorno   ³ lRet                                    							³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ MATA140I	                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

Function A140IValNF()
Local lRet 	   	 := .T.
Local cCampo   	 := ReadVar() 
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())

If SDS->DS_TIPO == "D"
	SF2->(dbSetOrder(1))
	If cCampo == "M->DT_NFORI" .And. !Empty(AllTrim(M->DT_NFORI))
		If !SF2->(dbSeek(xFilial("SF2")+M->DT_NFORI))
			Aviso(STR0019,STR0204,{STR0004})
			lRet := .F.
		Else   
			aCols[n,GdFieldPos("DT_SERIORI")] := CriaVar("DT_SERIORI",.F.)
			aCols[n,GdFieldPos("DT_ITEMORI")] := CriaVar("DT_ITEMORI",.F.)
		EndIf
	ElseIf cCampo == "M->DT_SERIORI"
		If !Empty(AllTrim(M->DT_SERIORI))
			If Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				Aviso(STR0019,STR0206,{STR0004})
				lRet := .F.
			ElseIf !Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				If !SF2->(dbSeek(xFilial("SF2")+aCols[n,GdFieldPos("DT_NFORI")]+M->DT_SERIORI))
					Aviso(STR0019,STR0204,{STR0004})
					lRet := .F.
				EndIf
			EndIf
		EndIf
	ElseIf cCampo == "M->DT_ITEMORI"
		If !Empty(AllTrim(M->DT_ITEMORI))
			If Val(M->DT_ITEMORI) > 0
				M->DT_ITEMORI := PADL(Val(M->DT_ITEMORI),2,"0")
			EndIf
			If Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				Aviso(STR0019,STR0206,{STR0004})
				lRet := .F.
			ElseIf !Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				DbSelectArea("SF2")
				DbSetOrder(1)
				MsSeek(xFilial("SF2")+aCols[n,GdFieldPos("DT_NFORI")]+aCols[n,GdFieldPos("DT_SERIORI")] )
	
				dbSelectArea("SD2")
				dbSetOrder(3)
				If !MsSeek(xFilial('SD2')+aCols[n,GdFieldPos("DT_NFORI")]+aCols[n,GdFieldPos("DT_SERIORI")]+SF2->F2_CLIENTE+SF2->F2_LOJA+aCols[n,GdFieldPos("DT_COD")]+M->DT_ITEMORI)
					Aviso(STR0019,STR0204,{STR0004})
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
ElseIf SDS->DS_TIPO == "C"
	SF1->(dbSetOrder(1))
	If cCampo == "M->DT_NFORI" .And. !Empty(AllTrim(M->DT_NFORI))
		If !SF1->(dbSeek(xFilial("SF1")+M->DT_NFORI))
			Aviso(STR0019,STR0204,{STR0004})
			lRet := .F.
		Else   
			aCols[n,GdFieldPos("DT_SERIORI")] := CriaVar("DT_SERIORI",.F.)
			aCols[n,GdFieldPos("DT_ITEMORI")] := CriaVar("DT_ITEMORI",.F.)
		EndIf
	ElseIf cCampo == "M->DT_SERIORI"
		If !Empty(AllTrim(M->DT_SERIORI))
			If Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				Aviso(STR0019,STR0206,{STR0004})
				lRet := .F.
			ElseIf !Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				If !SF1->(dbSeek(xFilial("SF1")+aCols[n,GdFieldPos("DT_NFORI")]+M->DT_SERIORI))
					Aviso(STR0019,STR0204,{STR0004})
					lRet := .F.
				EndIf
			EndIf
		EndIf
	ElseIf cCampo == "M->DT_ITEMORI"
		If !Empty(AllTrim(M->DT_ITEMORI))
			If Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				Aviso(STR0019,STR0206,{STR0004})
				lRet := .F.
			ElseIf !Empty(AllTrim(aCols[n,GdFieldPos("DT_NFORI")]))
				DbSelectArea("SF1")
				DbSetOrder(1)
				MsSeek(xFilial("SF1")+aCols[n,GdFieldPos("DT_NFORI")]+aCols[n,GdFieldPos("DT_SERIORI")] )
	
				dbSelectArea("SD1")
				dbSetOrder(1)
				If !MsSeek(xFilial('SD1')+aCols[n,GdFieldPos("DT_NFORI")]+aCols[n,GdFieldPos("DT_SERIORI")]+SF1->F1_FORNECE+SF1->F1_LOJA+aCols[n,GdFieldPos("DT_COD")]+M->DT_ITEMORI)
					Aviso(STR0019,STR0204,{STR0004})
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaSD1)
RestArea(aAreaSF1)
RestArea(aAreaSD2)
RestArea(aAreaSF2)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpXML_NFsºAutor  ³Leonardo Quintania  º Data ³  10/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para leitura de XMLs de NFs no diretorio de downloadº±±
±±º			 ³ e geracao da nota fiscal					  			  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COMXCOL			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpXML_NFs(cFile,lJob,aProc,aErros,oFullXML,aErroERP,aFilDest)

Local cXML      	:= ""
Local cError     	:= ""
Local cWarning   	:= ""
Local cCGCTT		:= ""
Local cCGCTP		:= ""
Local cCodigo 		:= ""
Local cLoja			:= ""
Local cNomeFor		:= ""
Local cCodServ		:= ""
Local cMunServ	:= "" 
Local cDescServ	:= ""  
Local cDoc			:= ""
Local cSerie		:= ""   
Local cRPS			:= ""
Local cCodNFE		:= ""
Local cHrEmis		:= ""
Local cFilSeek		:= ""
Local cNFsVersao	:= ""
Local cUFTom		:= ""
Local cQry			:= ""
Local cFiltro		:= ""
Local dDtEmis		:= StoD("")
Local nX			:= 0
Local nY			:= 0
Local nQtdCNPJ		:= 0
Local lProces    	:= .T.
Local lDelFile		:= .T.
Local lMovSolu		:= .F.
Local aItens     	:= {}
Local aHeadSDS		:= {}
Local aItemSDT		:= {}
Local aSm0			:= FWLoadSM0()
Local lNewColab		:= Findfunction("ColUsaColab") .And. ColUsaColab('6')
Local lSoluConf		:= SuperGetMV("MV_XMLSOLU",.F.,.F.)

Private lMsErroAuto	:= .F.

Default lJob   	 	:= .T.
Default cFile		:= ""
Default aProc		:= {}
Default aErros		:= {}
Default aErroErp	:= {}
Default oFullXML	:= NIL
Default aFilDest	:= {"","","","",""}

If !lNewColab
	If !File(DIRXML +If(Empty(aFilDest[1]),DIRALER,DIRSOLU) +cFile)
		If !lJob
			Aviso(STR0082,STR0083 +cFile +STR0084,{STR0004},2,"ImpXML_NFs") //"Erro"#"Arquivo "#" inexistente."#"OK"
		EndIf
		lProces := .F.
	Endif
Endif

If lProces
	If !lNewColab
		cXML := MemoRead(DIRXML +If(Empty(aFilDest[1]),DIRALER,DIRSOLU) +cFile) // Converte o arquivo em TXT
		oFullXML := XmlParserFile(DIRXML +If(Empty(aFilDest[1]),DIRALER,DIRSOLU) + cFile,"_",@cError,@cWarning) //Converte o TXT em um objeto XML		
	Endif
	//-- Verifica erro na sintaxe do XML
	If Empty(oFullXML) .Or. !Empty(cError)
		If lJob
			aAdd(aErros,{cFile,STR0101+cError,STR0102}) //"Erro de sintaxe no arquivo XML: "#"Entre em contato com o emissor do documento e comunique a ocorrência."
		Else
			Aviso(STR0082,cError,{STR0004},2,"ImpXML_NFs") //"Erro"#"OK"
		EndIf			
		lProces := .F.
	Else
		If lNewColab .Or. ValType(XmlChildEx(oFullXML,"_TOTVSMESSAGE")) <> "O"
			oFullXML	:= XmlChildEx(oFullXML,"_PROCNEOGRIDNFSE")
		Else
			oFullXML	:= XmlChildEx(oFullXML:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT,"_PROCNEOGRIDNFSE")   
		Endif
		cCGCTT		:= oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_TOMADOR:_CNPJTOM:TEXT
		cCGCTP		:= oFullXML:_NEOGRID:_RETNEOGRIDNFSE:_CNPJPREST:TEXT
	EndIf

	If lNewColab 
 		aDirFilial := DirFilial(cFile,cCGCTT,"",lJob)
 		If !aDirFilial[1]
 			If !aDirFilial[2]
				If !lJob
					Aviso(STR0082,STR0085,{STR0004},2,"ImpXML_NFe")	//"Erro"#""Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente." "#"OK"
				Else
					aAdd(aErros,{cFile,"COM002 - " + STR0218,STR0219}) // Nao foi localizada nenhuma empresa/filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de inconsistencias.
					aAdd(aErroErp,{cFile,"COM002"})
				EndIf
				lProces:= .F.
 			Else
 				lProces  := .F.
 			Endif
		Endif
	Else

		// Verifica se existe mais de uma filial com mesmo CNPJ, neste caso a validação para importação da nota será feita pela inscricao estadual
		For nX := 1 To Len(aSm0)
			If cCGCTT $ aSm0[nX][SM0_CGC]
				nQtdCNPJ++
			EndIf
		Next nX
	
		If lSoluConf .And. Empty(aFilDest[1])
			aFilDest := A140IConfl(oFullXML,cCGCTP,cCGCTT,,,,.T.,,aSM0)
		EndIf
	
		If !(SM0->M0_CGC $ cCGCTT) .And. nQtdCNPJ <= 1	//CONSULTA SE O CNPJ DA FILIAL FAZ PARTE DA TAG TOMADOR
			//Nao processa XML de outra empresa/filial
			If !lJob
				Aviso(STR0082,STR0085,{STR0004},2,"ImpXML_NFs") //"Erro"#""Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente." "#"OK"
			Else
				lDelFile := .F.
			EndIf
			aAdd(aErroErp,{cFile,"COM002"})
			lProces  := .F.
		ElseIf nQtdCNPJ > 1
			If Empty(aFilDest[1])
				//Nao processa XML de outra empresa/filial
				If !lJob
					Aviso(STR0082,STR0085,{STR0004},2,"ImpXML_NFs") //"Erro"#""Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente." "#"OK"
				Else
					lDelFile := .F.
				EndIf
				aAdd(aErroErp,{cFile,"COM002"})
				lProces  := .F.
				If lSoluConf .And. nQtdCNPJ > 1
					aAdd(aErros,{cFile,STR0220,STR0221}) // Foi encontrada mais de uma filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de solucao de conflitos.
					lMovSolu := .T.
				EndIf
			EndIf
		EndIf  
	EndIf   
Endif
	
If lProces
	SA2->(dbSetOrder(3))
	cFilSeek := A140IFSeek("SA2",aFilDest)
	If !SA2->(dbSeek(cFilSeek+AllTrim(cCGCTP)))  
		//Verifica se está cadastrado o prestador de servico
		If !lJob
			Aviso(STR0082,STR0208,{STR0004},2,"ImpXML_NFs") //"Erro"#""Este XML possui um prestador de serviço que não está cadastrado na empresa/filial corrente." "#"OK"
		Else
			aAdd(aErros,{cFile,"COM007 - " + STR0040 +oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_PRESTADOR:_RSOCIALPREST:TEXT  +" [" + Transform(cCGCTP,"@R 99.999.999/9999-99") +"] "+ STR0109, STR0110}) //"Fonecedor"#"inexistente na base."#"Gere cadastro para este fornecedor."
		EndIf
		aAdd(aErroErp,{cFile,"COM007"})
		lProces  := .F.	              
	Else
		cCodigo :=	SA2->A2_COD
		cLoja	:=	SA2->A2_LOJA   
		cNomeFor:=	SA2->A2_NOME
	EndIf      
EndIf
	
If lProces
	
	If ValType(XmlChildEx(oFullXML:_NEOGRID:_RETNEOGRIDNFSE,"_NNFSE")) == "O"
		
		cDoc	:= StrZero(Val(AllTrim(oFullXML:_NEOGRID:_RETNEOGRIDNFSE:_NNFSE:TEXT)),TamSx3("F1_DOC")[1])
		cSerie	:= Replicate(" ", TamSx3("F1_SERIE")[1])
	
		If ValType(XmlChildEx(oFullXML:_NEOGRID:_RETNEOGRIDNFSE,"_DTEMISNFSE")) == "O"
			dDtEmis	:= StoD(StrTran(AllTrim(oFullXML:_NEOGRID:_RETNEOGRIDNFSE:_DTEMISNFSE:TEXT),"-",""))
			cHrEmis	:= Substr(oFullXML:_NEOGRID:_RETNEOGRIDNFSE:_DTEMISNFSE:TEXT,12)
		Else
			If !lJob
				Aviso(STR0082,STR0240,{STR0004},2,"ImpXML_NFs") //Erro#Tag _DTEMISNFSE não encontrada#OK 
			Else
				aAdd(aErros,{cFile,"COM034 - " + STR0240,STR0241})//Tag _DTEMISNFSE não encontrada#Verificar com quem originou o XML.
			EndIf
			aAdd(aErroErp,{cFile,"COM034"})
			lProces := .F.
		Endif

		If ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_TOMADOR,"_UFTOM")) == "O" .And.;
			!Empty(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_TOMADOR:_UFTOM:TEXT)
			cUFTom := oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_TOMADOR:_UFTOM:TEXT
		Else
			If !lJob
				Aviso(STR0082,STR0243,{STR0004},2,"ImpXML_NFs") //Erro#Tag _UFTOM nao encontrada#OK 
			Else
				aAdd(aErros,{cFile,"COM038 - " + STR0243,STR0241})//Tag _UFTOM nao encontrada#Verificar com quem originou o XML.
			EndIf
			aAdd(aErroErp,{cFile,"COM038"})
			lProces := .F.
		EndIf

		If lProces .And. ValType(XmlChildEx(oFullXML:_NEOGRID:_RETNEOGRIDNFSE,"_NRPS")) == "O"
			cRPS := Alltrim(oFullXML:_NEOGRID:_RETNEOGRIDNFSE:_NRPS:TEXT)		
		Endif
		
		If lProces .And. ValType(XmlChildEx(oFullXML:_NEOGRID:_RETNEOGRIDNFSE,"_CVERIFICANFSE")) == "O"
			cCodNFE := Alltrim(oFullXML:_NEOGRID:_RETNEOGRIDNFSE:_cVerificaNFSe:TEXT)
		Endif		 
	Else
		If !lJob
			Aviso(STR0082,STR0242,{STR0004},2,"ImpXML_NFs") //Erro#Tag _NNFSE não encontrada#OK
		Else
			aAdd(aErros,{cFile,"COM035 - " + STR0242,STR0241}) //Tag _NNFSE não encontrada#Verificar com quem originou o XML.
		EndIf
		aAdd(aErroErp,{cFile,"COM035"})
		lProces	 := .F.
	Endif
	
	If lProces
		DbSelectArea("SDS")
		SDS->(DbSetOrder(1))
		cFilSeek := A140IFSeek("SDS",aFilDest)
		If (SDS->(DbSeek(cFilSeek+cDoc+cSerie+cCodigo+cLoja)))//Filial + RPS + SERIE RPS + FORNECEDOR + LOJA  
			lProces	 := .F.
		EndIf
	Endif
EndIf	    

If lProces    
  
  	// Codigo de servico 
	If ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO,"_ITEMLISTASERV")) == "O" .And. !Empty(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_ITEMLISTASERV:TEXT)
		cCodServ 	:= oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_ITEMLISTASERV:TEXT 
	ElseIf ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO,"_CODIGOCFPS")) == "O" .And. !Empty(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_CODIGOCFPS:TEXT)
		cCodServ	:= oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_CODIGOCFPS:TEXT
	ElseIf ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO,"_CTRIBUTMUN")) == "O" .And. !Empty(cCodServ	:= oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_CTRIBUTMUN:TEXT)
		cCodServ	:= oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_CTRIBUTMUN:TEXT
	EndIf 	
	
	// Descricao do servico
	If ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_DESCRICAO,"_DESRPS")) == "O"
		cDescServ	:= oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_DESCRICAO:_DESRPS:TEXT			
	EndIf
	
	// Municipio do servico
	If ValType(XmlChildEx(oFUllXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO,"_CMUNSERV")) == "O"
		cMunServ	:= Right(oFUllXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_CMUNSERV:TEXT,7)
	EndIf	           

	//Ponto de entrada para manipular o código do serviço
	IF ExistBlock("MT140ISV")
		cCodServ := ExecBlock("MT140ISV",.F.,.F.,{cCodServ, cMunServ, cCGCTT, cCGCTP})
		If ValType(cCodServ) != "C" .Or. Empty(cCodServ)
			cCodServ := oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_ITEMLISTASERV:TEXT	
		EndIf
	Endif           
                       
	//Pesquisa um produto que possui amarração com fornecedor do XML e possui o codigo de servico correto.                    
	cFilSeek := A140IFSeek("SB1",aFilDest)
	
	cQry	:= " SELECT SB1.B1_COD, SB1.B1_DESC"
	cQry	+= " FROM " + RetSqlName("SB1") + " SB1"
	cQry	+= " INNER JOIN " + RetSqlName("SA5") + " SA5 ON SA5.A5_PRODUTO = SB1.B1_COD AND SA5.D_E_L_E_T_ = ''"
	cQry	+= " INNER JOIN " + RetSqlName("SA2") + " SA2 ON SA2.A2_COD = SA5.A5_FORNECE AND SA2.D_E_L_E_T_ = ''"
	cQry	+= " LEFT JOIN " + RetSqlName("SBZ") + " SBZ ON SBZ.BZ_COD = SB1.B1_COD AND SBZ.D_E_L_E_T_ = ''"
	cQry	+= " WHERE SB1.B1_FILIAL = '" + cFilSeek + "'"
	
	If ExistBlock("MT140FSV")
		cFiltro := ExecBlock("MT140FSV",.F.,.F.,{cCodServ, cMunServ, cCGCTT, cCGCTP})
		If ValType(cFiltro) <> "C"
			cFiltro := ""
		Endif
	Endif
		
	cQry	+= " AND (SB1.B1_CODISS = '" + cCodServ + "' OR SBZ.BZ_CODISS = '" + cCodServ + "' " + cFiltro + " )"
	cQry	+= " AND SA2.A2_CGC = '" + cCGCTP + "'"
	cQry	+= " AND SB1.D_E_L_E_T_ = ''"
			
	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry),"SB1TMP", .T., .T.)
	
	If SB1TMP->(Eof()) //Verifica se possui pelo menos uma ocorrencia do codigo de serviço do XML   
		//Nao processa XML de outra empresa/filial
		If !lJob
			Aviso(STR0082,STR0209,{STR0004},2,"ImpXML_NFs") //"Erro"#"""Este XML possui um codigo de Serviço que não está cadastrado em um produto na empresa/filial corrente."#"OK"
		Else
			aAdd(aErros,{cFile,"COM018 - " + STR0214+cCodServ+STR0215+SA2->A2_NOME+" ["+cCGCTP+"]. "+STR0217+cDescServ+"." ,STR0216}) //"Código de serviço "+cCodServ+" não cadastrado em um produto, na empresa/filial corrente, e/ou produto não possui amarração com o fornecedor "+SA2->A2_NOME+cCGC. Descrição do serviço:+cDescServ.
		EndIf
		aAdd(aErroErp,{cFile,"COM018"})
		lProces  := .F.
	Else
		cProduto:= SB1TMP->B1_COD
	EndIf  
	SB1TMP->(dbCloseArea())	                
EndIf

If lProces 	

	// Versao layout
	If ValType(XmlChildEx(oFullXML,"_VERSAO")) == "O"
		cNFsVersao := oFullXML:_VERSAO:TEXT
	ElseIf ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS,"_VERSAO")) == "O"
		cNFsVersao := oFullXML:_NEOGRID:_NEOGRIDRPS:_VERSAO:TEXT
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava os Dados do Cabecalho - SDS  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilSeek := A140IFSeek("SDS",aFilDest)
	DbSelectArea("SDS")
	AADD(aHeadSDS,{{"DS_FILIAL"		,cFilSeek																	     	},; //Filial
				    {"DS_CNPJ"		,cCGCTP																				},; //CGC
				    {"DS_DOC"		,cDoc 																				},; //Numero do Documento
				    {"DS_SERIE"		,cSerie 																			},; //Serie
				    {"DS_FORNEC"	,cCodigo																			},; //Fornecedor
				    {"DS_LOJA"		,cLoja 																				},; //Loja do Fornecedor
				    {"DS_NOMEFOR"	,cNomeFor																			},; //Nome do Fornecedor
				    {"DS_EMISSA"	,dDtEmis										 						   			},; //Data de Emissão
				    {"DS_EST"		,cUFTom																				},; //Estado de emissao da NF
				    {"DS_TIPO"		,"N"																				},; //Tipo da Nota
				    {"DS_FORMUL"	,"N" 																		 		},; //Formulario proprio
				    {"DS_CHAVENF"	,xFilial("SDS")+cDoc+cSerie+cCodigo+cLoja											},; //Chave de Acesso da NF
				    {"DS_ESPECI"	,"NFS"																		  		},; //Especie
				    {"DS_ARQUIVO"	,AllTrim(cFile)																   		},; //Arquivo importado
				    {"DS_STATUS"	,"N"			 																	},; //Status
				    {"DS_VERSAO"	,cNFsVersao																			},; //Versao
				    {"DS_USERIMP"	,IIf(!lJob,cUserName,STR0137)														},; //Usuario na importacao
				    {"DS_DATAIMP"	,dDataBase																			},; //Data importacao do XML
				    {"DS_HORAIMP"	,SubStr(Time(),1,5)															   		}}) //Hora importacao XML

	If FieldPos("DS_CODNFE") > 0 .And. FieldPos("DS_NUMRPS") > 0 .And. FieldPos("DS_HORNFE") > 0
		aAdd(aHeadSDS[1],{"DS_CODNFE" 	,cCodNFE	}) //Codigo de verificaçao na NFe
		aAdd(aHeadSDS[1],{"DS_NUMRPS"	,cRPS		}) //Numero do RPS
		aAdd(aHeadSDS[1],{"DS_HORNFE"	,cHrEmis	}) //Hora de emissao da NFe
	EndIf
	
	//Verifica existencia do grupo Itens
	If ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS,"_ITEM" )) == "O"
		If ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_ITEM,"_VLUNIT" )) == "O" .And.;
		   ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_ITEM,"_VLITEM" )) == "O" .And.;
		   ValType(XmlChildEx(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_ITEM,"_QTDE" )) == "O"

			aItens := IIF(ValType(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_ITEM) == "O",;
					       {oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_ITEM},oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_ITEM)

		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dados dos Itens - SDT	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	If Len(aItens) > 0
		For nX := 1 To Len(aItens)
			cFilSeek := A140IFSeek("SDT",aFilDest)
			DbSelectArea("SDT")                                               
   			aAdd(aItemSDT,{{"DT_FILIAL" 	,cFilSeek															},; //Filial
							{"DT_CNPJ"		,cCGCTP																},; //CGC Tag Prestador
		 					{"DT_COD"		,cProduto															},; //Codigo do produto
		 					{"DT_PRODFOR"	,cProduto															},; //Cdgo do pduto do Fornecedor
	 						{"DT_DESCFOR"	,aItens[nX]:_DISSERV:TEXT											},; //Dcao do pduto do Fornecedor
	 						{"DT_ITEM"   	,PadL(cValToChar(nX),TamSX3("D1_ITEM")[1],"0")						},; //Item
	 						{"DT_QUANT"  	,Val(aItens[nX]:_QTDE:TEXT)									   		},; //Qtde
		 					{"DT_VUNIT"		,Val(aItens[nX]:_VLUNIT:TEXT)										},; //Vlor Unitário
		 					{"DT_FORNEC"	,cCodigo															},; //Forncedor
		 					{"DT_LOJA"   	,cLoja																},; //Lja
			 				{"DT_DOC"    	,cDoc																},; //DocmTo
	 						{"DT_SERIE"		,cSerie							   									},; //Serie
	 						{"DT_TOTAL"		,Val(aItens[nX]:_VLITEM:TEXT)										}}) //Vlor Total		
		Next nX
	Else
		cFilSeek := A140IFSeek("SDT",aFilDest)
		DbSelectArea("SDT")                                               
   		aAdd(aItemSDT,{{"DT_FILIAL"		,cFilSeek																	},; //Filial
						{"DT_CNPJ"		,cCGCTP																		},; //CGC Tag Prestador
		 				{"DT_COD"		,cProduto																	},; //Codigo do produto
		 				{"DT_PRODFOR"	,cProduto																	},; //Cdgo do pduto do Fornecedor
	 					{"DT_ITEM"		,PadL("1",TamSX3("D1_ITEM")[1],"0")											},; //Item
	 					{"DT_QUANT" 	,1									   										},; //Qtde
		 				{"DT_VUNIT"		,Val(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_VLSERVICOS:TEXT)			},; //Vlor Unitário
		 				{"DT_FORNEC"	,cCodigo																	},; //Forncedor
		 				{"DT_LOJA"   	,cLoja																		},; //Lja
			 			{"DT_DOC"    	,cDoc																		},; //DocmTo
	 					{"DT_SERIE"		,cSerie							   											},; //Serie
	 					{"DT_TOTAL"		,Val(oFullXML:_NEOGRID:_NEOGRIDRPS:_RPS:_SERVICO:_VLSERVICOS:TEXT)			}}) //Vlor Total
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os dados do cabeçalho e itens da nota importada do XML³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction	
		aHeadSDS:=aHeadSDS[1]
		//--Grava cabeçalho
		RecLock("SDS",.T.)
		For nX:=1	To Len(aHeadSDS)
			SDS->&(aHeadSDS[nX][1]):= aHeadSDS[nX][2]
		Next nX
		SDS->(dbCommit())
		SDS->(MsUnlock())
		//--Grava Itens
		For nX:=1 To Len(aItemSDT)
			RecLock("SDT",.T.)
			For nY:=1 To Len(aItemSDT[nX])
				SDT->&(aItemSDT[nX][nY][1]):= aItemSDT[nX][nY][2]
			Next nY
			SDT->(dbCommit())
			SDT->(MsUnlock())
		Next nX
		If !lNewColab
			//-- Move arquivo para pasta dos processados	
			Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRLIDO+cFile)	
			FErase(DIRXML+DIRALER+cFile)	
			If lSoluConf .And. !lMovSolu
				Copy File &(DIRXML+DIRSOLU+cFile) To &(DIRXML+DIRLIDO+cFile)
				FErase(DIRXML+DIRSOLU+cFile)			
			EndIf
		Endif				
		aAdd(aProc,{cDoc,cSerie,cNomeFor,If(!Empty(aFilDest[1]),aFilDest[1],cFilAnt)})					
	End Transaction     
EndIf	                                  

If !lProces .And. lDelFile .And. !lNewColab .And. !lMovSolu
	//-- Move arquivo para pasta dos erros
	Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRERRO+cFile)
	FErase(DIRXML+DIRALER+cFile)
EndIf

If !lProces .And. lSoluConf .And. lMovSolu
	//-- Move arquivo para pasta de solucao de conflitos
	Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRSOLU+cFile)
	FErase(DIRXML+DIRALER+cFile)
EndIf

// ------------------------------------------------------------------------------------------ //
// Limpa o objeto oFullXMl, conforme orientado pelo Framework, se faz necessário a utilizacao //
// do DelClassIntf para que o objeto realmente seja limpo.                                    //
// Caso contrario, em situacoes onde existir um grande numero de XMLs Parseados, ocorrera a   //
// mensagem: XML dynamic Nodes Overflow                                                       //
// Antes de executar o comando: DesClassIntf, coloque o objeto como NIL                       //
// ------------------------------------------------------------------------------------------ //
oFullXML := Nil
DelClassIntf()

Return lProces

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  | A140IRemASC³Autor ³ Carlos Capeli			   |Data ³ 10/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao | Remove caracteres especiais que nao sao reconhecidos pela		³±±   
±±³          | funcao EncodeUTF8.												³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    
±±³Retorno   ³ cXMLOri                                                          ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³ Uso      ³ AT140IRepr                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±       
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/

Function A140IRemASC(cStrXML)

Local aPesq		:= {"Ã",CHR(129),CHR(141),CHR(143),CHR(144),CHR(157)}		// Caracteres especiais nao reconhecidos pela funcao EncodeUTF8 - Melhor visualizado com fonte MS LineDraw
Local nX		:= 0
Default cStrXML := ""

// Remove caracteres
If !Empty(cStrXML)
	For nX := 1 To Len(aPesq)
		cStrXML := StrTran(cStrXML, aPesq[nX])
	Next nX
EndIf

Return cStrXML

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A140ITudOk ³ Autor ³ TOTVS                ³ Data ³18.09.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de avaliacao TudOk                                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: .T. -> Linha valida                                   ³±±
±±³          ³       .F. -> Linha invalida                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a validacao das        ³±±
±±³          ³linhas da getdados para a rotina de atualizacao do registro  ³±±
±±³          ³importado pelo TOTVS Colaboração                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A140ITudoOk()

Local nPosNfOri	:= aScan(aHeader,{|x| AllTrim(x[2])=="DT_NFORI"})
Local nPosSerOri:= aScan(aHeader,{|x| AllTrim(x[2])=="DT_SERIORI"})
Local nPosItOri	:= aScan(aHeader,{|x| AllTrim(x[2])=="DT_ITEMORI"})
Local nPosCod	:= aScan(aHeader,{|x| AllTrim(x[2])=="DT_COD"})
Local nPosQtd	:= aScan(aHeader,{|x| AllTrim(x[2])=="DT_QUANT"})
Local nPosVUni	:= aScan(aHeader,{|x| AllTrim(x[2])=="DT_VUNIT"})
Local nPosItem	:= aScan(aHeader,{|x| AllTrim(x[2])=="DT_ITEM"})
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local lRet		:= .T.
Local nX		:= 0
Local nCont		:= 0

If SDS->DS_TIPO == "D"		// Nota de Devolução
	For nX := 1 To Len(aCols)
		If !Empty(AllTrim(aCols[nX][nPosNfOri]))
			If Empty(AllTrim(aCols[nX][nPosItOri]))
				Aviso(STR0019,STR0203+":"+aCols[nX][nPosItem]+STR0204,{STR0004})
				lRet := .F.
				nCont++
				Exit
			Else
				DbSelectArea("SF2")
				DbSetOrder(1)
				MsSeek(xFilial("SF2")+aCols[nX][nPosNfOri]+aCols[nX][nPosSerOri] )
	
				dbSelectArea("SD2")
				dbSetOrder(3)
				If MsSeek(xFilial('SD2')+aCols[nX][nPosNfOri]+aCols[nX][nPosSerOri]+SF2->F2_CLIENTE+SF2->F2_LOJA+aCols[nX][nPosCod]+aCols[nX][nPosItOri])
					If SD2->D2_QUANT < aCols[nX][nPosQtd]
						Aviso(STR0019,STR0203+aCols[nX][nPosItem]+STR0205,{STR0004})
						lRet := .F.
						nCont++
						Exit
					EndIf
				Else
					Aviso(STR0019,STR0203+":"+aCols[nX][nPosItem]+STR0204,{STR0004})
					lRet := .F.
					nCont++
					Exit
				EndIf
			EndIf
		nCont++
		ElseIf !Empty(AllTrim(aCols[nX][nPosSerOri])) .Or. !Empty(AllTrim(aCols[nX][nPosItOri]))
			Aviso(STR0019,STR0203+":"+aCols[nX][nPosItem]+STR0204,{STR0004})
		EndIf
	Next nX
EndIf

// Todos os itens de devolução devem possuir nota amarrada ou nenhum deles
//If lRet .And. nCont > 0 .And. nCont < Len(aCols)
//	Aviso(STR0019,STR0207,{STR0004})
//	lRet := .F.
//EndIf

RestArea(aAreaSD1)
RestArea(aAreaSF1)
RestArea(aAreaSD2)
RestArea(aAreaSF2)

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    A140IGetAnt ³ Autor ³ TOTVS                ³ Data ³18.09.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Retorna GetDados ao estado anterior                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornare a GetDados ao        ³±±
±±³          ³seu estado anterior ao clicar no botão cancelar no vínculo   ³±±
±±³          ³de documentos                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A140IGetAnt(aColsAnt)

If SDS->DS_TIPO == "D"		// Nota de Devolução
	aCols := aClone(aColsAnt)
EndIf

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ImpXML_Ave³ Autor ³ Alex Egydio           ³ Data ³01.02.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Importacao dos dados complementares da NF                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ImpXML_Ave(cFile,lJob,aProc,aErros,oFullXML,cXMLOri,aErroErp)
Local aItens		:= {}
Local cError     	:= ""
Local cWarning   	:= ""
Local cCodigo 		:= ""
Local cLoja			:= ""
Local cNomeFor		:= ""
Local cDoc			:= ""
Local cSerie		:= ""   
Local cNumPed		:= ""
Local cItemPC		:= ""
Local cNfOri		:= ""
Local cSerOri		:= ""
Local cItemOri		:= ""
Local cPrdFor		:= ""
Local lNfOri		:= .F.
Local lNumPed		:= .F.
Local lProces    	:= .T.
Local lDelFile		:= .T.
Local nCntFor		:= 0
Local lNewColab   := Findfunction("ColUsaColab") .And. ColUsaColab('6')

Default lJob   	 	:= .T.
Default cFile		:= ""
Default aProc		:= {}
Default aErros		:= {}
Default oFullXML	:= NIL

If !lNewColab
	If !File(DIRXML +DIRALER +cFile)
		If !lJob
			Aviso(STR0082,STR0083 +cFile +STR0084,{STR0004},2,"ImpXML_Ave") //"Erro"#"Arquivo "#" inexistente."#"OK"
		EndIf
		lProces := .F.
	Endif
Endif

If lProces
	If lProces //Continua com processamento
		If lNewColab
			oFullXML := XmlParser(cXMLOri,"_",@cError,@cWarning)
		Else
			oFullXML := XmlParserFile(DIRXML +DIRALER + cFile,"_",@cError,@cWarning) //Converte o TXT em um objeto XML		
		Endif
		//-- Verifica erro na sintaxe do XML
		If Empty(oFullXML) .Or. !Empty(cError)
			If lJob
				aAdd(aErros,{cFile,STR0101+cError,STR0102}) //"Erro de sintaxe no arquivo XML: "#"Entre em contato com o emissor do documento e comunique a ocorrência."
			Else
				Aviso(STR0082,cError,{STR0004},2,"ImpXML_Ave") //"Erro"#"OK"
			EndIf			
			lProces := .F.
		Else
			cChaveNF := RIGHT(oFullXML:_INVOIC_NFE_COMPL:_NFE_SEFAZ:_NFE:_INFNFE:_Id:Text,TamSx3("DS_CHAVENF")[1])
			lDelFile := .F.
		EndIf
	EndIf	
	If lProces
		SDS->(DbSetOrder(2))
		If	SDS->(!DbSeek(xFilial("SDS")+cChaveNF))
			lProces := ImpXML_NFe(cFile,lJob,@aProc,@aErros,.F.,oFullXml:_INVOIC_NFE_COMPL:_NFE_SEFAZ,.T.,cXmlOri)
		EndIf
	EndIf
	If lProces
		cCodigo := SDS->DS_FORNEC			//-- Codigo do Fornecedor/Cliente
		cLoja	:= SDS->DS_LOJA
		cDoc	:= SDS->DS_DOC
		cSerie	:= SDS->DS_SERIE
		SF2->(DbSetOrder(2))
		SC7->(DbSetOrder(4))
		SDT->(DbSetOrder(2))
		aItens:=Iif(ValType(oFullXML:_INVOIC_NFE_COMPL:_COMPLEMENT_NFE:_NS1_ITENS:_NS1_ITEM) == "O",;
							  {oFullXML:_INVOIC_NFE_COMPL:_COMPLEMENT_NFE:_NS1_ITENS:_NS1_ITEM},oFullXML:_INVOIC_NFE_COMPL:_COMPLEMENT_NFE:_NS1_ITENS:_NS1_ITEM)
		Begin Transaction
					
		For nCntFor := 1 To Len(aItens)
			//-- Pesquisar se o pedido de compra do arquivo XML da nota fiscal complementar esta cadastrado
			cNumPed := ""
			cItemPC	:= ""
			cPrdFor := ""
			cNfOri	:= ""
			cSerOri	:= ""
			cItemOri:= ""
			cNumPed := PadR(aItens[nCntFor]:_NS1_PONUMBER:Text,TamSx3("C7_NUM")[1])
			If	Type("aItens["+Str(nCntFor)+"]:_NS1_NUMITEMREQUEST:Text")<>"U"
				cItemPC := PadR(aItens[nCntFor]:_NS1_NUMITEMREQUEST:Text,TamSx3("C7_ITEM")[1])
			EndIf
			cPrdFor	:= PadR(aItens[nCntFor]:_NS1_PRODCODSUPLLI:Text,TamSx3("DT_PRODFOR")[1])
			//-- Pesquisar se a nota fiscal de origem do arquivo XML da nota fiscal complementar esta cadastrado
			If	Type("aItens["+Str(nCntFor)+"]:_NS1_RETURNINDUSTRIALIZATION:_NS1_INVOICE_REFERENCED:_NS1_INVOICEREFERENCED:_NS1_NUMINVOICEREFERENCED:Text")<>"U"
				cNfOri	:= PadR(aItens[nCntFor]:_NS1_RETURNINDUSTRIALIZATION:_NS1_INVOICE_REFERENCED:_NS1_INVOICEREFERENCED:_NS1_NUMINVOICEREFERENCED:Text,TamSx3("F2_DOC")[1])
			EndIf
			If	Type("aItens["+Str(nCntFor)+"]:_NS1_RETURNINDUSTRIALIZATION:_NS1_INVOICE_REFERENCED:_NS1_INVOICEREFERENCED:_NS1_SERIEINVOICEREFERENCED:Text")<>"U"
				cSerOri	:= PadR(aItens[nCntFor]:_NS1_RETURNINDUSTRIALIZATION:_NS1_INVOICE_REFERENCED:_NS1_INVOICEREFERENCED:_NS1_SERIEINVOICEREFERENCED:Text,TamSx3("F2_SERIE")[1])
			EndIf
			If	Type("aItens["+Str(nCntFor)+"]:_NS1_RETURNINDUSTRIALIZATION:_NS1_INVOICE_REFERENCED:_NS1_INVOICEREFERENCED:_NS1_ITEMINVOICEREFERENCED:Text")<>"U"
				cItemOri:= PadR(aItens[nCntFor]:_NS1_RETURNINDUSTRIALIZATION:_NS1_INVOICE_REFERENCED:_NS1_INVOICEREFERENCED:_NS1_ITEMINVOICEREFERENCED:Text,TamSx3("DT_ITEMORI")[1])
			EndIf
			If	SDT->( DbSeek(xFilial("SDT")+cCodigo+cLoja+cDoc+cSerie+cPrdFor) )
				lNumPed := SC7->(DbSeek(xFilial("SC7")+SDT->DT_COD+cNumPed+cItemPC))
				If	!Empty(cNfOri)
					lNfOri	:= SF2->(DbSeek(xFilial("SF2")+cCodigo+cLoja+cNfOri+cSerOri))
				EndIf	
				RecLock("SDT",.F.)
				If	lNumPed	
					SDT->DT_PEDIDO	:= cNumPed
					SDT->DT_ITEMPC	:= cItemPC
				EndIf
				If	lNfOri	
					SDT->DT_NFORI	:= cNfOri
					SDT->DT_SERIORI	:= cSerOri
					SDT->DT_ITEMORI	:= cItemOri
				EndIf
				MsUnLock()
			EndIf
	   	Next nCntFor
	   	
	   	End Transaction  
	   	If !lNewColab   
			//-- Move arquivo para pasta dos processados	
			Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRLIDO+cFile)	
			FErase(DIRXML+DIRALER+cFile)
		Endif
		aAdd(aProc,{cDoc,cSerie,cNomeFor})
		
	ElseIf !lProces .And. lDelFile .And. !lNewColab
		//-- Move arquivo para pasta dos erros
		Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRERRO+cFile)
		FErase(DIRXML+DIRALER+cFile)
	EndIf
EndIf

Return lProces

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A140IFSEEKºAutor  ³ TOTVS				 º Data ³  30/12/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao criada para verificar o compartilhamento das        º±±
±±º			 ³ tabelas para utilizacao em conjunto com a funcionalidade   º±±
±±º			 ³ de solucao de conflitos                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COMXCOL                                      			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A140IFSeek(cTabela,aFilDest)

Local cFilSeek := ""

Default cTabela := ""
Default aFilDest:= {"","","","",""}

If !Empty(aFilDest[1])
	Do Case
		Case FWModeAccess(cTabela,3) == "E"
			cFilSeek := aFilDest[1]
		Case FWModeAccess(cTabela,2) == "E"
			cFilSeek := aFilDest[2]+aFilDest[3]+Space(Len(aFilDest[4]))
		Case FWModeAccess(cTabela,1) == "E"
			cFilSeek := aFilDest[2]+Space(Len(aFilDest[3]))+Space(Len(aFilDest[4]))
		OtherWise
			cFilSeek := xFilial(cTabela)
	EndCase
Else
	cFilSeek := xFilial(cTabela)
EndIf

Return cFilSeek

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A140IConflºAutor  ³ TOTVS				 º Data ³  30/12/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao criada para direcionar os arquivos XML que nao      º±±
±±º			 ³ puderam ter sua destinacao identificada no padrao          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COMXCOL                                      			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A140IConfl(oXML,cCGC,cCGCDes,cNFECFAP,cNFECFBN,cNFECFDV,lServico,lCte,aSM0)

Local aArea		:= GetArea()
Local aItens	:= {}
Local aFilDest	:= {"","","","",""}
Local cTipoNF	:= ""
Local cTpNfPE	:= ""
Local cTabEmit	:= ""
Local cCodigo	:= ""
Local cLoja		:= ""
Local cFilBkp	:= ""
Local lA140ICFOP:= ExistBlock("A140ICFOP")
Local lAchouFor	:= .F.
Local nX		:= 0
Local nPosFilial:= 0

Default oXML	:= Nil
Default cCGC	:= ""
Default cCGCDes	:= ""
Default cNFECFAP:= ""
Default cNFECFBN:= ""
Default cNFECFDV:= ""
Default lServico:= .F.
Default lCte	:= .F.
Default aSM0	:= {}

If AliasIndic("SGU")
	// Determina tipo da nota
	If !lServico .And. !lCte
		aItens := IIF(ValType(oXML:_InfNfe:_Det) == "O",{oXML:_InfNfe:_Det},oXML:_InfNfe:_Det)			
		If AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "1"
			cTipoNF := "N"
			If lA140ICFOP		// Ponto de entrada para identificar o tipo da nota através do CFOP quando não for possível identificar através dos parâmetros MV_XMLCFPC/MV_XMLCFBN/MV_XMLCFDV
				cTpNfPE := ExecBlock("A140ICFOP",.F.,.F.,{oXML})
				If ValType(cTpNfPE) == "C" .And. cTpNfPE $ "O#B#D"
					cTipoNF := cTpNfPE
				EndIf
			Else
				//-- Valida o tipo da nf
				For nX := 1 To Len(aItens)
					If aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFAP
						cTipoNF := "O"
					ElseIf aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFBN
						cTipoNF := "B"
					ElseIf aItens[nX]:_PROD:_CFOP:TEXT $ cNFECFDV
						cTipoNF := "D"
					EndIf
					If cTipoNF <> "N"
						Exit
					EndIf
				Next nX
			EndIf
		ElseIf AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "2" .And. SDS->(FieldPos("DS_VALMERC")) > 0
			cTipoNF := "C"
		EndIf
	ElseIf lServico
		cTipoNF := "N"
	ElseIf lCte
		cTipoNF := "T"
	EndIf

	// Determina fornecedor/cliente
	cCGC := PadR(cCGC,TamSX3("GU_CNPJFC")[1])
	DbSelectArea("SGU")
	DbSetOrder(2)
	If MsSeek(xFilial("SGU")+cCGC+cTipoNF)
		cFilBkp := cFilAnt
		cFilAnt := SGU->GU_FILDEST
		cTabEmit := If(cTipoNF $ "DB","SA1","SA2")
		(cTabEmit)->(dbSetOrder(3))
		cFilSeek := xFilial(cTabEmit)
		If (cTabEmit)->(MsSeek(cFilSeek+cCGC))
			While !(cTabEmit)->(Eof()) .And. cCGC $ A140ICAES((cTabEmit)->&(Substr(cTabEmit,2,2)+"_CGC"))
				If (cTabEmit)->&(Substr(cTabEmit,2,2)+"_MSBLQL") <> "1"
					cCodigo := (cTabEmit)->&(Substr(cTabEmit,2,2)+"_COD")
					cLoja   := (cTabEmit)->&(Substr(cTabEmit,2,2)+"_LOJA")
					lAchouForn := .T.
					Exit
				Else 
					(cTabEmit)->(dbSkip())
				EndIf
			EndDo
		EndIf
		cFilAnt := cFilBkp
	EndIf

	If !Empty(cTipoNF) .And. !Empty(cCodigo) .And. !Empty(cLoja)
		DbSelectArea("SGU")
		DbSetOrder(1)
		If MsSeek(xFilial("SGU")+cCGCDes+cTipoNF+cCodigo+cLoja)
			nPosFilial := (aScan(aSM0,{|x| x[SM0_CODFIL] == SGU->GU_FILDEST }))
			aFilDest[1] := SGU->GU_FILDEST
			aFilDest[2] := aSM0[nPosFilial][SM0_EMPRESA]
			aFilDest[3] := aSM0[nPosFilial][SM0_UNIDNEG]
			aFilDest[4] := aSM0[nPosFilial][SM0_FILIAL]
			aFilDest[5] := aSM0[nPosFilial][SM0_NOMRED]
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return aFilDest

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A140ICAESºAutor  ³ Rodrigo Pontes     º Data ³  22/03/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retirar caracteres especiais do CGC e Inscrição Estadual   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA140I                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A140ICAES(cConteudo)

Local aCaEspec	:= {".","-","/"}
Local nI			:= 0

For nI := 1 To Len(aCaEspec)
	cConteudo := StrTran(cConteudo,aCaEspec[nI],"")
Next nI

Return cConteudo
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A140INSC ºAutor  ³ Rodrigo Pontes     º Data ³  22/03/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida Inscrição estadual do XML com Cliente/Fornecedorl   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA140I                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A140INSC(cINSCXML,cINSCTAB)

Local lRet := .F.

//Elimina espaço em branco e caracteres especiais
cINSCXML := AllTrim(cINSCXML)
cINSCXML := A140ICAES(cINSCXML)

//Elimina espaço em branco e caracteres especiais
cINSCTAB := AllTrim(cINSCTAB)
cINSCTAB := A140ICAES(cINSCTAB)

If (cINSCXML $ cINSCTAB) .Or. (cINSCTAB $ cINSCXML)
	lRet := .T.
Endif

Return lRet
