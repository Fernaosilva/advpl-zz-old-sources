#include "rwmake.ch"
#include "kexr750.ch"

#DEFINE LOCALFILES  "LocalFiles"
#DEFINE RPODB       "RPODB"
#DEFINE CODEBASE    "Codebase"
#DEFINE RpoLanguage "RpoLanguage"
#DEFINE StartPath   "StartPath"
#DEFINE SourcePath  "SourcePath"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXR750  |Autor  TI1718-Fabio Fongaro | Data   26/04/2002  |
+----------+----------+----------------------------+--------------------|
|Descricao | Estrutura de Arquivos                                      |
+----------+------------------------------------------------------------|
|Funcao    | Imprimir a estrutura dos arquivos do SX3, para facilitar   |
|          | os usuarios a identificar os arquivos .TXT que sao gera-   |
|          | dos pelas rotinas de exportacao ou para identificar os     |
|          | campos utilizados no configurador de notas e outros.       |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXR750()

LOCAL cDesc1  		  := STR0001 //"Este programa ira imprimir a estrutura dos arquivos " 
LOCAL cDesc2  		  := STR0002 //"utilizados pelo KRMS."
LOCAL cDesc3  		  := ""
LOCAL cString 		  := "SX3"
LOCAL aOrd    		  := {STR0003 , STR0004} //"Arquivo + Ordem","Arquivo + Campo"

PRIVATE nomeprog 	  := "KEXR750"
PRIVATE wnrel    	  := "KEXR750"
PRIVATE tamanho  	  := "P"
PRIVATE titulo   	  := STR0005 // "ESTRUTURA DE ARQUIVOS" 
PRIVATE aReturn  	  := {STR0006 , 1, STR0007, 2, 2, 1,"",1 } // Zebrado / Administracao
PRIVATE nLastKey 	  := 0
PRIVATE cPerg    	  := "KEX750"
PRIVATE cEnvSrv     := GetEnvServer()
PRIVATE cRpoLanguage:= GetPvProfString( cEnvSrv, RpoLanguage , CODEBASE, GetADV97())
PRIVATE cNomeArq
PRIVATE cIndex

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as perguntas selecionadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaPerg()

Pergunte(cPerg,.F.)

//+--------------------------------------------------------------+
//| Variaveis utilizadas para parametros                         |
//| mv_par01             // Arquivo De                           |
//| mv_par02				 // Arquivo Ate                          |
//| mv_par03             // Modelo (Layout / Relacao)            |
//+--------------------------------------------------------------+

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia controle para a funcao SETPRINT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If  nLastKey = 27
	Return
Endif

Processa({|lEnd| LJR750Proc(@lEnd,wnRel,cString)},Titulo)

