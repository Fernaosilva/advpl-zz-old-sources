#include "protheus.ch"
#include "kexa555.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA555   ºAutor  ³ Marcelo Hruschka   º Data ³  22/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³AxCadastro de configuracao das tabelas de importacao e exp- º±±
±±º          ³portacao do KRMS.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS - KODAK IMAGINE / CENESP                               º±±
±±ºÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±º                         ATUALIZACOES SOFRIDAS                         º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±º  Analista   ³ Data   ³ BOPS ³          Motivo da Alteracao            º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºDanilo Calil ³11.09.06³103789³Substituido MsgBox por MsgAlert, para    º±±
±±º             ³        ³      ³evitar mensagem de "funcao nao existe"   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA555()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro:= OemToAnsi(STR0001) 	//"Cadastro de Exportacao e Importacao"

Private aRotina := { { OemToAnsi(STR0005),"AxPesqui"   	 , 0, 1},;				//"Pesquisar"
                      { OemToAnsi(STR0006),"AxVisual"  	 , 0, 2},;             	//"Visualizar"
                      { OemToAnsi(STR0007),"AxInclui" 	 , 0, 3},;             	//"Incluir"
                      { OemToAnsi(STR0008),"AxAltera" 	 , 0, 4},;				//"Alterar"
                      { OemToAnsi(STR0009),"AxDeleta"  	 , 0, 5},;             	//"Excluir"
                      { OemToAnsi(STR0034),"K555Manut" , 0, 4},;				//"Manutencao"
                      { OemToAnsi(STR0010),"K555REPL"	 , 0, 4},;             	//"Copiar Tabelas"
                      { OemToAnsi(STR0025),"K555Excl"  , 0, 4}}				//"Limpar Tabelas"
                                                         
DbselectArea("PD8")
DbSetorder(1)

mBrowse(6,1,22,75,"PD8")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXV555   ºAutor  ³ Marcelo Hruschka   º Data ³  22/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do cadastro para o campo PD8_TABELA que esta no   º±±
±±º          ³SX3. Somente podera digitar tabelas que existam no SX2.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS - KODAK IMAGINE / CENESP                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXV555()

Local _lRet  := .T.
Local _cTabs := AllTrim(M->PD8_TABELA)
Local _aTabs := {}
Local _cTmp  := ""
Local _cSX2Filtro := SX2->(DbFilter())
Local _nI

// Cria array com as tabelas digitadas
For _nI := 1 To Len(_cTabs)
    If Substr(_cTabs,_nI,1) $ ", "
       If !Empty(_cTmp)
          AADD(_aTabs,_cTmp)
       Endif
       _cTmp := ""
    Else
       _cTmp += Substr(_cTabs,_nI,1)
    Endif
Next _nI      

If !Empty(_cTmp)
   AADD(_aTabs,_cTmp)
Endif

// Verifica se as tabelas digitadas existem no SX2
For _nI := 1 To Len(_aTabs)
    DbSelectArea("SX2")
	Set Filter To
    DbSetOrder(1)
    If !DbSeek(_aTabs[_nI])
       AVISO(OemToAnsi(STR0002),OemtoAnsi(STR0003) + _aTabs[_nI] + OemToAnsi(STR0004),{"OK"})
       //"Tab.Nao Existe" ### "Tabela " ### " nao foi encontrada no arquivo de tabelas"
       _lRet := .F.
       Exit
    Endif
Next _nI

DbSelectArea("SX2")
Set Filter To &(_cSX2Filtro)

Return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K555REPL  ºAutor  ³ Ronaldo Ricardo	 º Data ³  29/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Replica tabelas para outra filial.						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS - KODAK IMAGINE / CENESP                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function K555REPL()

Local aArea     := GetArea()
Local _nOpc     := 2

Private _cK555FIni := Space(2)
Private _cK555FFim := Space(2)

DEFINE MSDIALOG oDlg2 TITLE OemToAnsi(STR0011) FROM 0,0 To 115,240 PIXEL //"Copia das tabelas"

