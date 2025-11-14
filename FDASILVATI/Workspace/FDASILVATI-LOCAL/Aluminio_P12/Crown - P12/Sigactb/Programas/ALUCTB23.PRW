#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "topconn.ch"
#include 'Ap5Mail.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ALUCTB23  ³ Autor ³ Luiz Cesar            ³ Data ³ 22/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao Niveis Usuario Razao                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALUCTB23()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUCTB23()

cCadastro := "Niveis Usuario Razao" 
// Monta arrays                                              
aRotina := {; 
           { "Pesquisar"  , "AxPesqui"                , 0 , 1 },;
           { "Consulta"   , "U_CTB23I('2')"           , 0 , 2 },; 
           { "Inclui"     , "U_CTB23I('3')"           , 0 , 3 },;
           { "Altera"     , "U_CTB23I('4')"           , 0 , 4 },; 
           { "Exclui"     , "U_CTB23I('5')"           , 0 , 5 }}   

dbSelectArea("PAF")
dbSetOrder(1)
Dbgotop()

MBROWSE(06,01,22,75,"PAF")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ALUCTB23  ³ Autor ³ Luiz Cesar            ³ Data ³ 22/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao Niveis Usuario Razao                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALUCTB23()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CTB23I(_cop1)

Private _nOpca1	:= 0
Private _aOldArea :=GetArea()
Private nUsado	:= 0
Private aHeader	:= {}
Private aCols
Private _aSize  	:= MsAdvSize(,.F.,400)
Private _aObjects:= { { 50, 25, .T., .F. } , { 250, 250, .T., .T. }}
Private _aInfo   := { _aSize[ 1 ], _aSize[ 2 ], _aSize[ 3 ], _aSize[ 4 ], 5, 5 }
Private _aPosObj := MsObjSize( _aInfo, _aObjects, .T. )
Private _aButton := {}
//Private _nOpca1:=0

_cAprov := PAF->PAF_A_NIVL
_cDesc  := PAF->PAF_A_DESC
_cNiv   := "  "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("PAF")

nUsado := 0
While !SX3->(EOF()) .And. SX3->X3_Arquivo = "PAF"

   _cNiv  := Criavar("PAF_A_NIVL")
   _cDesc := Criavar("PAF_A_DESC")

   If X3Uso(SX3->X3_Usado) .And. cNivel >= SX3->X3_Nivel ;
                            .And. !SX3->X3_CAMPO$"PAF_A_NIVL|PAF_A_DESC" // O Campo é usado E  Nivel do Usuario é maior que o Nivel do Campo.
           
      nUsado++
      AAdd(aHeader, {Trim(SX3->X3_Titulo),;
	                      SX3->X3_Campo   ,;
                          SX3->X3_Picture ,;
                          SX3->X3_Tamanho ,;
                          SX3->X3_Decimal ,;
                          SX3->X3_Valid   ,;
                          SX3->X3_Usado   ,;
                          SX3->X3_Tipo    ,;
                          SX3->X3_F3      ,;
                          SX3->X3_Context})

   EndIf

   SX3->(dbSkip())

End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aCols := {}

_cNiv  := Criavar("PAF_A_NIVL")
_cDesc := Criavar("PAF_A_DESC")
   
// Carrega acols para Consulta/Altera/Exclui

if _cop1 $ '2|4|5'

   _cxFilial := xFilial("PAF")

   PAF->(dbsetorder(1))
   PAF->(dbseek(xfilial("PAF")+PAF->PAF_A_NIVL))
   
   _cNiv  := PAF->PAF_A_NIVL
   _cDesc := PAF->PAF_A_DESC
   
   While !PAF->(eof())	.AND. PAF->PAF_FILIAL = _cxFilial ;
				        .AND. PAF->PAF_A_NIVL = _cNiv			
				                 
	  AADD(aCols,Array(nUsado+1))
	  For _ni:=1 to nUsado
	   	  aCols[Len(aCols),_ni]:=PAF->(FieldGet(FieldPos(aHeader[_ni,2])))
	  Next _ni
	  aCols[Len(aCols),nUsado+1] := .F.
      
      PAF->(dbskip())
      
   End   

