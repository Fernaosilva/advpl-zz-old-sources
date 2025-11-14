#Include "Protheus.Ch"
#Include "CNIA356.Ch"
///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - u_CNIA356()                                            |//
//|           | Bloqueia dados em massa                                         |//
//+-----------------------------------------------------------------------------+//
//| MANUTENCAO DESDE SUA CRIACAO                                                |//
//+-----------------------------------------------------------------------------+//
//| DATA     | AUTOR                | DESCRICAO                                 |//
//+-----------------------------------------------------------------------------+//
//|16/06/2011| Silvia Monica        |                                           |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
User Function CNIA356()
//+----------------------------------------------------------------------------
//| Atribuicao de variaveis
//+----------------------------------------------------------------------------
Local cFiltro := ""
Local cKey    := ""
Local cArq    := ""
Local nIndex  := 0
Local aSay    := {}
Local aButton := {}
Local nOpcao  := 0
Local aCpos   := {}
Local aCampos := {}
Local nI      := 0
Local aColors  := {{ 'CT1_XBLOQ <> "2"','BR_VERMELHO'},; // Conta Contabil Bloqueada
				   { 'CT1_XBLOQ == "2"','BR_VERDE'   }}  // Conta contabil Desbloqueada
				                         
Private aRotina     := {}
Private cMarca      := ""
Private cCadastro   := STR0001			////"Cadastro de C.Contabil"
Private cPerg       := "BLOCCT1"
Private cParam1     := ""
Private cParam2     := ""

//+----------------------------------------------------------------------------
//| Monta tela de interacao com usuario
//+----------------------------------------------------------------------------
aAdd(aSay,STR0002 )							////"Este programa bloqueia / desbloqueia dados em massa"

aAdd(aButton, { 1,.T.,{|| nOpcao := 1, FechaBatch() }})
aAdd(aButton, { 2,.T.,{|| FechaBatch()              }})

//FormBatch(<cTitulo>,<aMensagem>,<aBotoes>,<bValid>,nAltura,nLargura)
FormBatch(cCadastro,aSay,aButton)

//+----------------------------------------------------------------------------
//| Se cancelar sair
//+----------------------------------------------------------------------------
If nOpcao <> 1
   Return
Endif

//+--------------------------------------------------------+
//| Parametros utilizado no programa                       |
//+--------------------------------------------------------+
//| mv_par01 - C.Contabil   de    ? !!!!!!!!!!!!!!!!!!!!   |
//| mv_par02 - C.Contabil   ate   ? !!!!!!!!!!!!!!!!!!!!   |
//| mv_par01 - Data do Bloqueio   ? 99/99/9999             |
//+--------------------------------------------------------+
//+----------------------------------------------------------------------------
//| Cria as perguntas em SX1
//+----------------------------------------------------------------------------
CriaSX1()

//+----------------------------------------------------------------------------
//| Monta tela de paramentos para usuario, se cancelar sair
//+----------------------------------------------------------------------------
If !Pergunte(cPerg,.T.)
   Return
Endif

//+----------------------------------------------------------------------------
//| Atribui as variaveis de funcionalidades
//+----------------------------------------------------------------------------
aAdd( aRotina ,{"Pesquisar"   ,"AxPesqui()"      ,0,1} )
aAdd( aRotina ,{"Refiltrar"   ,"u_Refiltra()"    ,0,2} )
aAdd( aRotina ,{"Legenda"     ,"u_bLegenda()"    ,0,4} )
aAdd( aRotina ,{"Bloquear"    ,"u_Bloquear()"    ,0,6} )
aAdd( aRotina ,{"Desbloquear" ,"u_Desbloquear()" ,0,7} )
             
//+----------------------------------------------------------------------------
//| Atribui as variaveis os campos que aparecerao no mBrowse()
//+----------------------------------------------------------------------------
aCpos := {"CT1_OK","CT1_CONTA","CT1_DESC01","CT1_CLASSE","CT1_NORMAL","CT1_XBLOQ"}

dbSelectArea("SX3")
dbSetOrder(2)
For nI := 1 To Len(aCpos)
   dbSeek(aCpos[nI])
   aAdd(aCampos,{X3_CAMPO,"",Iif(nI==1,"",Trim(X3_TITULO)),Trim(X3_PICTURE)})
Next 


//+----------------------------------------------------------------------------
//| Monta o filtro especifico para a função  
//+----------------------------------------------------------------------------
dbSelectArea("CT1")
cKey  := IndexKey()

cFiltro := "CT1_CONTA >= '"+mv_par01+"' .And. "
cFiltro += "CT1_CONTA <= '"+mv_par02+"' "

cArq := CriaTrab( Nil, .F. )
IndRegua("CT1",cArq,cKey,,cFiltro)
nIndex := RetIndex("CT1")
nIndex := nIndex + 1
dbSelectArea("CT1")
#IFNDEF TOP
   dbSetIndex(cArq+OrdBagExt())
#ENDIF
dbSetOrder(nIndex)
dbGoTop()

//+----------------------------------------------------------------------------
//| Apresenta o Bloco para o usuario se houver dados
//+----------------------------------------------------------------------------
If !EOF() .And. !BOF()
	cMarca := GetMark()             
    MarkBrow("CT1","CT1_OK",,aCampos,,cMarca,"u_MarcaBloq(1)",,,,"u_MarcaBloq(2)",,,,aColors)