@ 010,010 Say OemToAnsi(STR0012) Size 60,7 OF oDlg2 PIXEL	//"Filial que sera copiada : "
@ 022,010 Say OemToAnsi(STR0013) Size 60,7 OF oDlg2 PIXEL 	//"Filial destino : "

@ 010,075 MsGet oGet1 VAR _cK555FIni Picture "@!" Valid ExistCpo("SM0",cEmpAnt+_cK555FIni) SIZE 20,7 F3 "SM0" OF oDlg2 PIXEL
@ 022,075 MsGet oGet2 VAR _cK555FFim Picture "@!" Valid ExistCpo("SM0",cEmpAnt+_cK555FFim) SIZE 20,7 F3 "SM0" OF oDlg2 PIXEL

DEFINE SBUTTON FROM 040,055 TYPE 1 ENABLE OF oDlg2 ACTION (oDlg2:End(),_nOpc := 1)
DEFINE SBUTTON FROM 040,085 TYPE 2 ENABLE OF oDlg2 ACTION (oDlg2:End(),_nOpc := 2)

ACTIVATE MSDIALOG oDlg2 CENTERED

If _nOpc == 1
	If MsgYesNo(OemtoAnsi(STR0014)+_cK555FIni+OemtoAnsi(STR0015)+_cK555FFim)		//include
		Processa({|lEnd| K555Proc(@lEnd)},OemtoAnsi(STR0016),OemtoAnsi(STR0017),.F. )
		//"Confirma copia das tabelas da filial " ### " para a filial "
		//"Processando..."  ###  "Copiando registros..."
	EndIf
EndIf

RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K555Proc  ºAutor  ³Ronaldo 		     º Data ³  29/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento da replica dos dados.						  º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function K555Proc()

Local _cRecno     := 0
Local _cNome
Local _cLexp
Local _cLimp
Local _cTabela
Local _cPrefix
Local _cExpTot
Local _aAreaPDC := PDC->(GetArea())
Local _cIndice

ProcRegua(PD8->(RecCount()))

//Verifica se ja existem dados para a filial
DbSelectArea("PD8")
DbSetOrder(3)		//criar indice por PD8_FILEXP
If DbSeek(xFilial("PD8")+_cK555FFim)
	MsgAlert(OemtoAnsi(STR0018+_cK555FFim+".")+CHR(13)+OemtoAnsi(STR0019),OemToAnsi(STR0020))	
	//"Já existem dados da filial " ### "A copia nao podera ser efetuada!" ### "Atenção"
	Return(.F.)
EndIf

//Verifica se a filial que vai ser gerada existe no PDC
DbSelectArea("PDC")
DbSetOrder(2)
If ! DbSeek(xFilial("PDC")+_cK555FFim)
	RestArea(_aAreaPDC)
	MsgAlert(OemtoAnsi(STR0023+CHR(13)+STR0024),OemToAnsi(STR0020))	
	//"Não existe a filial no arquivo PDC." ### "Os dados não serão copiados!" ### "Atenção"
	Return(.F.)
EndIf

//Efetua a copia dos dados
DbSelectArea("PD8")
DbSetOrder(3)		//criar indice
If DbSeek(xFilial("PD8")+_cK555FIni)

	While !PD8->(Eof()) .AND. PD8->PD8_FILEXP == _cK555FIni
		
		IncProc()
		
		_cNome	:= PD8->PD8_NOME
		_cLexp	:= PD8->PD8_LEXP
		_cLimp	:= PD8->PD8_LIMP
		_cTabela:= PD8->PD8_TABELA
		_cPrefix:= PD8->PD8_PREFIX
		_cExpTot:= PD8->PD8_EXPTOT
		_cIndice:= PD8->PD8_INDICE
		
		_cRecno := Recno()
		
		RecLock("PD8",.T.)
		PD8->PD8_FILIAL := xFilial("PD8")
		PD8->PD8_NOME  	:= Alltrim(_cNome) //+ " - " + _cK555FFim
		PD8->PD8_FILEXP	:= _cK555FFim
		PD8->PD8_LEXP	:= _cLexp
		PD8->PD8_LIMP	:= _cLimp
		PD8->PD8_TABELA	:= _cTabela
		PD8->PD8_INDICE := _cIndice
		PD8->PD8_PREFIX	:= _cPrefix
		PD8->PD8_EXPTOT := _cExpTot
		MsUnlock()
		
		DbGoto(_cRecno)
		
		PD8->(DbSkip())
		
	End
