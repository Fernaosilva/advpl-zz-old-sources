#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA100TRF  ºAutor  ³Donizete            º Data ³  05/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Este programa imprimirá uma carta autorização de transfe-  º±±
±±º          ³ rencia apos confirminação da inclusão.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PE disparado após o usuário confirmar a transferência      º±±
±±º          ³ bancária (Financeiro + Atualizações + Mov.Bancário +       º±±
±±º          ³ transferência bancária.                                    º±±
±±º          ³ Especifico para o Cliente: CROWN CORK.                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³14/06/07³Mudanca de Razao Social para CEMA                ³±±
±±³Luiz Cesar  ³14/04/08³Geracao de Bordero P/Banco do Brasil.            ³±±
±±³Alberto     ³22/09/08³Utilizar o SM0->NOMECOM para identificar a razao ³±±
±±³            ³        ³social da empresa.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FA100TRF()

// Só processe se for transferencia (ignora estorno da transferência).
If ParamIxb[15]
	Return(.T.)
EndIf

// Inicializa Variáveis.
Private	_cBcoO		:= ParamIxb[1]
Private	_cAgO		:= ParamIxb[2]
Private	_cCtaO		:= ParamIxb[3]
Private	_cBcoD		:= ParamIxb[4]
Private	_cAgD		:= ParamIxb[5]
Private	_cCtaD		:= ParamIxb[6]
Private _cMoeda     := ParamIXb[7]
Private	_nVr		:= ParamIxb[9] 
Private	_cNumDoc	:= Alltrim(ParamIxb[8])
Private	_Area	 	:= GetArea()
Private	_cNomBcoO   := ""
Private	_cCont		:= ""
Private	_cFax		:= ""
Private	_cTel		:= ""
Private	_lOk		:= .T.
Private _nMes		:= Month(ddatabase)
Private _cMes		:= ""
Private _cData		:= Alltrim(SM0->M0_CIDENT) + ", "
Private  cDescri	:= ""
Private nBegin 		:= 0
Private nTamDesc 	:= 75
Li		      		:= 5 // Numero da linha a ser impressa
Private nCol 		:= 5 // Numero da coluna a ser impressa
Private _cTipoTrf	:= Iif(ParamIxb[9] < 5000,"DOC-D","TED-D")+ "                "

//Private _cDest		:= ParamIxb[11] + "                                 "
*------------------------------------------------*
* Alterado em 14/06/07 por Marion - Razao Social CEMA *
*------------------------------------------------*
*------------------------------------------------*
* Alterado em 22/09/08 por Alberto                     *
*------------------------------------------------*
Private _cDest		:= Upper(SM0->M0_NOMECOM) + "                              " 
//Private _cDest		:= "CROWN EMBALAGENS METALICAS DA AMAZONIA S/A. (CEMA)                              "
*------------------------------------------------*
Private _cCNPJ		:= SM0->M0_CGC
*------------------------------------------------*
* Alterado em 14/06/07 por Marion - Razao Social CEMA *
*------------------------------------------------*
*------------------------------------------------*
* Alterado em 22/09/08 por Alberto                     *
*------------------------------------------------*
Private	_cNomeEmp	:= Upper(SM0->M0_NOMECOM) 
//Private	_cNomeEmp	:= "CROWN EMBALAGENS METALICAS DA AMAZONIA S/A. (CEMA)"
*------------------------------------------------*
Private _cObs		:= Space(150)
nOpca := 0

If _nMes==1
	_cMes := "Janeiro"
ElseIf _nMes==2
	_cMes := "Fevereiro"
ElseIf _nMes==3
	_cMes := "Março"
ElseIf _nMes==4
	_cMes := "Abril"
ElseIf _nMes==5
	_cMes := "Maio"
ElseIf _nMes==6
	_cMes := "Junho"
ElseIf _nMes==7
	_cMes := "Julho"
ElseIf _nMes==8
	_cMes := "Agosto"
ElseIf _nMes==9
	_cMes := "Setembro"
ElseIf _nMes==10
	_cMes := "Outubro"
ElseIf _nMes==11
	_cMes := "Novembro"
ElseIf _nMes==12
	_cMes := "Dezembro"
EndIf	

_cData	:= Alltrim(_cData) + StrZero(day(ddatabase),2) + " de " + Alltrim(_cMes) + " " + StrZero(year(ddatabase),4) + "."

// Variáveis de Impressão.
Private cTitulo := "Impressao de Carta"
Private wnrel
Private cAlias   := "SA6"      // Alias do Arq. Principal
Private nomeprog := "FA100TRF" // Nome do Relatorio
Private cPerg    := ""   // Nome do Grupo de Perguntas
Private cDesc1   := "Impressão de Carta de Transferência" // Descricao do Rel
Private cDesc2   := "" // Descricao do Rel
Private cDesc3   := "."       // Descricao do Rel
Private lHaDic   := .F. // Habilita o Dic. de Dados
Private aOrd     := {}  // Array com as ordens de indexacao do Arq. Principal
Private lHaCpr   := .T. // Habilita alteracao de compressao do relatorio
Private cTamanho := "P" // Tamanho do relatorio P = 80 Cols M = 120 ColS G = 232 Cols

Private aReturn  := { "Zebrado",; //  Tipo formulario
                              1,;  //  Numero de Vias
                    "Expedicao",;  //  Destinatario
                              1,;  //  Formato (1-Comprimido, 2-Normal)
                              3,;  //  Midia (1-?, 2-?, 3 - Direto na Porta)
                              1,;  //  Porta (1- LPT1, 4 - Com1)
                             "",;  //  Filtro
                               1}  //  Ordem a ser selecionada
Private aDriver  := {}  // Array que recebera as config. do .drv
Private nLastKey := 0   // Ultima tecla

/* - Luiz Cesar - 14/04/2008 - Geracao de Bordero */ 
Private _cModPgto  := CriaVar("EA_MODELO")
Private _cTipoPag 	:= CriaVar("EA_TIPOPAG")
Private _cNumBor 	:= Space(6)
Private _cNBAnt     := Space(6)
Private _cContaBB   := GETMV("CE_CONTABB")       
Private _cxPref     := Alltrim(GETMV("CE_PREFTED"))

/* - Luiz Cesar - 14/04/2008 - Geracao de Bordero */ 
if Alltrim(_cContaBB) = Alltrim(_cBcoO)+Alltrim(_cCtaO) .and. Alltrim(_cMoeda) = "TB"

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica numero do ultimo Bordero Gerado                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   _cNumBor := Soma1(Pad(GetMV("MV_NUMBORP"),Len(SE2->E2_NUMBOR)),Len(SE2->E2_NUMBOR))
   While !MayIUseCode( "E2_NUMBOR"+xFilial("SE2")+_cNumBor)  //verifica se esta na memoria, sendo usado
     	_cNumBor := Soma1(_cNumBor)										// busca o proximo numero disponivel 
   EndDo                                           

Elseif substr(_cNumdoc,1,3) = _cxPref
       Alert("A numeracao do documento e utilizada para o Banco do Brasil, Conta: "+Alltrim(_cContaBB)+ " Favor verificar !!!")
       Return (.f.)
endif

_cNBAnt := _cNumbor

oDlg := oSend( MSDialog(), "New", 5, 10, 25, 63,"Carta de Transferência / Dados do Bordero",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 25,018 Say " Tipo de Transferencia:"
@ 25,075 Get _cTipoTrf
@ 40,018 Say " Destinatário: " 
@ 40,050 Get _cDest
@ 55,018 Say " CNPJ: " 
@ 55,050 Get _cCNPJ Picture "@R 99.999.999/9999-99" Size 100,50
@ 70,018 Say " Texto Complementar: " 
@ 70,075 Get _cObs Size 110,100

/* - Luiz Cesar - 14/04/2008 - Geracao de Bordero */ 

if Alltrim(_cContaBB) = Alltrim(_cBcoO)+Alltrim(_cCtaO) .and. Alltrim(_cMoeda) = "TB"  
   
   if _cBcoO=_cBcoD
      _cModPgto="01"
   else
      _cModPgto="03"   
   endif
  
   @ 85,018 Say " Bordero: "
   @ 85,050 GET _cNumbor        		SIZE 32, 10 Picture "@!"  Valid VerBord()
   @ 100,018 Say " Modelo: "
   @ 100,050 GET _cModPgto        		SIZE 18, 10 Picture "@!"  Valid ExistCpo("SX5", + "58" + _cModPgto) F3 "58"
   @ 115,018 Say "Tipo Pagto: "
   @ 115,050 GET _cTipoPag        		SIZE 18, 10 Picture "@!"  Valid ExistCpo("SX5", + "59" + _cTipoPag) F3 "59"
Endif
*
bOk     := {||nOpcA := 1, oSend(oDlg, "End")}
bCancel := {||nOpcA := 0, oSend(oDlg, "End")}
bInit   := {|| EnchoiceBar(oDlg, bOk, bCancel) }
*
oSend( oDlg, "Activate",,,,.T.,,, bInit )
*    
If nOpca == 0
  Return
EndIf
MsAguarde({|| OkProc() },"Aguarde Gerando Bordero - " +_cNumbor,"Este processamento poderá levar alguns minutos...")

RestArea(_Area)
Return(_lOk)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OKPROC  ºAutor  ³DONIZETE              º Data ³  05/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OkProc()

	dbSelectArea("SA6")
	dbSetOrder(1)
	dbSeek(Xfilial("SA6") + _cBcoO + _cAgO + _cCtaO )
	_cNomBcoO	:= SA6->A6_NOME
	_cCont		:= SA6->A6_CONTATO
	_cFax		:= SA6->A6_FAX
	_cTel		:= SA6->A6_TEL
	
	dbSeek(Xfilial("SA6") + _cBcoD + _cAgD + _cCtaD)
	_cNomBcoD	:= SA6->A6_NOME
	
	wnrel := SetPrint(cAlias,NomeProg,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,lHaDic,aOrd,lHaCpr,cTamanho)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,cAlias)
	
	If nLastKey == 27
	   Return
	Endif

    if Alltrim(_cContaBB) = Alltrim(_cBcoO)+Alltrim(_cCtaO) .and. Alltrim(_cMoeda) = "TB"  
       GeraBordero() // Gera bordero de Pagamentos
    endif   
	
	okRunReport()

Return
   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GERABORDERO ºAutor  ³Luiz Cesar        º Data ³  14/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao de Bordero Banco do Brasil                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function GeraBordero()

Local _cFornCrw := GetMV("CE_FORNALU")

DbselectArea("SEA")

If Reclock("SEA",.T.)     

   SEA->EA_FILIAL   := xFilial("SEA")
   SEA->EA_PORTADO  := _cBcoO
   SEA->EA_AGEDEP   := _cAgO
   SEA->EA_NUMCON   := _cCtaO
   SEA->EA_PREFIXO  := substr(_cNumdoc,1,3)
   SEA->EA_NUM      := substr(_cNumDoc,4,6)
   SEA->EA_CART     := "P"
   SEA->EA_MODELO   := _cModPgto
   SEA->EA_TIPOPAG  := _cTipoPag
   SEA->EA_FILORIG  := SM0->M0_CODFIL 
   SEA->EA_NUMBOR   := _cNumbor
   SEA->EA_DATABOR  := dDatabase      
   SEA->EA_TIPO     := "NF" 
   SEA->EA_FORNECE  := substr(_cFornCrw,1,6)
   SEA->EA_LOJA     := substr(_cFornCrw,7,2)
   
   MsUnlock()
   FKCOMMIT()
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Grava o numero do bordero atualizado                         ³
    //³ Utilize sempre GetMv para posicionar o SX6. N„o use SEEK !!! ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX6")
   	GetMv("MV_NUMBORP")
   	// Garante que o numero do bordero seja sempre superior ao numero anterior
   	If SX6->X6_CONTEUD < _cNumbor
	   RecLock("SX6",.F.)
       SX6->X6_CONTEUD := _cNumbor
	   msUnlock()          	                                 
	EndIf                  
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OKRUNREPORT ºAutor  ³Donizete          º Data ³  05/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao do Relatorio                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function okRunReport()

aDriver := ReadDriver()
	If cTamanho == 'P' .AND. aReturn[4] == 1 //Ret.Normal
    	@000,000 PSAY &(aDriver[1])
	ElseIf cTamanho == 'P' .AND. aReturn[4] == 2//Ret.Compr.
		@000,000 PSAY &(aDriver[2])
  	ElseIf cTamanho == 'M' .AND. aReturn[4] == 1
    	@000,000 PSAY &(aDriver[3])
  	ElseIf cTamanho == 'M' .AND. aReturn[4] == 2
    	@000,000 PSAY &(aDriver[4])
  	ElseIf cTamanho == 'G'
    	@000,000 PSAY &(aDriver[5])
	EndIf                                       
  
  // 3 paisagem normal
  // 4 pai compr.
  // 5 E 6 20 CCPP

	@li,nCol PSAY _cNomeEmp
	
	li++
	@li,nCol PSAY Alltrim(SM0->M0_ENDENT) + Iif(!Empty(SM0->M0_COMPENT)," - " + Alltrim(SM0->M0_COMPENT),"") + ;
		Iif(!Empty(SM0->M0_BAIRENT)," - " + Alltrim(SM0->M0_BAIRENT),"")
	
	li++
	@li,nCol PSAY Alltrim(SM0->M0_CIDENT) + "/" + Alltrim(SM0->M0_ESTENT) + " - Brazil" + ;
		Iif(!Empty(SM0->M0_CEPENT)," - " + Alltrim(SM0->M0_CEPENT),"") 
	li++
	@li,ncol PSAY "Main Phone: " + SM0->M0_TEL
		
	li := li + 3     
	@li,nCol PSAY Alltrim(_cData) + " (Transf.No." + _cNumDoc + " - Bordero.No. "+_cNumbor +")" 
	
	li := li + 4
	@li,nCol PSAY "Ao"
	
	li++
	@li,nCol PSAY _cNomBcoO
	
	li++
	@li,nCol PSAY "Atenção: (Gerência) " + _cCont
	
	li++
	@li,nCol PSAY "Fax    : " + _cFax
	
	li++
	@li,nCol PSAY "Tel    : " + _cTel
	
	li := li + 3
	cDescri := "Solicitamos e autorizamos o débito de R$ " + alltrim(transform(_nVr,"@E 999,999,999.99"))
	cDescri := cDescri + "(" + Extenso(_nVr) + ") " + ;
		" de nossa conta corrente n. " + Alltrim(_cCtaO) + " agência " + Alltrim(_cAgO) + ","
	cDescri	:= cDescri + " para fins de transferência através de " + Alltrim(_cTipoTrf) + ;
		" para a conta corrente da " + Alltrim(_cDest) + " conforme dados abaixo:"
	
	nLinha:= MLCount(cDescri,nTamDesc)
	 
	@ li,nCol PSAY MemoLine(cDescri,nTamDesc,1)
	 
	For nBegin := 2 To nLinha
		li++
		@ li,nCol PSAY Memoline(cDescri,nTamDesc,nBegin)
	Next nBegin
	
	li := li + 3
	@li,nCol PSAY "Favorecido: " + _cDest
	li++
	@li,nCol PSAY "CNPJ      : " + Transform(_cCNPJ,"@R 99.999.999/9999-99")
	li++
	@li,nCol PSAY "Banco     : " + _cNomBcoD
	li++
	@li,nCol PSAY "Agência   : " + _cAgD
	li++
	@li,nCol PSAY "N. C/C    : " + _cCtaD
	li++
	@li,nCol PSAY "Valor     : R$ " + Alltrim(Transform(_nVr,"@E 999,999,999.99"))

	li := li + 2
	
	nLinha:= MLCount(_cObs,nTamDesc)
	 
	@ li,nCol PSAY MemoLine(_cObs,nTamDesc,1)
	 
	For nBegin := 2 To nLinha
		li++
		@ li,nCol PSAY Memoline(_cObs,nTamDesc,nBegin)
	Next nBegin
		
	li := li + 3
	
	cDescri := "Colocamo-nos a disposição para quaisquer esclarecimentos que se fizerem necessários."
	
	nLinha:= MLCount(cDescri,nTamDesc)
	 
	@ li,nCol PSAY MemoLine(cDescri,nTamDesc,1)
	 
	For nBegin := 2 To nLinha
		li++
		@ li,nCol PSAY Memoline(cDescri,nTamDesc,nBegin)
	Next nBegin
	
		
	li := li + 3
	@li,nCol PSAY "Atenciosamente,"
	
	li := li + 5
	@li,nCol PSAY _cNomeEmp

	li := 5
	@ li,0 PSAY " "
	SetPrc(0,0)

	If aReturn[5]== 3
	  @ li,nCol Psay CHR(27)+"@" // Volta a impressora para as configuracoes originais
	EndIf
	
	SET DEVICE TO SCREEN
	
	If aReturn[5]==1
	   dbCommitAll()
	   SET PRINTER TO
	   OurSpool(wnrel)
	Endif
	
	MS_FLUSH()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VERBORD   ºAutor  ³Luiz Cesar          º Data ³  14/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao para numero do Bordero                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Verbord()
Local _cRet := .T.
SEA->(dbsetorder(2))
IF SEA->(dbseek(xfilial("SEA")+_cNumbor+"P")) .AND. (_cModPgto <> SEA->EA_MODELO .OR.( SEA->EA_PORTADO <> _cBcoO ;
                                                                                 .AND. SEA->EA_AGEDEP <> _cAgO     .AND. SEA->EA_NUMCON  <> _cCtaO ))
   Alert("Bordero " +_cNumBor + " - Invalido !!!")
   _cNumbor := _cNBAnt
   dlgrefresh(oDlg)
   _cRet := .F.                                           
Endif                                              
Return(_cRet)

*
*