Else   
	MsgInfo(STR0003) 				////"Não há dados para apresentar. Verifique os parâmetros.")
Endif

//+----------------------------------------------------------------------------
//| Desfaz o indice e filtro temporario
//+----------------------------------------------------------------------------
dbSelectArea("CT1")
RetIndex("CT1")
Set Filter To
cArq += OrdBagExt()
FErase( cArq )
Return

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - u_MarcaBloq()                                          |//
//|           | Marca ou desmarca o registro para processamento                 |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
User Function MarcaBloq(nOpc)

If nOpc == 1 // Marcar todos
	dbSelectArea("CT1")
	dbGoTop()
	While !EOF()
		RecLock("CT1",.F.)
		CT1->CT1_OK := Iif(CT1->CT1_OK==cMarca,"  ",cMarca)
		MsUnLock()
		dbSkip()
	End
	dbGoTop()
Elseif nOpc == 2  // Marcar somente o registro posicionado
	RecLock("CT1",.F.)
	CT1->CT1_OK := Iif(CT1->CT1_OK==cMarca,"  ",cMarca)
	MsUnLock()
Endif

Return

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - u_Bloquear()                                           |//
//|           | Fonte utilizado no curso oficina de programacao.                |//
//|           | Transfere os registros marcados                                 |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
User Function Bloquear()
   
//+----------------------------------------------------------------------------
//| Cria as perguntas em SX1
//+----------------------------------------------------------------------------

Private cPergu := "BLOCTB"       

If MsgYesNo(STR0004,cCadastro)			////"Confirma bloqueio das contas selecionadas?"

   CriaPergu()

//+----------------------------------------------------------------------------
//| Monta tela de paramentos para usuario, se cancelar sair
//+----------------------------------------------------------------------------
   If !Pergunte(cPergu,.T.)
      Return
   Endif
   
	dbSelectArea("CT1")
	dbGoTop()
	While !Eof()
		If CT1->CT1_OK <> cMarca
			dbSkip()
			Loop
		Endif
		RecLock("CT1",.F.)
		CT1->CT1_XBLOQ := "1"
        CT1->CT1_DTBLFI := mv_par01
        CT1->CT1_OK := "  "
		MsUnLock()
		dbSkip()
	End
Endif

Return     

User Function Desbloquear()

If MsgYesNo(STR0005,cCadastro)                    ////"Confirma desbloqueio das contas selecionadas?"
	dbSelectArea("CT1")
	dbGoTop()
	While !Eof()
		If CT1->CT1_OK <> cMarca
			dbSkip()
			Loop
		Endif
		RecLock("CT1",.F.)
		CT1->CT1_XBLOQ := "2"
        CT1->CT1_DTBLFI := ctod("") 
        CT1->CT1_OK := "  "
		MsUnLock()
		dbSkip()
	End
Endif

Return     

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - u_bLegenda()                                           |//
//|           | Cria legenda para usuario identificar os registros              |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
User Function bLegenda()
Local aCor := {}

aAdd(aCor,{"BR_VERDE"   ,STR0006})                ///"Desbloqueada"
aAdd(aCor,{"BR_VERMELHO",STR0007})               ///"Bloqueada"

BrwLegenda(cCadastro,STR0008,aCor)               ////"Status dos Registros"

Return

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - CriaSX1()                                              |//
//|           | Cria o grupo de perguntas se caso nao existir                   |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function CriaSx1()
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}

aAdd(aP,{STR0009             ,"C",20,0,"G",""                   ,""   ,""   ,""   ,"","",""})    ///"C.Contabil de"
aAdd(aP,{STR0010            ,"C",20,0,"G","(mv_par02>mv_par01)","CT1"   ,""   ,""   ,"","",""})  ///"C.Contabil ate"

aAdd(aHelp,{STR0011})     ///"Informe a Conta Contabil incial."
aAdd(aHelp,{STR0012})     ///"Informe a Conta Contabil final."

For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i 
  
//SET KEY VK_F12 TO

Return 


//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - CriaPergu  -  CriaSX1()                                |//
//+-----------------------------------------------------------------------------+//

Static Function CriaPergu()
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}

aAdd(aP,{STR0013 ,"D",8 ,0,"G","u_fVData()",""   ,""   ,""   ,"","",""})	    ////"Data p/ Bloqueio"

aAdd(aHelp,{STR0014})											                /////"Data para o Bloqueio > que a Data do dia."

For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	
	PutSx1(cPergu,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i

Return   

//--------------------------------------------------------------------
// Funcao para testar a data para o bloqueio
//--------------------------------------------------------------------

User Function fVData()

   lret := .T.

   If mv_par01 <= Date()
      Alert(STR0015)                       ////"Data para o Bloqueio inválida e/ou não preenchida."
      lret := .F.
   Endif

Return(lret)           

User Function Refiltra()

	If !Pergunte(cPerg,.T.)
	   Return
	Endif          
	
	cParam1 := mv_par01      
	cParam2 := mv_par02      

    dbSelectArea("CT1")   
    dbGoTop()     
    
    SET FILTER TO CT1_CONTA >= cParam1 .AND. CT1_CONTA <= cParam2

Return