Else
	MsgAlert(OemtoAnsi(STR0021+_cK555FIni+STR0022),OemToAnsi(STR0020))
	//"Nao existem dados da filial " ### " para serem copiados!" ### "Atenção"
EndIf

RestArea(_aAreaPDC)
		
Return(.T.)            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K555Excl  ºAutor  ³ Fabio Fongaro      º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite excluir o lote de informacoes que foram            º±±
±±º          ³ geradas                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function K555Excl(cAlias,nReg,nOpcx)
	 Local _oDlg , _oGet
	 
	 Local _nOpc    := 2
	 Local _cExcFil := Space(2)
	 Local _aArea   := GetArea()
	 
	 DEFINE MSDIALOG _oDlg TITLE OemToAnsi(STR0026) FROM 0,0 To 120,240 PIXEL // "Limpa os registros de determinada filial"

	 @ 010,010 Say OemToAnsi(STR0027) Size 60,7 OF _oDlg PIXEL	// "Selecione a Filial desejada : "
	 
	 @ 010,075 MsGet _oGet VAR _cExcFil Picture "@!" Valid ExistCpo("SM0",cEmpAnt+_cExcFil) SIZE 20,7 F3 "SM0" OF _oDlg PIXEL
	 
	 DEFINE SBUTTON FROM 040,055 TYPE 1 ENABLE OF _oDlg ACTION (_oDlg:End(),_nOpc := 1)
	 DEFINE SBUTTON FROM 040,085 TYPE 2 ENABLE OF _oDlg ACTION (_oDlg:End(),_nOpc := 2)
	 
	 ACTIVATE MSDIALOG _oDlg CENTERED
	 
	 // Se foi confirmado
	 If _nOpc == 1       
	    If MsgYesNo(OemToAnsi(STR0028)+_cExcFil+"?") // "Confirma a exclusao dos registros da filial " 
	       Processa({|| KExcProc(_cExcFil)},OemToAnsi(STR0016),OemToAnsi(STR0029),.F.) 
	       // "Processando..."  // "Excluindo registros..." 
	    EndIf
	 EndIf                      
	 
	 RestArea(_aArea)
	 
	 DbSelectArea(cAlias)
	 DbGoTo(nReg)