endif
  
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando Tela                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 TITLE "Niveis usuario Razao" From _aSize[7],0 to _aSize[6],_aSize[5] of oMainWnd PIXEL

@ 015,010 say	"Nivel :"   	size 060,07 of oDlg1 pixel
@ 015,130 say	'Desc :'  	    size 060,07 of oDlg1 pixel

@ 015,050 MSGET _cNiv        Picture '@!' SIZE 060,07 PIXEL OF oDlg1 Valid VldNivel(_cNiv) When _cOp1='3'
@ 015,160 MSGET _cDesc       Picture '@!' SIZE 160,07 PIXEL OF oDlg1 When .T.
                                                                                               // linha Ok         tudo Ok
_oGetDados1 := MSGetDados():New(_aPosObj[2,1], _aPosObj[2,2], _aPosObj[2,3], _aPosObj[2,4] ,  3 , "AllwaysTrue()", "AllwaysTrue()",,.T.)// VlDlinha, VldTudo
_nOpca1:=0
ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{|| _nOpca1:=1, oDlg1:End() }, {||_nOpca1:=0, oDlg1:End()},,_aButton)

If _nOpca1 == 1 .and. _cop1 != "2" // Se confirmado o processamento
   Processa({|| ProcPAF(_cop1)},"Aguarde, Gerando dados!.")
Endif

If SELECT("TRB22")<>0
	TRB22->(dbclosearea())
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³VLDNIVEL  ³AUTOR: ³Luiz Cesar             ³DATA: ³ 27/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Valida Nivel de Menu                                       ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Static Function VldNivel(_cNivel)

PAF->(dbsetorder(1))

if PAF->(dbseek(xFilial("PAF")+_cNivel))
   Alert("NIVEL JA CADASTRADO")
   Return (.f.)
endif

return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PROCPAF   ºAutor  ³Luiz Cesar          º Data ³  10/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava PAF                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Crown                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcPAF(_cOp1)

Local _nPosDel	:= Len(aHeader) + 1

Local _nPoscini    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="PAF_A_CINI"})
Local _nPoscfim    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="PAF_A_CFIM"})
Local _nPosseq     := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="PAF_A_SEQ"})

Local _cxFilial := xfilial("PAF")

DbSelectArea("PAF")
DbSetOrder(1) 
	
Begin Transaction                      

    // Verifica se e' exclusao
	If _cOp1= "5" .and. DbSeek( _cxFilial+_cNiv)
		
	   While !PAF->(eof())	.AND. PAF->PAF_FILIAL = _cxFilial ;
				            .AND. PAF->PAF_A_NIVL = _cNiv			
	   
		  RecLock("PAF",.F.)
		  PAF->(DbDelete())
		  MsUnLock()
	   
		  PAF->(dbskip())	  
	   End	  
	endif

	For _nIt := 1 To Len(aCols)
		
		If !aCols[_nIt, _nPosDel]  // Verifica se o item foi deletado
	
			If _cOp1 = "4" // Altera
				If !DbSeek( _cxFilial+_cNiv+strzero(_nIt,2,0))
					RecLock("PAF",.T.)
					PAF->PAF_FILIAL := _cxFilial
			        PAF->PAF_A_NIVL := _cNiv			
			        PAF->PAF_A_SEQ  := strzero(_nIt,2,0)				
			    else    
				    RecLock("PAF",.F.)
				Endif
			Else	                   
				RecLock("PAF",.T.)
				PAF->PAF_FILIAL   := _cxFilial
			    PAF->PAF_A_NIVL   := _cNiv			
			    PAF->PAF_A_SEQ    := strzero(_nIt,2,0)				
			Endif
				      
			PAF->PAF_A_DESC   := _cDesc
			PAF->PAF_A_CINI   := aCols[_nIt,_nPosCINI]				
			PAF->PAF_A_CFIM   := aCols[_nIt,_nPosCFIM]				
			MsUnLock()					
		Else
			If DbSeek( xfilial("PAF")+_cNiv+strzero(_nIt,2,0))
				RecLock("PAF",.F.)
				PAF->(DbDelete())
				MsUnLock()
			Endif
		Endif		
	Next _nIt 
	
End Transaction

Return(.t.)