RptStatus({|lEnd| LJR750Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ljr750ProcºAutor  ³Fabio Fongaro       º Data ³  26/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria Arquivo Temporario para posterior Impressao.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ljr750Proc()

Local    nContAux         
Local    cAux
Local    cOrdem
Local _bBlock
Local _aTamSX3 := SX3->(DbStruct())
Local _aTamSX2 := SX2->(DbStruct())

Private	aCampos	:=	{}
Private _par1

				//local                                //para utilizar em outro codeblock tem que ser private
_bBlock := { |par1,par2| _par1:= par1 , Ascan(par2, { |x| Upper (Alltrim (x[1])) == _par1}) }

AAdd(aCampos,{"ARQUIVO" , "C", _aTamSX3[EVAL(_bBlock,"X3_ARQUIVO",_aTamSX3),3], 0})
AAdd(aCampos,{"NOME"    , "C", _aTamSx2[EVAL(_bBlock,"X2_NOME"   ,_aTamSX2),3], 0})
AAdd(aCampos,{"ORDEM"   , "C", _aTamSX3[EVAL(_bBlock,"X3_ORDEM"  ,_aTamSX3),3], 0})
AAdd(aCampos,{"CAMPO"   , "C", _aTamSX3[EVAL(_bBlock,"X3_CAMPO"  ,_aTamSX3),3], 0})
AAdd(aCampos,{"DESCRIC" , "C", _aTamSX3[EVAL(_bBlock,"X3_DESCRIC",_aTamSX3),3], 0})
AAdd(aCampos,{"TIPO"    , "C", _aTamSX3[EVAL(_bBlock,"X3_TIPO"   ,_aTamSX3),3], 0})
AAdd(aCampos,{"TAM"     , "C",      08 , 0      })
AAdd(aCampos,{"DE"      , "N",      04 , 0      })
AAdd(aCampos,{"ATE"     , "N",      04 , 0      })

cNomeArq := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",,,.F.)                        

//+---------------------------------------------------------------------+
//¦ Verificando a ordem correta para exibicao dos dados                 ¦
//¦ (1) - Layout   - Arquivo + Ordem                                    ¦
//¦ (2) - Relacao  - Arquivo + Campo                                    ¦
//+---------------------------------------------------------------------+
cOrdem := IIF( aReturn[8] == 1 , "ARQUIVO+ORDEM" , "ARQUIVO+CAMPO" )

//+---------------------------------------------------------------------+
//¦ Cria Indice, de Acordo com a Ordem Acima Escolhida                  ¦
//+---------------------------------------------------------------------+
cIndex  := CriaTrab(NIL,.F.)
IndRegua("TRB",cIndex,cOrdem,,,STR0008) //"Aguarde, reunindo informacoes"

dbSelectArea("SX3")
dbSetOrder(1)	//	X3_ARQUIVO + X3_ORDEM
ProcRegua(RecCount())
dbSeek(mv_par01,.T.)
nContAux := 1
cAux     := SX3->X3_ARQUIVO

While !Eof()	.and.	SX3->X3_ARQUIVO <= mv_par02
      IncProc()         

      // Apenas relacionar os campos que sao gerados na Base
      IF SX3->X3_CONTEXT == "V"
         SX3->(DBSKIP())
         LOOP
      ENDIF
      
      IF cAux != SX3->X3_ARQUIVO                 
         nContAux := 0
      ENDIF
      
      SX2->(DBSEEK( SX3->X3_ARQUIVO ))
      
		RecLock("TRB",.T.)
      TRB->ARQUIVO := SX3->X3_ARQUIVO
      TRB->ORDEM   := SX3->X3_ORDEM
      TRB->CAMPO   := SX3->X3_CAMPO
      
      IF UPPER(cRpoLanguage) == "PORTUGUESE"
         TRB->DESCRIC := SX3->X3_DESCRIC
         TRB->NOME    := SX2->X2_NOME
      ELSEIF UPPER(cRpoLanguage) == "SPANISH"   
         TRB->DESCRIC := SX3->X3_DESCSPA
         TRB->NOME    := SX2->X2_NOMESPA
      ELSE 
         TRB->DESCRIC := SX3->X3_DESCENG
         TRB->NOME    := SX2->X2_NOMEENG
  		ENDIF
         
      TRB->TIPO    := SX3->X3_TIPO
      TRB->TAM     := STRZERO(SX3->X3_TAMANHO,3)+IIF(SX3->X3_DECIMAL>0,STR0021+STRZERO(SX3->X3_DECIMAL,2),"") // "V" (VIRGULA) , "P" (PUNTO) , "D" (DOT)
      TRB->DE      := nContAux
      TRB->ATE     := nContAux+SX3->X3_TAMANHO-1
      nContAux     += SX3->X3_TAMANHO
		MsUnlock()									
		
		SX3->(DBSKIP())
EndDo		
Return

/*
+-----------+----------+-------------------------------+-----------------+
| Funcao    | LJR750Imp| Autor  TI1718-Fabio Fongaro   | Data   26.04.02 |
+-----------+----------+-------------------------------+-----------------+
| Descricao | Imprime a Estrutura de Arquivos                            |
+-----------+------------------------------------------------------------+
*/
STATIC FUNCTION LjR750Imp(lEnd,wnRel,cString)

LOCAL cabec1 
LOCAL cabec2
LOCAL cOldArq
LOCAL nOldTam
LOCAL nTipo   := 0
LOCAL cbTXT   := SPACE(10)
LOCAL cbCont  := 00
LOCAL imprime := .T.

PRIVATE li      := 80
PRIVATE m_pag   := 01
PRIVATE limite  := 100

//
// Monta os Cabecalhos
//
IF mv_par03 == 1 // Layout
   cabec1 := STR0009 //"CAMPO         DE   ATE  TAMANHO   TIPO        DESCRICAO"    
ELSE // Relacao
   cabec1 := STR0010 //"CAMPO       TIPO        TAMANHO   DESCRICAO"
ENDIF   
cabec2 := ""

DBSELECTAREA("TRB")
SetRegua(RECCOUNT())
dbGoTop()

If Bof() .And. EOF()  // nao existem produtos a serem listados
   Set Device To Screen
   Help(" ",1,"RECNO")
	dbSelectArea("TRB")
	dbClosearea()
	fErase(cNomeArq)
	fErase(cIndex)
   Return
EndIf

cOldArq := "XXX"
nOldTam := 0 

While !Eof()	
      IncRegua()

      IF  lEnd
	   	 @PROW()+1,001 PSay STR0011 // "CANCELADO PELO OPERADOR"
          Exit
      ENDIF

   	IF li > 55
   		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
   	ENDIF
    
      // Define o cabecalho dos arquivos
   	IF cOldArq != TRB->Arquivo       
   	   IF cOldArq != "XXX"
   	      @ li,000 PSAY REPLICATE("-",80)
   	      li ++
   	      @ li,000 PSAY STR0012 //"TOTAL"
            @ li,022 PSAY STR(nOldTam,5)
   	      li += 2
   	   ENDIF
 	      
   	   cOldArq := TRB->Arquivo
   	   nOldTam := 0
 	   
   	   @ li, 000 PSAY STR0013 // "ARQUIVO: "
    	   @ li, 009 PSAY TRB->ARQUIVO
   	   @ li, 013 PSAY "-"
   	   @ li, 015 PSAY TRB->NOME
   	   li ++
 	   
   	   @ li, 000 PSAY REPLICATE("-",80)
   	   li ++
      ENDIF
	   
      IF li > 55
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
      ENDIF
	
      IF mv_par03 == 1 // layout
         @ li , 000 PSAY TRB->CAMPO
         @ li , 012 PSAY TRB->(STRZERO(DE,4))
         @ li , 018 PSAY TRB->(STRZERO(ATE,4))
         @ li , 024 PSAY TRB->TAM
         @ li , 034 PSAY TIPOSX3(TRB->TIPO)
         @ li , 046 PSAY TRB->DESCRIC
	   ELSE // Relacao  
         @ li , 000 PSAY TRB->CAMPO
         @ li , 012 PSAY TIPOSX3(TRB->TIPO)
         @ li , 024 PSAY TRB->TAM
         @ li , 034 PSAY TRB->DESCRIC
      ENDIF
      
      nOldTam += TRB->(VAL(SUBS(TAM,1,3)))
      li++
      TRB->(DBSKIP())   
ENDDO 

IF li > 55
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
ENDIF

@ li,000 PSAY REPLICATE("-",80)
li ++
@ li,000 PSAY STR0012 // "TOTAL"
@ li,022 PSAY STR(nOldTam,5)
li ++

Roda(cbCont,cbTxt,tamanho)

Set Device To Screen

If aReturn[5] = 1
	Set Printer To 
	dbCommitAll()
	OurSpool(wnrel)
ENDIF

dbSelectArea("TRB")
dbCloseArea()

fErase(cNomeArq)
fErase(cIndex)

MS_FLUSH()                   
RETURN()

/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaPerg |Autor  TI1718-Fabio Fongaro | Data    26/04/02   |
+----------+----------+----------------------------+--------------------|
|Descricao | Atualizacao de perguntas SX1                               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function CriaPerg()

LOCAL aPerg	:=	{}
AADD(aPerg,{cPerg,"01",STR0014,STR0014,STR0014,"MV_CH1","C",3,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","KX2",""})// "Arquivo De"
AADD(aPerg,{cPerg,"02",STR0015,STR0015,STR0015,"MV_CH2","C",3,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","KX2",""}) // "Arquivo Ate"
AADD(aPerg,{cPerg,"03",STR0016,STR0016,STR0016,"MV_CH3","N",1,0,0,"C","","mv_par03","LayOut","LayOut","LayOut","","","Relacao","Relacion","Relacion","","","","","","","","","","","","","","","","","",""}) // "Modelo"
ValidPerg(aPerg,"KEX750")

Return()


/*
+----------+----------+----------------------------+--------------------+
|Programa  | TipoSX3  |Autor  TI1718-Fabio Fongaro | Data    26/04/02   |
+----------+----------+----------------------------+--------------------|
|Descricao | Informa a descricao do Tipo de Campo no SX3                |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION TipoSX3(cTipo)
LOCAL cResp
cResp := IIF(cTipo=="C",STR0017,IIF(cTipo="N",STR0018,IIF(cTipo="D",STR0019,STR0020))) // "Character" , "Numerico" , "Data" , "Logico"
RETURN(cResp)