Return .T.                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KExcProc  ºAutor  ³Fabio Fongaro       º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que exclui os registros do Cad. Conf. Exp/Imp       º±±
±±º          ³ da Filial designada                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KExcProc(_cExcFil)       
		Local _lCont  := .T.
		Local _nRec   := 0
		Local _nCount := 0
		Local _nTotal := 0
		
		DbSelectArea("PD8")
		DbSetOrder(3) // PD8_FILIAL + PD8_FILEXP
		
		If !DbSeek(xFilial("PD8")+_cExcFil)
		   Aviso(OemToAnsi(STR0030),OemToAnsi(STR0031)+_cExcFil,{"OK"})
		   // "Processo Interrompido" // "Nao foram encontrados registros da filial "
		Else
		   _lCont := .T.
		   _nRec  := RecNo() 
		   DbEval({|| _nCount ++},{|| PD8->PD8_FILEXP == _cExcFil .AND. PD8->PD8_FILIAL == xFilial("PD8") })
		   
		   DbGoTop()
		   DbEval({|| _nTotal ++},{|| PD8->PD8_FILIAL == xFilial("PD8") })
		   
		   // Verifica se existem apenas os registros da filial solicitada e pergunta se realmente deseja excluir os dados
		   If _nCount = _nTotal
		      _lCont := MsgYesNo(OemToAnsi(STR0032)+_cExcFil+OemToAnsi(STR0033))
		      // "So existem registros da filial " // ". Caso continue, voce eliminara todas as configuracoes existentes. Deseja realmente continuar?"
		   EndIf
		   
		   // Continua com a exclusao
		   If _lCont
	   			ProcRegua(_nCount)
		   
	   			DbGoto(_nRec)
	   			DbEval(	{|| 	IncProc()					,;		
		   						RecLock("PD8",.F.) 			,;
			   					DbDelete() 					,;
			   					MsUnlock() }				,;
			   			{|| 	PD8->PD8_FILEXP == _cExcFil })
		   EndIf
		  
		EndIf   
		
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K555Manut ºAutor  ³Fabio Fongaro       º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite uma manutencao mais facil sobre as opcoes          º±±
±±º          ³ da Configuracao de Exportacao / Importacao                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function K555Manut(cAlias,nReg,nOpcX)
     Local _oDlg , _oFilMan , _oFilDesc , _oGrp

     Local _aArea    := GetArea()
	 Local _aEdit    := {}       
	 Local _aAux     := {}
	 Local _cFilMan  := SPACE(02)
	 Local _cFilDesc := SPACE(15)                                                      
	 Local _nOpc     := 2             
	 Local _nAux     := 0
	 Local _nHeader  := 0

	 Private oGet 

	 Private aHeader    := {}
	 Private aCols      := {}
	 Private aGets      := {}
	 Private nAcols     := 0
	 
	 // Monta do AHeader
	 DbSelectArea("SX3")
	 DbSetOrder(1) // PD8_FILIAL + PD8_NOME
	 DbSeek("PD8")
	 While !Eof() .AND. SX3->X3_ARQUIVO == "PD8"
	 
	 		If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .AND. SX3->X3_CAMPO <> "PD8_FILEXP"
	 		   _nHeader ++
	 		   AADD(aHeader, { 	AllTrim(X3Titulo()) 	,;
								AllTrim(SX3->X3_CAMPO) 	,;
								SX3->X3_PICTURE			,;
								SX3->X3_TAMANHO			,;
								SX3->X3_DECIMAL			,;
								SX3->X3_VLDUSER			,;
								SX3->X3_USADO			,;
								SX3->X3_TIPO			,;
								SX3->X3_ARQUIVO			,;
								SX3->X3_CONTEXT 		})
		    EndIf
		    DbSkip()
	 EndDo            
	 
	 // Muda a ordem de exibicao dos dados
	 _aAux := ARRAY(3)
	 _aAux[1] := aHeader[ASCAN(aHeader,{|aCpo| aCpo[2]="PD8_LEXP"})]
	 _aAux[2] := aHeader[ASCAN(aHeader,{|aCpo| aCpo[2]="PD8_LIMP"})]
	 _aAux[3] := aHeader[ASCAN(aHeader,{|aCpo| aCpo[2]="PD8_EXPTOT"})]
	 
	 AEVAL(aHeader,{|aCpo| If( !Trim(aCpo[2])$"PD8_LEXP,PD8_LIMP,PD8_EXPTOT" ,;
	                             AADD(_aAux,aCpo),) })
	 aHeader  := _aAux
	 
	 // Indica os campos que serao editados
	 _aEdit := { "PD8_LEXP" , "PD8_LIMP" , "PD8_EXPTOT" }
	 
	 // Monta do ACols
	 AADD(aCols,ARRAY(_nHeader+1))
	 AEVAL(aHeader,{|_aCpo,_nItm| aCols[1][_nItm] := CriaVar(_aCpo[2]) })
	 aCols[1][_nHeader+1] := .F.
	 nAcols := 1
 
	 // Monta a tela de dialogo
	 DEFINE MSDIALOG _oDlg TITLE OemToAnsi(STR0035) FROM 0,0 To 480,640 OF oMainWnd PIXEL // "Manutencao da Config. Exp/Imp" 
	 
	 @ 015,005 GROUP _oGrp To 045,315 LABEL OemToAnsi(STR0036) OF _oDlg PIXEL // " Filial utilizada como base "
	 
	 @ 027,010 Say OemToAnsi(STR0037) Size 25,7 OF _oDlg PIXEL // "Filial : "
	 
	 @ 025,025 MsGet _oFilMan  VAR _cFilMan  SIZE 020,7 OF _oDlg PIXEL PICTURE "@K!" F3 "SM0" VALID KValFilMan(@_cFilMan,@_cFilDesc,@_oFilMan,@_oFilDesc)
	 @ 025,050 MsGet _oFilDesc VAR _cFilDesc SIZE 060,7 OF _oDlg PIXEL WHEN .F.

	 @ 022,115 BUTTON OemToAnsi(STR0038) SIZE 35,15 OF _oDlg PIXEL ACTION MudaStatus("PD8_LEXP") // "Exporta"
	 @ 022,155 BUTTON OemToAnsi(STR0039) SIZE 35,15 OF _oDlg PIXEL ACTION MudaStatus("PD8_LIMP") // "Importa"   
	 @ 022,195 BUTTON OemToAnsi(STR0040) SIZE 35,15 OF _oDlg PIXEL ACTION MudaStatus("PD8_EXPTOT") // "Exp Tudo"  
	 @ 022,235 BUTTON OemToAnsi(STR0041) SIZE 35,15 OF _oDlg PIXEL ACTION RecOriginal() // "Original"  
	 @ 022,275 BUTTON OemToAnsi(STR0042) SIZE 35,15 OF _oDlg PIXEL ACTION MudaStatus("DELETE") // "Exclui"    
	 
	 oGet := MsGetDados():New(50,05,235,315,nOpcx,"AllwaysTrue","AllwaysTrue","",.T.,_aEdit,2,.F.,)
	 oGet:nMax := nAcols   
	 
	 ACTIVATE MSDIALOG _oDlg CENTERED ON INIT EnchoiceBar(_oDlg,{||K555Filial(),_oDlg:End()},{||_nOpc:=2,_oDlg:End()})
	 
	 DbSelectArea(cAlias)
	 DbGoto(nReg)
	 
	 RestArea(_aArea)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KValFinManºAutor  ³Fabio Fongaro       º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o campo da Filial para Manutencao                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KValFilMan(_cFilMan,_cFilDesc,_oFilMan,_oFilDesc)
       Local _lRet     := .T.         
       Local _nHeader  := Len(aHeader)
       Local _nPosNome := ASCAN(aHeader,{|aCpo| aCpo[2]="PD8_NOME"})
       Local _nX       := 0
       
       _lRet     := ExistCpo("SM0",cEmpAnt+_cFilMan)
       
       If _lRet
            // Atualiza o nome da filial de base
       		_cFilDesc := SM0->M0_FILIAL
       		_oFilDesc:Refresh()                 
       		
       		// Atualiza o acols   
       		aCols := {}
       		
       		DbSelectAreA("PD8")
       		DbSetOrder(3) // PD8_FILIAL + PD8_FILEXP
       		DbSeek(xFilial("PD8")+_cFilMan)
       		While !Eof() .AND. PD8->PD8_FILIAL == xFilial("PD8") .AND. PD8->PD8_FILEXP == _cFilMan
       		
       		      AADD(aCols,ARRAY(_nHeader+1))
       		      
       		      For _nX := 1 To _nHeader
       		      	  If aCols[Len(aCols)][_nHeader] <> "V" // somente visualizar
		    		     aCols[Len(aCols)][_nX] := FIELDGET(FIELDPOS(aHeader[_nX][2]))
    		          Else
    		          	 aCols[Len(aCols)][_nX] := CriaVar(aHeader[_nX][2]) 
		    		  Endif
       		      Next _nX                    
       		      
       		      aCols[Len(aCols)][_nX] := .F.   
       		      
       		      DbSkip()
       		EndDo

       		// Organizando por ordem de nome
       		aCols  := ASort(aCols,,,{|aIni,aFim| aIni[_nPosNome] < aFim[_nPosNome] })
       		nAcols := Len(aCols)
	        oGet:nMax := nAcols
	        
	        n:=1 // Posiciona no 1o. item
       		
       		oGet:Refresh()
       EndIf
Return _lRet                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MudaStatusºAutor  ³ Fabio Fongaro      º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Muda o Status do campo informado para todos os             º±±
±±º          ³ registros                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MudaStatus(_cCampo)
       Local _nHeader  := Len(aHeader)
       Local _nPosTudo := 0
       Local _cExpTudo := "" 
       
       If _cCampo == "DELETE"
          _nPosTudo := _nHeader+1
          _cExpTudo := aCols[1][_nPosTudo]
          _cExpTudo := !_cExpTudo
       Else                
          _nPosTudo := ASCAN(aHeader,{|aCpo| aCpo[2]=_cCampo})  
          _cExpTudo := aCols[1][_nPosTudo]
	      _cExpTudo := If(_cExpTudo=="S","N","S")
       EndIf
       
       AEVAL(aCols,{|aCpo| aCpo[_nPosTudo] := _cExpTudo })
       
       oGet:Refresh()
Return .T.       

       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RecOrginalºAutor  ³Fabio Fongaro       º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Recupera a informacao do PD8 original para auxiliar o       º±±
±±º          ³usuario a restaurar as configuracoes padrao                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RecOriginal()
       Local _aArea      := GetArea()
       Local _cDirPadrao := ""
       Local _cTrbInd    := CriaTrab(nil,.F.)
       Local _nHeader    := Len(aHeader)
       Local _nPosNome   := ASCAN(aHeader,{|aCpo| aCpo[2]="PD8_NOME"})
       Local _nX         := 0
       
       If cPaisloc == "BRA"
       		_cDirPadrao := "\PADRAO\BRASIL\"
       ElseIF cPaisloc == "CHI"
       		_cDirPadrao := "\PADRAO\CHILE\"
       ElseIF cPaisloc == "MEX"
       		_cDirPadrao := "\PADRAO\MEXICO\"
       ElseIF cPaisloc == "ARG"
       		_cDirPadrao := "\PADRAO\ARGENTINA\"
       ElseIF cPaisloc == "EUA"
       		_cDirPadrao := "\PADRAO\EUA\"
       ElseIF cPaisloc == "COL"
       		_cDirPadrao := "\PADRAO\COLOMBIA\"
       ElseIF cPaisloc == "PAR"
       		_cDirPadrao := "\PADRAO\PARAGUAY\"
       ElseIF cPaisloc == "URU"
       		_cDirPadrao := "\PADRAO\URUGUAY\"
       ElseIF cPaisloc == "POR"
       		_cDirPadrao := "\PADRAO\PORTORICO\"
       ElseIF cPaisloc == "VEN"
       		_cDirPadrao := "\PADRAO\VENEZUELA\"
       ElseIF cPaisloc == "PER"
       		_cDirPadrao := "\PADRAO\PERU\"
       ElseIF cPaisloc == "PAN"
       		_cDirPadrao := "\PADRAO\PANAMA\"
       ElseIF cPaisloc == "EQU"
       		_cDirPadrao := "\PADRAO\EQUADOR\"
       ElseIF cPaisloc == "REP"
       		_cDirPadrao := "\PADRAO\REPUBLICA\"
       ElseIF cPaisloc == "SAL"
       		_cDirPadrao := "\PADRAO\ELSALVADOR\"
       ElseIF cPaisloc == "GUA"
       		_cDirPadrao := "\PADRAO\GUATEMALA\"   
       EndIf
       
       If MsgYesNo(OemToAnsi(STR0043)+; // "Esta opcao ira restaurar as configuracoes padrao do KRMS, assim como estavam apos a instalacao. "
                   OemToAnsi(STR0044)) // "Tem certeza que deseja restaurar estes dados?"
                   
          If !File(_cDirPadrao+"PD8.DBF")
             Aviso(	OemToAnsi(STR0045),; // "Processo Interrompido"
             		OemToAnsi(STR0046),; // "O arquivo PD8.DBF nao esta disponivel. Nao sera possivel recuperar a configuracao original"
             		{"OK"})
          Else   		
             
             aCols := {}
             MsOpenDBF(.T.,"DBFCDX",_cDirPadrao+"PD8","TRB")
             Index On PD8_FILIAL+PD8_NOME To &_cTrbInd
             DbGoTop()
             While !Eof()
             
       		      AADD(aCols,ARRAY(_nHeader+1))
       		      
       		      For _nX := 1 To _nHeader
       		      	  If aCols[Len(aCols)][_nHeader] <> "V" // somente visualizar
    		     aCols[Len(aCols)][_nX] := FIELDGET(FIELDPOS(aHeader[_nX][2]))
    		          Else
    		          	 aCols[Len(aCols)][_nX] := CriaVar(aHeader[_nX][2]) 
    		  Endif
       		      Next _nX                    
       		      
       		      aCols[Len(aCols)][_nX] := .F.   
       		      
       		      DbSkip()
       		 EndDo          
       		 
       		 // Organizando por ordem de nome
       		 aCols := ASort(aCols,,,{|aIni,aFim| aIni[_nPosNome] < aFim[_nPosNome] })
       		 nAcols := Len(aCols)
         oGet:nMax := nAcols
             
             // Posiciona no 1o item
         n := 1

       		 oGet:Refresh()
       		 
       		 DbCloseArea()
       		 FErase(_cTrbInd+OrdBagExt())
          EndIf
       EndIf     
       
       RestArea(_aArea)
Return .T.       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K555FilialºAutor  ³Fabio Fongaro       º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Mostra todas as filiais do SIGAMAT para escolher quais     º±±
±±º          ³ se deseja atualizar                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function K555Filial()
       Local _oDlg , _oFilial , _oSim , _oNao , _oTodos , _oOk , _oCanc

	   Local _aArea    := GetArea()
	   Local _aFilial  := {}
	   Local _nRec     := 0
	   Local _lTodos   := .F.
	   Local _lCheca   := .F.
	   Local _nX       := 0
	   Local _nOpc     := 2
	   Local _nCols    := 0
	   Local _nFils    := 0
	   Local _nPosFil  := 0
	   Local _nPosNome := ASCAN(aHeader,{|x| x[2]=="PD8_NOME" })
	   Local _nPosExp  := ASCAN(aHeader,{|x| x[2]=="PD8_LEXP" })
	   Local _nPosExpT := ASCAN(aHeader,{|x| x[2]=="PD8_EXPTOT" })
	   Local _nPosImp  := ASCAN(aHeader,{|x| x[2]=="PD8_LIMP" })
	   Local _nPosDel  := Len(aHeader)+1
	   
	   //Monta a Matriz com a relacao de Filiais
	   DbSelectArea("SM0")
	   _nRec := RecNo()
	   DbSeek( cEmpAnt )
	   DbEval( {|| AADD(_aFilial, {.F.,SM0->M0_CODFIL,SM0->M0_FILIAL}) },{|| SM0->M0_CODIGO == cEmpAnt })
	   DbGoTo(_nRec)       
	   
	   //Monta a tela para escolher quais filiais escolher para atualizar
	   DEFINE MSDIALOG _oDlg TITLE "Seleciona Filiais Para Ajuste" FROM 0,0 To 350,350 PIXEL
	   
       _oSim    := LoadBitmap(GetResources(), "BR_VERDE")
       _oNao    := LoadBitmap(GetResources(), "BR_VERMELHO")
       
       @ 5,5 LISTBOX _oFilial FIELDS HEADER SPACE(1),"Codigo","Nome" SIZE 165,115 OF _oDlg PIXEL
       _oFilial:SetArray(_aFilial)
       _oFilial:bLine := {|| {If(	_aFilial[_oFilial:nAt,1],_oSim,_oNao)	,;
       								_aFilial[_oFilial:nAt,2]				,;
       								_aFilial[_oFilial:nAt,3] }}
       								
       _oFilial:bLDblClick := {|| 	_aFilial[_oFilial:nAt,1] := If(_aFilial[_oFilial:nAt,1],.F.,.T.) 		,;
       								_oFilial:DrawSelect()													,;
       								_lTodos := .T.															,;
       								AEval(_aFilial,{|aLin| _lTodos := If(_lTodos .AND. aLin[1],.T.,.F.)})	,;
       								_oTodos:Refresh() }
       								
       @ 130,010 BitMap Resource "BR_VERDE" 	Size 7,7 Of _oDlg Pixel
       @ 140,010 BitMap Resource "BR_VERMELHO"  Size 7,7 Of _oDlg Pixel
       
       @ 130,20 SAY OemToAnsi(STR0047) SIZE 100,7 Of _oDlg PIXEL // "Seleciona a Filial"    
       @ 140,20 SAY OemToAnsi(STR0048) SIZE 100,7 Of _oDlg PIXEL // "Nao Seleciona a Filial" 

       @ 130,90 CHECKBOX _oTodos VAR _lTodos PROMPT OemToAnsi(STR0049) SIZE 100,7 OF _oDlg PIXEL // "Todas as Filiais"
       _oTodos:blClicked := { || AEVAL(_aFilial,{|aLin| aLin[1] := IIF(_lTodos,.T.,.F.)}),_oFilial:Refresh() }
       
       DEFINE SBUTTON _oOk   TYPE 1 FROM 160,108 ENABLE OF _oDlg ACTION ( 	_lCheca := .F. 											,;
       																		AEval(_aFilial,{|x| _lCheca := If(x[1],.T.,_lCheca)}) 	,;
       																		If(_lCheca,(_nOpc:=1,_oDlg:End()),_oDlg:Refresh()) )
       																		
       DEFINE SBUTTON _oCanc TYPE 2 FROM 160,140 ENABLE OF _oDlg ACTION (	_nOpc := 2	,;
       																		_oDlg:End() )

       ACTIVATE MSDIALOG _oDlg CENTERED                              
       
       // Se foram selecionadas as filias
       If _nOpc == 1        
       
          // Efetua o processo com os campos do Acols
          For _nCols := 1 To Len(aCols)
          
              DbSelectArea("PD8")
              DbSetOrder(1) // PD8_FILIAL + PD8_NOME
              
              If DbSeek(xFilial("PD8")+aCols[_nCols][_nPosNome])
              
                 // Ajusta os existentes
                 While !Eof() .AND. PD8->PD8_FILIAL == xFilial("PD8") .AND. PD8->PD8_NOME == aCols[_nCols][_nPosNome]
                       _nPosFil := ASCAN(_aFilial,{|x| x[2] = PD8->PD8_FILEXP}) 
                       
                       // Procura se tem a filial no arquivo e ajusta se a filial foi escolhida
                       If _nPosFil > 0 .AND. _aFilial[_nPosFil][1]
                          KReplPD8(PD8->PD8_FILEXP,aCols[_nCols],.F.)
                       EndIf
                       
                       DbSkip()
                 EndDo                  
                 
                 // Cria os inexistentes
                 DbSetOrder(3) // PD8_FILIAL + PD8_FILEXP
                 For _nFils := 1 To Len(_aFilial)
                     If !DbSeek(xFilial("PD8")+_aFilial[_nFils][2]) .AND. _aFilial[_nFils][1]
                        KReplPD8(_aFilial[_nFils][2],aCols[_nCols],.T.)
                     EndIf
                 Next _nFils   
              
              // Se nao existir a descricao anteriormente   
              Else

                 For _nFils := 1 To Len(_aFilial)
                     If _aFilial[_nFils][1]
                        KReplPD8(_aFilial[_nFils][2],aCols[_nCols],.T.)
                     EndIf
                 Next _nFils   

              EndIf         
          Next _nCols             
          
       EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KReplPD8  ºAutor  ³Fabio Fongaro       º Data ³  03/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a atualizacao do registro no PD8                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KReplPD8(_cFil,_aCpo,_lNew)
Local _nX := 0
       
_lNew := If(_lNew==nil,.F.,_lNew)
       
RecLock("PD8",_lNew)
       
If _lNew
	Replace PD8->PD8_FILIAL With xFilial("PD8")
	Replace PD8->PD8_FILEXP With _cFil
EndIf
       
For _nX := 1 To Len(_aCpo)-1
	FieldPut(FieldPos(aHeader[_nX][2]),_aCpo[_nX])
Next _nX
       
If _aCpo[_nX] // Se estiver marcado foi deletado
	DbDelete()
EndIf
       
MsUnlock()
Return Nil       
