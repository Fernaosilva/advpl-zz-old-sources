#include "Protheus.CH"

Static cDirPls := "" // Retorno da funcao com o diretorio para gravacao.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ UPLSM02 ณ Autor ณ Antonio de Padua     ณ Data ณ 22.11.2002 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Emissao de arquivo de remessa para carteirinha.            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Advanced Protheus                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ _nTipo := 1 - Apos o cadastro do usuario                   ณฑฑ
ฑฑณ          ณ _nTipo := 2 - Geracao por lote                             ณฑฑ
ฑฑณ          ณ _nTipo := 3 - Imprime Usuario Posicionario                 ณฑฑ
ฑฑณ          ณ _nTipo := 4 - Imprime Familia Posicionario                 ณฑฑ
ฑฑณ          ณ _nTipo := 5 - Re-Imprime lote                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alterao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRafael M.   ณ11/02/04ณXXXXXXณAlteracoes de acordo com as definicoes UNIณฑฑ
ฑฑณQuadrotti   ณ        ณ      ณMED. Documntacao:Formulario projeto Emis- ณฑฑ
ฑฑณ            ณ        ณ      ณsao de carteirinhas.                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function UPLSM02()
Local lEnd := .F.          
Local aRet := {}
Local lImp := .t.
Local dDatVal := NIL
Private nTotal := 100
Private lAbortprint := .f.

_nTipo   := If(Len(paramixb)>=5,paramixb[5],NIL)
lReemite := If(Len(paramixb)>=6,paramixb[6],NIL)
lImp     := If(Len(paramixb)>=7,paramixb[7],NIL)
dDatVal  := If(Len(paramixb)>=8,paramixb[8],NIL)

Processa({|lEnd|aRet:=U_UPLSEXEC(_nTipo,lReemite,lImp,dDatVal)},"Gerando dados do cartใo magn้tico.",,.T.)

Return (aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณUPLSEXEC  บAutor  ณMicrosiga           บ Data ณ  02/17/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que efetua a geracao dos cartoes magneticos          บฑฑ
ฑฑบ          ณEsta segunda funcao eh para a utilizacao da PROCESSA        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPLSEXEC(_nTipo,lReemissao,lImp,dDatVal)

Local cSQL 			:= "" 		// Utilizada para query
Local cPerg   		:= "PLSEXP"	// Pergunte padrao
Local cOperadora	:= ""		// Operadora
Local cUniLocal		:= ""		// Filtro para geracao de dados
Local cTipoGrupo	:= ""		// Tipo do grupo - Fisica/juridica
Local cEmpDe		:= ""		// empresa de
Local cEmpAte		:= ""		// Empresa ate
Local cDeCont		:= ""		// Contrato de 
Local cAteCont		:= ""		// Contrato Ate
Local cDeSubCont	:= ""		// Subcontrato de
Local cAteSubCont	:= ""		// Subcontrato ate
Local cMatrDe		:= ""		// Matricula de
Local cMatrAte		:= ""		// Matricula Ate
Local cDirGrava	    := GetNewPar("MV_PLSDIRCAR","C:\")	// Diretorio de gravacao
Local nQtd    		:= 0		// Quantidade de itens no arquivo texto.
Local aStruc  		:= {}       // Estrutura do arquivo com os dados selecionados
Local cTrb 			:= ""		// Arquivo de trabalho.
Local aHeader		:= {}		// Array com as informacoes do cabecalho de msgs da carteirinha
Local aFooter		:= {}		// Array com as informacoes do rodape de msgs da carteririnha
Local cDataNasc 	:= ""		// Data de Nascimnto
Local cDataInsc 	:= ""		// Data da inscricao
Local cDataValid	:= ""		// Data de validade
Local nI			:= 0		// Contador do for.
Local nCarencia		:= 0	    // Contador do for.
Local nRodape		:= 0	    // Contador do for.
Local aRetNome		:= {}		// Retorno de funcao que retorna a razao social.
Local cMotivo		:= "" 		// Motivo do cartao
Local dData1        := CtoD("")  // Data inicial de validade do cartao para atualizar
Local dData2        := CtoD("")  // Data Final de validade do cartao para atualizar
Local cCodInt 		:= ""
Local nValid		:= GetNewPar("MV_PLSVLCAR",365) // Validade do cartao magnetico.
Local cNLin 		:= ""
Local nH			:= 0
Local nLinha		:= 0
Local nValor		:= 0
Local nRecno
LOCAL aRetVlrCar    := {}
LOCAL lOK           := .T.
Local cMudaVal      := ""
Local cCodigo       := "AVULSA"
Local cArquivo
Local aRecno := {}
Local cSelect1 := ""
Local cSelect2 := ""
Local nLayOut  := Val(GetNewPar("MV_PLSLCAR","1"))  // TIPO LAY-OUT DA CARTEIRINHA 1=PLS  2=PTU

If dDatVal == NIL
   dDatVal       := CtoD("")
EndIf   


DEFAULT _nTipo 	:= 2 //Por Lote 1=Apos a geracao da familia.
DEFAULT lReemissao := .f.
DEFAULT lImp       := .T.

cArquivo := DTOS(date())+STRTRAN(TIME(),":","")+"_"+Iif(cTipoGrupo=="1","PF3","PJ3")+"LOTE.TXT" //PF3 - Pessoa Fisica Renovacao // PJ3- Pessoa juridica renovacao.

If _nTipo == 1
   cMotivo := GetNewPar("MV_PLSMP1V","4") //Emissao da primeira via da carteirnha
   cCodInt := BA3->BA3_CODINT
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPessoa juridica nao emite cartao apos a inclusao da familia.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   If BA3->BA3_TIPOUS == '2'
   		Return({.F.,{}})
   EndIf		
   If lImp
      cCodigo := PLSA262NUM(cCodInt)
      BDE->(DbSetOrder(1))
      BDE->(RecLock("BDE",.T.))
      BDE->BDE_FILIAL := xFilial("BDE")
      BDE->BDE_CODINT := cCodInt
      BDE->BDE_CODIGO := cCodigo
      BDE->BDE_UNILOC := "1"
      BDE->BDE_TIPGRU := "3"
      BDE->BDE_STACAR := "2"
      BDE->BDE_TIPGER := Str(1,1)
      BDE->(DbUnlock())
   EndIf
   
ElseIf _nTipo == 2
   cCodigo := paramixb[1]
   cMotivo := paramixb[2]    
   cCodInt := paramixb[3]
   oDlg	   := paramixb[4]
ElseIf _nTipo == 3 .Or. _nTipo == 4 // imprime usuario ou familia posicionado
   cMotivo  := paramixb[2]    
   cCodInt  := paramixb[3]
   oDlg	    := paramixb[4]
   cCodigo  := paramixb[1]
   cArquivo := DTOS(date())+STRTRAN(TIME(),":","")+"_"+Iif(BDE->BDE_TIPGRU=="1","PF3","PJ3")+"LOTE.TXT"
ElseIf _nTipo == 5
   cCodigo := BDE->BDE_CODIGO
   cCodInt  := BDE->BDE_CODINT
Endif   

BPX->(DbSetOrder(1))
BPX->(DbSeek(xFilial()+cCodInt+cMotivo))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Busca seus parametros...                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (_nTipo == 2)
	cOperadora		:= M->BDE_CODINT // Operadora   
	cUniLocal		:= Val(M->BDE_UNILOC)
	cTipoGrupo		:= M->BDE_TIPGRU
	cEmpDe			:= M->BDE_EMPDE
	cEmpAte			:= M->BDE_EMPATE
	cDeCont			:= M->BDE_CONDE
	cAteCont		:= M->BDE_CONATE
	cDeSubCont		:= M->BDE_SUBDE
	cAteSubCont		:= M->BDE_SUBATE
	cMatrDe			:= M->BDE_MATDE
	cMatrAte		:= M->BDE_MATATE
	cDirGrava	    := Alltrim(M->BDE_DIRGRV)
    dData1          := M->BDE_DATA1
    dData2          := M->BDE_DATA2
    cMudaVal        := M->BDE_MUDVAL
    dDatVal         := M->BDE_DATVAL
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNome do arquivo que sera gerado.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   cArquivo := DTOS(date())+STRTRAN(TIME(),":","")+"_"+Iif(cTipoGrupo=="1","PF3","PJ3")+"LOTE.TXT" //PF3 - Pessoa Fisica Renovacao // PJ3- Pessoa juridica renovacao.



ElseIf _nTipo == 1 // emissao apos geracao da familia.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNome do arquivo que sera gerado.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   cArquivo := "cm"+AllTrim(BA3->BA3_CONEMP)+".TXT"
Endif



If nLayOut == 1  // Lay-Out botucatu
   //Tarja magnetica
   Aadd(aStruc,{"TARJAMAG1"		,"C",34,0})
   Aadd(aStruc,{"TARJAMAG2"		,"C",30,0})//NOME DO USUARIO
    
   //Frente do Cartao
   Aadd(aStruc,{"SINGULAR"			,"C",04,0})                     
   Aadd(aStruc,{"EMPRESA"			,"C",04,0})
   Aadd(aStruc,{"INSCRICAO"		,"C",06,0})
   Aadd(aStruc,{"GRAUDEPEN"		,"C",02,0})
   Aadd(aStruc,{"DIGITO"			,"C",01,0})
   Aadd(aStruc,{"CONTRATACA"		,"C",15,0})
   Aadd(aStruc,{"NOMEUSUARI"		,"C",30,0}) 
   Aadd(aStruc,{"DTNACTO" 			,"C",10,0})
   Aadd(aStruc,{"DTVALID"			,"C",10,0})
   Aadd(aStruc,{"DTINC"			,"C",10,0})
   Aadd(aStruc,{"PLANO"			,"C",04,0})
   Aadd(aStruc,{"TPCONTRATO"  		,"C",04,0})
   Aadd(aStruc,{"RZSOCIAL"			,"C",40,0})

   //Verso do Cartao
   Aadd(aStruc,{"INFORMACOE"		,"C",11,0})
   Aadd(aStruc,{"MENSAGEM1"		,"C",30,0})
   Aadd(aStruc,{"MENSAGEM2"		,"C",30,0})
   Aadd(aStruc,{"MENSAGEM3"		,"C",30,0})
   Aadd(aStruc,{"MENSAGEM4"		,"C",30,0})
   Aadd(aStruc,{"MENSAGEM5"		,"C",30,0})
   Aadd(aStruc,{"MENSAGEM6"		,"C",30,0})
   Aadd(aStruc,{"MENSAGEM7"		,"C",30,0})
   Aadd(aStruc,{"MENSAGEM8"		,"C",30,0})
ElseIf nLayOut == 2 // lay-out PTU
   Aadd(aStruc,{"SEP01"	   	    ,"C",10,0})  // PREENCHER COM #DCC##EMB#
   Aadd(aStruc,{"CODSISCOP"		,"C",01,0})
   Aadd(aStruc,{"BRANCO01"		,"C",01,0})
   Aadd(aStruc,{"UNIBENEF"		,"C",03,0})
   Aadd(aStruc,{"BRANCO02"		,"C",01,0})
   Aadd(aStruc,{"EMPRESA"		,"C",04,0})
   Aadd(aStruc,{"INSCRICAO"		,"C",06,0})
   Aadd(aStruc,{"GRAUDEPEN"		,"C",02,0})
   Aadd(aStruc,{"BRANCO03"		,"C",01,0})
   Aadd(aStruc,{"DIGITO"		,"C",01,0})
   Aadd(aStruc,{"BRANCO04"		,"C",05,0})

   Aadd(aStruc,{"DTNACTO" 		,"C",06,0})
   Aadd(aStruc,{"BRANCO05"		,"C",03,0})
   Aadd(aStruc,{"CONTRATACA"	,"C",08,0})
   Aadd(aStruc,{"BRANCO06"		,"C",03,0})
   Aadd(aStruc,{"DTVALID"		,"C",06,0})

   Aadd(aStruc,{"NOMEUSUARI"	,"C",25,0}) 
   Aadd(aStruc,{"BRANCO07"		,"C",05,0})
   Aadd(aStruc,{"LOCALCOB"		,"C",04,0})
   Aadd(aStruc,{"BRANCO08"		,"C",01,0})
   Aadd(aStruc,{"DESPLA"		,"C",17,0})
   Aadd(aStruc,{"BRANCO09"		,"C",01,0})
   Aadd(aStruc,{"ABRANG"  		,"C",02,0})
   Aadd(aStruc,{"BRANCO10"		,"C",01,0})
   Aadd(aStruc,{"EMPRESA2" 		,"C",04,0})
   Aadd(aStruc,{"DTTERMVIG"	    ,"C",11,0})
   Aadd(aStruc,{"BRANCO11"		,"C",03,0})
   Aadd(aStruc,{"NOMEEMP" 		,"C",18,0})

   Aadd(aStruc,{"SEP02"	   	    ,"C",05,0})  // PREENCHER COM #ENC#
   Aadd(aStruc,{"TARJAMAG1"		,"C",26,0})
   Aadd(aStruc,{"TARJAMAG2"		,"C",40,0})
   Aadd(aStruc,{"TARJAMAG3"		,"C",40,0})
   Aadd(aStruc,{"SEP03"	  	    ,"C",11,0})  //PRENCHER COM #END#@@@@@@
Else
   MsgStop("Lay-Out invalido")   
   Return {.f.,{0}}
EndIf   

cTrb := CriaTrab(aStruc,.T.)

DbUseArea(.T.,,cTrb,"Dados",.T.)

If (_nTipo == 2) //PorLote - Chamada do Menu
		cSelect1 := "SELECT   Count(*) TOTAL "
						
		cSelect1 += " FROM "+	RetSQLName("BA1")+" BA1 , "+;
							RetSQLName("BTS")+" BTS , "+; 
							RetSQLName("BA3")+" BA3 , "+;
							RetSQLName("BI3")+" BI3  "


		cSelect2 := "SELECT   BA1.R_E_C_N_O_ AS BA1REG	, "	+;
						" BA1_DATNAS	,BA1_DATINC	, " +;
						" BA1_DTVLCR	,BA1_TIPREG	, " +;
						" BA1_CODINT	,BA1_CODEMP	, " +;
						" BA1_MATRIC 	,BA1_TIPREG	, " +;
						" BA1_DIGITO 	,BA1_NOMUSR , " +;
						" BA1_DATCAR 	,BA1_VIACAR	, " +;
						" BA1_OPERES    ,BI3_ABRANG , " +; 
						" BA3_CODPLA    ,BA3_VERSAO , " +; 
						" BA3_CODINT    ,BI3_CODIGO	, BI3_NREDUZ, BI3_ABRANG, " +; 
						" BI3_CODINT    ,BI3_VERSAO , " +;
						" BI3_NATJCO 	,BI3_IDECAR	, " +;
						" BA3_TIPCON    ,BA3_TIPOUS , " +; 
						" BA3_CONEMP    ,BA3_VERCON , " +;
						" BA3_CODEMP    , "+;
						" BA3_SUBCON    ,BA3_VERSUB , " +;
						" BA3_CODPLA    ,BTS_NOMCAR  " 

						
		cSelect2 += " FROM "+	RetSQLName("BA1")+" BA1 , "+;
							RetSQLName("BTS")+" BTS , "+; 
							RetSQLName("BA3")+" BA3 , "+;
							RetSQLName("BI3")+" BI3  "
																					
        cSQL := ""		
		cSQL += " WHERE "
			
		If !Empty(cOperadora) // Se vazio considera todas as operadoras.
			cSQL += "		BA1.BA1_CODINT = '"+cOperadora+	"' AND "		
		EndIf
		
		If cUniLocal = 2 	// Exclui Unimed Botucatu
			cSQL += "		BA1.BA1_CODINT != '"+cCodInt+"' AND "		
		EndIf
		If !Empty(cEmpAte) .or. !Empty(cEmpDe)
	   	   cSQL += "		BA1.BA1_CODEMP >= '"+cEmpDe			+"' AND BA1.BA1_CODEMP <= '"+cEmpAte				+"' AND "
	   	EndIf   
		If !Empty(cAteCont) .or. !Empty(cDeCont)
  		   cSQL += "		BA1.BA1_CONEMP >= '"+cDeCont			+"' AND BA1.BA1_CONEMP <= '"+cAteCont				+"' AND "
  		EndIf   
		If !Empty(cAteSubCont) .or. !Empty(cDeSubCont)
		   cSQL += "		BA1.BA1_SUBCON >= '"+cDeSubCont		+"' AND BA1.BA1_SUBCON <= '"+cAteSubCont			+"' AND "		
		EndIf   
		If !Empty(cMatrAte) .or. !Empty(cMatrDe)
		   cSQL += "		BA1.BA1_MATRIC >= '"+Subs(cMatrDe,1,6)	+"' AND BA1.BA1_MATRIC <= '"+Subs(cMatrAte,1,6)	+"' AND "
	   	   cSQL += "		BA1.BA1_TIPREG >= '"+Subs(cMatrDe,7,2)	+"' AND BA1.BA1_TIPREG <= '"+Subs(cMatrAte,7,2)	+"' AND "
	   	EndIf   
		If !Empty(dData1) .and. !Empty(dData2)
	   	   cSQL += "		BA1.BA1_DTVLCR >= '"+DtoS(dData1)	+"' AND BA1.BA1_DTVLCR <= '"+DtoS(dData2)+"' AND "
		EndIf
		If cMudaVal == "1" .and. !Empty(dDatVal)
	   	   cSQL += "		BA1.BA1_DTVLCR <> '"+DtoS(dDatVal)	+"' AND "
		EndIf
		cSQL += "		BA1.D_E_L_E_T_ = '' AND " 
		
		If cMotivo == GetNewPar("MV_PLSMP1V","4")
		   cSQL += "BA1_VIACAR = 0 AND "
		Endif
		
		//JOIN com BA3
		cSQL += "		BA3.BA3_CODINT=BA1.BA1_CODINT AND BA3.BA3_CODEMP=BA1.BA1_CODEMP AND "		
		cSQL += " 		BA3.BA3_MATRIC=BA1.BA1_MATRIC AND "
		If cTipoGrupo # "3"  // 3=AMBAS
   		   cSQL += "		BA3.BA3_TIPOUS = '"+cTipoGrupo+"' AND " // 1 Fisica 2 Juridica
   		EndIf   
		cSQL += "		BA3.D_E_L_E_T_ = '' AND " 

		//JOIN com BTS para BUSCA do BTS_NOMCAR
		cSQL += "		BA1.BA1_MATVID=BTS.BTS_MATVID AND "		
		cSQL += "		BTS.D_E_L_E_T_ = '' AND " 
		
		//JOIN com BI3 para BUSCA do BI3_ABRANG
		cSQL += "		BA3.BA3_CODINT=BI3.BI3_CODINT AND BA3.BA3_CODPLA=BI3.BI3_CODIGO AND BA3.BA3_VERSAO=BI3.BI3_VERSAO AND "		
		cSQL += "		BI3.D_E_L_E_T_ = '' " 


        PLSQuery(cSelect1+cSQL,"PLSEXP1")
        nTotal := PLSEXP1->TOTAL
        PLSEXP1->(DbCloseArea())
       

		cSQL := cSelect2 + cSQL


ElseIf (_nTipo == 1)
	//CHAMADO DE PROGRAMA	
		cSQL := "SELECT   BA1.R_E_C_N_O_ AS BA1REG	, "	+;
						" BA1_DATNAS	,BA1_DATINC	, " +;
						" BA1_DTVLCR	,BA1_TIPREG	, " +;
						" BA1_CODINT	,BA1_CODEMP	, " +;
						" BA1_MATRIC 	,BA1_TIPREG	, " +;
						" BA1_DIGITO 	,BA1_NOMUSR , " +;
						" BA1_DATCAR 	,BA1_VIACAR , " +;
						" BA1_OPERES    ,BI3_ABRANG , " +; 
						" BA3_CODPLA    ,BA3_VERSAO , " +; 
						" BA3_CODINT    ,BI3_CODIGO , " +; 
						" BI3_CODINT    ,BI3_VERSAO , " +;
						" BI3_NATJCO 	,BI3_IDECAR	, BI3_NREDUZ, BI3_ABRANG, " +;
						" BA3_TIPCON    ,BA3_TIPOUS , " +; 
						" BA3_CONEMP    ,BA3_VERCON , " +;
						" BA3_SUBCON    ,BA3_VERSUB , " +;
						" BA3_CODEMP    , "+;
						" BA3_CODPLA    ,BTS_NOMCAR  " 

												
		cSQL += " FROM "+	RetSQLName("BA1")+" BA1 , "+;
							RetSQLName("BTS")+" BTS , "+; 
							RetSQLName("BA3")+" BA3 , "+; 
							RetSQLName("BI3")+" BI3  "


																					
		
		cSQL += " WHERE "
		//Posiciona BA3 na view que sera criada 
		cSQL += " '"+BA3->BA3_CODINT+"' =BA3.BA3_CODINT AND '"+BA3->BA3_CODEMP+" '=BA3.BA3_CODEMP AND "
		cSQL += " '"+BA3->BA3_MATRIC+"' =BA3.BA3_MATRIC AND "

		//JOIN com BA1
		cSQL += "		BA3.BA3_CODINT=BA1.BA1_CODINT AND BA3.BA3_CODEMP=BA1.BA1_CODEMP AND "		
		cSQL += "       BA3.BA3_MATRIC=BA1.BA1_MATRIC AND " 
		cSQL += "		BA1.D_E_L_E_T_ = '' AND " 

		//JOIN com BTS para BUSCA do BTS_NOMCAR
		cSQL += "		BA1.BA1_MATVID=BTS.BTS_MATVID AND "		
		cSQL += "		BTS.D_E_L_E_T_ = '' AND " 

		//JOIN com BI3 para BUSCA do BI3_ABRANG
		cSQL += "		BA3.BA3_CODINT=BI3.BI3_CODINT AND BA3.BA3_CODPLA=BI3.BI3_CODIGO AND BA3.BA3_VERSAO=BI3.BI3_VERSAO AND "		
		cSQL += "		BI3.D_E_L_E_T_ = '' " 


ElseIf (_nTipo == 3 .Or. _nTipo == 4)  // imprime usuario posicionado
	//CHAMADO DE PROGRAMA	
// ver com tulio o SELECT, considerar que o BA1 esta posicionado.
        BA3->(DbSetOrder(1))
        BA3->(DbSeek(xFilial()+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))

		cSQL := "SELECT   BA1.R_E_C_N_O_ AS BA1REG	, "	+;
						" BA1_DATNAS	,BA1_DATINC	, " +;
						" BA1_DTVLCR	,BA1_TIPREG	, " +;
						" BA1_CODINT	,BA1_CODEMP	, " +;
						" BA1_MATRIC 	,BA1_TIPREG	, " +;
						" BA1_DIGITO 	,BA1_NOMUSR , " +;
						" BA1_DATCAR 	,BA1_VIACAR , " +;
						" BA1_OPERES    ,BI3_ABRANG , " +; 
						" BA3_CODPLA    ,BA3_VERSAO , " +; 
						" BA3_CODINT    ,BI3_CODIGO , BI3_NREDUZ, BI3_ABRANG, " +; 
						" BI3_CODINT    ,BI3_VERSAO , " +;
						" BI3_NATJCO 	,BI3_IDECAR	, " +;
						" BA3_TIPCON    ,BA3_TIPOUS , " +; 
						" BA3_CONEMP    ,BA3_VERCON , " +;
						" BA3_SUBCON    ,BA3_VERSUB , " +;
						" BA3_CODEMP    , "+;
						" BA3_CODPLA    ,BTS_NOMCAR  " 

												
		cSQL += " FROM "+	RetSQLName("BA1")+" BA1 , "+;
							RetSQLName("BTS")+" BTS , "+; 
							RetSQLName("BA3")+" BA3 , "+; 
							RetSQLName("BI3")+" BI3  "


																					
		
		cSQL += " WHERE "
		//Posiciona BA3 na view que sera criada 

        If _nTipo == 4
   		   //JOIN com BA1
   		  //Posiciona BA3 na view que sera criada 
		   cSQL += " '"+BA3->BA3_CODINT+"' =BA3.BA3_CODINT AND '"+BA3->BA3_CODEMP+" '=BA3.BA3_CODEMP AND "
		   cSQL += " '"+BA3->BA3_MATRIC+"' =BA3.BA3_MATRIC AND "

		   cSQL += "		BA3.BA3_CODINT=BA1.BA1_CODINT AND BA3.BA3_CODEMP=BA1.BA1_CODEMP AND "		
		   cSQL += "       BA3.BA3_MATRIC=BA1.BA1_MATRIC AND " 
		   cSQL += "		BA1.D_E_L_E_T_ = '' AND " 
        ElseiF _nTipo == 3
   		   cSQL += " BA3.R_E_C_N_O_ = "+Str(BA3->(Recno()))+" AND "
           cSQL += " BA1.R_E_C_N_O_ = "+Str(BA1->(Recno()))+" AND "           
        Endif   

		//JOIN com BA1
		cSQL += "		BA3.BA3_CODINT=BA1.BA1_CODINT AND BA3.BA3_CODEMP=BA1.BA1_CODEMP AND "		
		cSQL += "       BA3.BA3_MATRIC=BA1.BA1_MATRIC AND " 
		cSQL += "		BA1.D_E_L_E_T_ = '' AND " 

		//JOIN com BTS para BUSCA do BTS_NOMCAR
		cSQL += "		BA1.BA1_MATVID=BTS.BTS_MATVID AND "		
		cSQL += "		BTS.D_E_L_E_T_ = '' AND " 

		//JOIN com BI3 para BUSCA do BI3_ABRANG
		cSQL += "		BA3.BA3_CODINT=BI3.BI3_CODINT AND BA3.BA3_CODPLA=BI3.BI3_CODIGO AND BA3.BA3_VERSAO=BI3.BI3_VERSAO AND "		
		cSQL += "		BI3.D_E_L_E_T_ = '' " 


Endif

If _nTipo # 5
   PLSQuery(cSQL,"PLSEXP1")
EndIf
BQC->(DbSetOrder(1))
ProcRegua(nTotal)

While _nTipo # 5 .and. !PLSEXP1->(Eof())
                  
    If _nTipo # 2
   	   IncProc("Selecionando inf. para cartใo magnetico. "+Str(nQtd,10)) 		
   	Else
   	   IncProc("Selecionando inf. para cartใo magnetico. "+AllTrim(Str(nQtd,10))+"/"+AllTrim(Str(nTotal,10)))
   	EndIf   
//   	If lAbortPrint
//   	   Return {.f.,{0}}
//   	EndIf   
	//Mensagens para cabecalho
	aHeader:= PLSM02TEXT(	3					,PLSEXP1->BA1_CODINT	,PLSEXP1->BA1_CODEMP	,;
							PLSEXP1->BA3_CONEMP	,PLSEXP1->BA3_SUBCON	,PLSEXP1->BA1_MATRIC	,;
							""	)//cBase = Ano+mes
	//Mensagens para rodape
	aFooter:= PLSM02TEXT(	4					,PLSEXP1->BA1_CODINT	,PLSEXP1->BA1_CODEMP	,;
							PLSEXP1->BA3_CONEMP	,PLSEXP1->BA3_SUBCON	,PLSEXP1->BA1_MATRIC	,;
							""	)//cBase = Ano+mes
	
    If nLayOut == 1
   	   cDataNasc := Eval({ || cDia := StrZero(Day(PLSEXP1->BA1_DATNAS),2), cMes := StrZero(Month(PLSEXP1->BA1_DATNAS),2), cAno := StrZero(Year(PLSEXP1->BA1_DATNAS),4), cDia+"/"+cMes+"/"+cAno })
	   cDataInsc := Eval({ || cDia := StrZero(Day(PLSEXP1->BA1_DATINC),2), cMes := StrZero(Month(PLSEXP1->BA1_DATINC),2), cAno := StrZero(Year(PLSEXP1->BA1_DATINC),4), cDia+"/"+cMes+"/"+cAno })
	   cDataValid:= Eval({ || cDia := StrZero(Day(PLSEXP1->BA1_DTVLCR),2), cMes := StrZero(Month(PLSEXP1->BA1_DTVLCR),2), cAno := StrZero(Year(PLSEXP1->BA1_DTVLCR),4), cDia+"/"+cMes+"/"+cAno })
	Else
   	   cDataNasc := Eval({ || cDia := StrZero(Day(PLSEXP1->BA1_DATNAS),2), cMes := StrZero(Month(PLSEXP1->BA1_DATNAS),2), cAno := StrZero(Year(PLSEXP1->BA1_DATNAS),4), cDia+cMes+SubStr(cAno,3) })
	   cDataInsc := Eval({ || cDia := StrZero(Day(PLSEXP1->BA1_DATINC),2), cMes := StrZero(Month(PLSEXP1->BA1_DATINC),2), cAno := StrZero(Year(PLSEXP1->BA1_DATINC),4), cDia+cMes+SubStr(cAno,3) })
	   cDataValid:= Eval({ || cDia := StrZero(Day(PLSEXP1->BA1_DTVLCR),2), cMes := StrZero(Month(PLSEXP1->BA1_DTVLCR),2), cAno := StrZero(Year(PLSEXP1->BA1_DTVLCR),4), cDia+cMes+SubStr(cAno,3) })
	EndIf   
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRetorna a carencia dos produtos.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aDados := PLSLISMSGC(	PLSEXP1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG),;
							PLSEXP1->(BA3_CODINT+BA3_CODPLA),;
							PLSEXP1->BA3_VERSAO,PLSEXP1->BA1_DATCAR)
 
	
	aRetNome:= PLSAVERNIV(	PLSEXP1->BA1_CODINT,;
		 					PLSEXP1->BA1_CODEMP,;
							PLSEXP1->BA1_MATRIC,;
							IF(PLSEXP1->BA3_TIPOUS=="1","F","J"),;
							PLSEXP1->BA3_CONEMP,;
							PLSEXP1->BA3_VERCON,;
							PLSEXP1->BA3_SUBCON,;
							PLSEXP1->BA3_VERSUB,;
							1,;
							PLSEXP1->BA1_TIPREG) // Descricao
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAlimenta arquivo com os dados para arquivo texto.ณ
	//ณ                                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    nQtd ++
	Dados->(RecLock("Dados",.T.))

    If nLayOut == 1

  	   //Tarja magnetica
	   Dados->TARJAMAG1	:= 	PLSEXP1->BA1_CODINT+;
							PLSEXP1->BA1_CODEMP+;
							PLSEXP1->BA1_MATRIC+;
							PLSEXP1->BA1_TIPREG+;
							PLSEXP1->BA1_DIGITO+;
							"="+;//Campo separador
							Strzero(PLSEXP1->BA1_VIACAR,2)+;
							SubStr(cDataValid,9,2)+SubStr(cDataValid,4,2)+;
							"="+;//Campo separador
							PLSEXP1->BA1_OPERES+;
							PLSEXP1->BI3_IDECAR+;//CODIGO DO PRODUTO NO INTERCAMBIO 
							SubStr(PLSEXP1->BI3_ABRANG,Len(PLSEXP1->BI3_ABRANG),1)+;
							PLSEXP1->BA3_TIPCON
	
	   Dados->TARJAMAG2	:=	PLSEXP1->BTS_NOMCAR

	   //Frente do Cartao
	   Dados->SINGULAR		:=	PLSEXP1->BA1_CODINT
	   Dados->EMPRESA		:=	PLSEXP1->BA1_CODEMP
	   Dados->INSCRICAO		:=	PLSEXP1->BA1_MATRIC
	   Dados->GRAUDEPEN		:=	PLSEXP1->BA1_TIPREG
	   Dados->DIGITO		:=	PLSEXP1->BA1_DIGITO
	   Do Case 
		   Case PLSEXP1->BI3_NATJCO='2'
			   Dados->CONTRATACA	:=	PLSEXP1->BI3_NATJCO +"-Fisica"
		   Case PLSEXP1->BI3_NATJCO='3'
			   Dados->CONTRATACA	:=	PLSEXP1->BI3_NATJCO +"-Empresarial"
		   Case PLSEXP1->BI3_NATJCO='4'
			   Dados->CONTRATACA	:=	PLSEXP1->BI3_NATJCO +"-Adesao"
		   Case PLSEXP1->BI3_NATJCO='5'
			   Dados->CONTRATACA	:=	PLSEXP1->BI3_NATJCO +"-Beneficente"
	   EndCase
			
	
   	   Dados->NOMEUSUARI	:=	PLSEXP1->BTS_NOMCAR
	   Dados->DTNACTO		:=	cDataNasc
	   Dados->DTVALID		:=	cDataValid
	   Dados->DTINC		:=  cDataInsc
	   Dados->PLANO		:=	PLSEXP1->BA3_CODPLA
	   Dados->TPCONTRATO	:=	PLSEXP1->BI3_NATJCO
	   Dados->RZSOCIAL		:=	aRetNome[1][3]
	
	   //Verso do Cartao
	   Dados->INFORMACOE	:=  "Informa็๕es"
	
	   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	   //ณCarrega informacoes das mensagens dinamicamente.ณ
	   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	   For nI := 1 To Len(aHeader)
	   	   If nI>8
			   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(aHeader[nI])
	   Next nI
	   For nCarencia := 1 To Len(aDados)
		   If nI>8
		   	   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(Alltrim(aDados[nCarencia][2])+"-"+dtoc(aDados[nCarencia][3]))
		   nI++
   	   Next nCarencia
	
	   For nRodape := 1 To Len(aFooter)
		   If nI>8
			   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(aFooter[nRodape])
		   nI++
	   Next nRodape
	ElseIf nLayOut == 2
       Dados->SEP01     := "#DCC##EMB#"
       Dados->CODSISCOP := "0"
       Dados->UNIBENEF  := SubStr(PLSEXP1->BA1_CODINT,2)
       Dados->EMPRESA   := PLSEXP1->BA1_CODEMP
       Dados->INSCRICAO := PLSEXP1->BA1_MATRIC
       Dados->GRAUDEPEN := PLSEXP1->BA1_TIPREG
       Dados->DIGITO    := PLSEXP1->BA1_DIGITO
       
       Dados->DTNACTO    := cDataNasc
	   Do Case 
		   Case PLSEXP1->BI3_NATJCO='2'
			   Dados->CONTRATACA	:=	"Fisica"
		   Case PLSEXP1->BI3_NATJCO='3'
			   Dados->CONTRATACA	:=	"Juridica"
		   Case PLSEXP1->BI3_NATJCO='4'
			   Dados->CONTRATACA	:=	"Adesao"
	   EndCase
       Dados->DTVALID    := cDataValid
	
   	   Dados->NOMEUSUARI	:=	PLSEXP1->BTS_NOMCAR
   	   Dados->DESPLA        := PLSEXP1->BI3_NREDUZ
//	   Aadd(aStruc,{"LOCALCOB"		,"C",04,0})  descobrir o que colocar aqui
       Do Case 
          Case PLSEXP1->BI3_ABRANG=="01"  // NACIONAL
     	     Dados->ABRANG := "NA"
          Case PLSEXP1->BI3_ABRANG=="02"  // GRUPO DE ESTADOS
     	     Dados->ABRANG := "RA"
          Case PLSEXP1->BI3_ABRANG=="03" // ESTADUAL
     	     Dados->ABRANG := "ES"
          Case PLSEXP1->BI3_ABRANG=="04" // REGIONAL MUNICIPIOS
     	     Dados->ABRANG := "RB"
          Case PLSEXP1->BI3_ABRANG=="05" // MUNICIPAL
     	     Dados->ABRANG := "MU"
     	  Other   
     	     Dados->ABRANG := PLSEXP1->BI3_ABRANG
      EndCase
      Dados->EMPRESA2   := PLSEXP1->BA1_CODEMP
//      Dados->DTTERMVIG :=
      Dados->NOMEEMP := PadR(Posicione("BG9",1,xFilial("BG9")+PLSEXP1->(BA1_CODINT+BA1_CODEMP),"BG9_NREDUZ"),18)
 	    Dados->TARJAMAG1 :=	SubStr(PLSEXP1->BTS_NOMCAR,1,25)+";"
 	    cProCart := Space(03)  // criar campo no BI3 Identificando codigo do plano na carteirinha
	    Dados->TARJAMAG2 := PLSEXP1->BA1_CODINT+;
							PLSEXP1->BA1_CODEMP+;
							PLSEXP1->BA1_MATRIC+;
							PLSEXP1->BA1_TIPREG+;
							PLSEXP1->BA1_DIGITO+;
							"="+;//Campo separador
							Strzero(PLSEXP1->BA1_VIACAR,2)+;
							SubStr(cDataValid,3,2)+SubStr(cDataValid,1,2)+;
							"="+;//Campo separador
							PLSEXP1->BA1_CODINT+;
							cProCart+;
							SubStr(PLSEXP1->BI3_ABRANG,Len(PLSEXP1->BI3_ABRANG),1)+;
							"0000"+;
							"?"
	     Dados->SEP03 := "#END#@@@@@@"
	EndIf   
    Dados->(MsUnlock())
    
    DbSelectArea("BA1")
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    //ณ Para qualquer exportacao ou emissao atualizar como modelo abaixo... ณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    BA1->(DbGoTo(PLSEXP1->BA1REG))
    BA3->(DbSetOrder(1))
    BA3->( DBSEEK( xFilial("BA1")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC) )
    

    aRetVlrCar := PLSEXPIVL(PLSEXP1->BA3_CODINT	,PLSEXP1->BA3_CODEMP	,PLSEXP1->BA3_CONEMP	,;
 								PLSEXP1->BA3_VERCON	,PLSEXP1->BA3_CODPLA	,PLSEXP1->BA3_VERSAO	,;
    								BG9->BG9_TIPO		,BA1->BA1_VIACAR		,BA1->BA1_TIPUSU		,;
                                  	BA1->BA1_GRAUPA		,BA1->BA1_MATRIC		,BA1->BA1_TIPREG		,;
                                  	BA1->BA1_SUBCON		,BA1->BA1_VERSUB		,If(BA1->BA1_VIACAR==0,GetNewPar("MV_PLSMP1V","4"),cMotivo))
                                  	
    If lOK .And.  ! aRetVlrCar[8]
      lOK := .F.
    Endif  
                                  	
	If !lReemissao                         
	   If aRetVlrCar[8]                    
          BA1->(RecLock("BA1",.F.))
     	  BA1->BA1_CDIDEN := cCodigo       
   	      BA1->BA1_VIACAR := BA1->BA1_VIACAR + 1
   	      If _nTipo == 3 
             BA1->BA1_DTVLCR := dDatVal
   	      Else
     	     If cMudaVal # "1" .or. Empty(dDatVal)
                BA1->BA1_DTVLCR := BA3->BA3_VALID
             Else
                BA1->BA1_DTVLCR := dDatVal
                BA3->(DbSetOrder(1))
                BA3->(DbSeek(xFilial()+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_CONEMP+BA1->BA1_VERCON+BA1->BA1_SUBCON+BA1->BA1_VERSUB))
                BA3->(RecLock("BA3",.F.))
                BA3->BA3_VALID := dDatVal
                BA3->(MsUnlock())
             EndIf   
          EndIf   
          BA1->(MsUnLock())
       Endif
    EndIf   
      
    BG9->(DbSetOrder(1))
    BG9->(DbSeek(xFilial("BG9")+PLSEXP1->(BA3_CODINT+BA3_CODEMP)))

    If !lReemissao

       If aRetVlrCar[8]                    
          BED->(RecLock("BED",.T.))
          BED->BED_FILIAL := xFilial("BED")
          BED->BED_CODINT := BA1->BA1_CODINT
          BED->BED_CODEMP := BA1->BA1_CODEMP
          BED->BED_MATRIC := BA1->BA1_MATRIC
          BED->BED_TIPREG := BA1->BA1_TIPREG
          BED->BED_DIGITO := BA1->BA1_DIGITO
          If BA1->BA1_VIACAR==1
             BED->BED_MOTIVO := GetNewPar("MV_PLSMP1V","4")
          Else
             BED->BED_MOTIVO := cMotivo
          EndIf   
          BED->BED_MATANT := BA1->BA1_MATANT
          BED->BED_TIPANT := BA1->BA1_TIPANT
          BED->BED_NOMUSR := BA1->BA1_NOMUSR
          BED->BED_VIACAR := BA1->BA1_VIACAR                                           
          BED->BED_DTSOLI := dDataBase
          BED->BED_ANMSFT := "" 
          If dDatVal == nil .or. Empty(dDatVal)
             BED->BED_DATVAL := BA3->BA3_VALID
          Else
             BED->BED_DATVAL := dDatVal
          EndIf   
          BED->BED_CDIDEN := cCodigo
          BED->BED_VALOR  := aRetVlrCar[1]
          If aRetVlrCar[2] == "2"
             BED->BED_FATUR := "2" //aguardando liquidacao
          Elseif  aRetVlrCar[2] == "1"
                  BED->BED_FATUR  := If(BED->BED_VALOR==0,"1","0")
          Elseif  aRetVlrCar[2] == "0"
                  BED->BED_FATUR := "1"
          Endif   
       
          If BED->BED_FATUR $ "1,2"
             BED->BED_ANMSFT := dtos(dDataBase,1,6)
          Endif
       
          BED->BED_COBRAR := aRetVlrCar[2]
          BED->BED_NUMCOB := "AVULSA"
          BED->BED_PREFIX := aRetVlrCar[3]
          BED->BED_NUMTIT := aRetVlrCar[4]
          BED->BED_PARCEL := aRetVlrCar[5]
          BED->BED_TIPTIT := aRetVlrCar[6]
          If lImp
             If (_nTipo == 2)
                BED->BED_STACAR := "2"  // em conferencia
             Else
                BED->BED_STACAR := "3"  // gerado
             EndIf   
          Else
             BED->BED_STACAR := "1"   // imprimir depois
          EndIf   
          BED->(MsUnLock())                 
      Endif 
    EndIf   

PLSEXP1->(DbSkip())
Enddo                

If _nTipo # 5
   PLSEXP1->(DbCloseArea())
EndIf   

If _nTipo == 2
   aRecno := {}
   BED->(DbSetOrder(7))
   BED->(DbSeek(xFilial()+"1"))  // busca carteirinhas ainda nao impressas
   While BED->(!Eof()) .and. BED->BED_STACAR == "1"

      BA3->(DbSetOrder(1))
      BA3->(DbSeek(xFilial()+BED->BED_CODINT+BED->BED_CODEMP+BED->BED_MATRIC+BED->BED_CONEMP+BED->BED_VERCON+BED->BED_SUBCON+BED->BED_VERSUB))

      BA1->(DbSetOrder(2))
      BA1->(DbSeek(xFilial()+BED->BED_CODINT+BED->BED_CODEMP+BED->BED_MATRIC+BED->BED_TIPREG+BED->BED_DIGITO))
    
      BTS->(DbSetOrder(1))
      BTS->(DbSeek(xFilial()+BA1->BA1_MATVID  ))
    
      BI3->(DbSetOrder(1))
      BI3->(DbSeek(xFilial()+BA3->BA3_CODINT+BA3->BA3_CODPLA+BA3->BA3_VERSAO))
    

      IncProc("Selecionando informa็๕es para cartใo magn้tico.") 		
//      If lAbortPrint
//   	     Return {.f.,{0}}
//      EndIf   
	  //Mensagens para cabecalho
	  aHeader:= PLSM02TEXT(	3					,BA1->BA1_CODINT	,BA1->BA1_CODEMP	,;
							BA3->BA3_CONEMP	,BA3->BA3_SUBCON	,BA1->BA1_MATRIC	,;
							""	)//cBase = Ano+mes
	  //Mensagens para rodape
	  aFooter:= PLSM02TEXT(	4					,BA1->BA1_CODINT	,BA1->BA1_CODEMP	,;
							BA3->BA3_CONEMP	,BA3->BA3_SUBCON	,BA1->BA1_MATRIC	,;
							""	)//cBase = Ano+mes
	
      If nLayOut == 1
  	     cDataNasc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATNAS),2), cMes := StrZero(Month(BA1->BA1_DATNAS),2), cAno := StrZero(Year(BA1->BA1_DATNAS),4), cDia+"/"+cMes+"/"+cAno })
	     cDataInsc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATINC),2), cMes := StrZero(Month(BA1->BA1_DATINC),2), cAno := StrZero(Year(BA1->BA1_DATINC),4), cDia+"/"+cMes+"/"+cAno })
	     cDataValid:= Eval({ || cDia := StrZero(Day(BA1->BA1_DTVLCR),2), cMes := StrZero(Month(BA1->BA1_DTVLCR),2), cAno := StrZero(Year(BA1->BA1_DTVLCR),4), cDia+"/"+cMes+"/"+cAno })
	  Else
     	 cDataNasc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATNAS),2), cMes := StrZero(Month(BA1->BA1_DATNAS),2), cAno := StrZero(Year(BA1->BA1_DATNAS),4), cDia+cMes+SubStr(cAno,3) })
	     cDataInsc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATINC),2), cMes := StrZero(Month(BA1->BA1_DATINC),2), cAno := StrZero(Year(BA1->BA1_DATINC),4), cDia+cMes+SubStr(cAno,3) })
	     cDataValid:= Eval({ || cDia := StrZero(Day(BA1->BA1_DTVLCR),2), cMes := StrZero(Month(BA1->BA1_DTVLCR),2), cAno := StrZero(Year(BA1->BA1_DTVLCR),4), cDia+cMes+SubStr(cAno,3) })
	  EndIf   
	
	  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  //ณRetorna a carencia dos produtos.ณ
	  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	  aDados := PLSLISMSGC(	BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG),;
							BA3->(BA3_CODINT+BA3_CODPLA),;
							BA3->BA3_VERSAO,BA1->BA1_DATCAR)
 
	
	  aRetNome:= PLSAVERNIV(BA1->BA1_CODINT,;
		 					BA1->BA1_CODEMP,;
							BA1->BA1_MATRIC,;
							IF(BA3->BA3_TIPOUS=="1","F","J"),;
							BA3->BA3_CONEMP,;
							BA3->BA3_VERCON,;
							BA3->BA3_SUBCON,;
							BA3->BA3_VERSUB,;
							1,;
							BA1->BA1_TIPREG) // Descricao
    

      nQtd ++
	  Dados->(RecLock("Dados",.T.))

	  If nLayOut == 1
	  //Tarja magnetica
	     Dados->TARJAMAG1:=	BA1->BA1_CODINT+;
							BA1->BA1_CODEMP+;
							BA1->BA1_MATRIC+;
							BA1->BA1_TIPREG+;
							BA1->BA1_DIGITO+;
							"="+;//Campo separador
							Strzero(BA1->BA1_VIACAR,2)+;
							SubStr(cDataValid,9,2)+SubStr(cDataValid,4,2)+;
							"="+;//Campo separador
							BA1->BA1_OPERES+;
							BI3->BI3_IDECAR+;//CODIGO DO PRODUTO NO INTERCAMBIO 
							SubStr(BI3->BI3_ABRANG,Len(BI3->BI3_ABRANG),1)+;
							BA3->BA3_TIPCON
	
	     Dados->TARJAMAG2	:=	BTS->BTS_NOMCAR

	   //Frente do Cartao
	     Dados->SINGULAR		:=	BA1->BA1_CODINT
	     Dados->EMPRESA		:=	BA1->BA1_CODEMP
	     Dados->INSCRICAO	:=	BA1->BA1_MATRIC
	     Dados->GRAUDEPEN	:=	BA1->BA1_TIPREG
	     Dados->DIGITO		:=	BA1->BA1_DIGITO
	     Do Case 
	       Case BI3->BI3_NATJCO='2'
		   	   Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Fisica"
		   Case BI3->BI3_NATJCO='3'
			   Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Empresarial"
		   Case BI3->BI3_NATJCO='4'
			   Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Adesao"
		   Case BI3->BI3_NATJCO='5'
			   Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Beneficente"
 	     EndCase
			
	
	     Dados->NOMEUSUARI	:=	BTS->BTS_NOMCAR
	     Dados->DTNACTO		:=	cDataNasc
	     Dados->DTVALID		:=	cDataValid
	     Dados->DTINC		:=  cDataInsc
	     Dados->PLANO		:=	BA3->BA3_CODPLA
	     Dados->TPCONTRATO	:=	BI3->BI3_NATJCO
	     Dados->RZSOCIAL		:=	aRetNome[1][3]
	
	   //Verso do Cartao
 	     Dados->INFORMACOE	:=  "Informa็๕es"
	
	   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	   //ณCarrega informacoes das mensagens dinamicamente.ณ
	   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	     For nI := 1 To Len(aHeader)
		   If nI>8
			   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(aHeader[nI])
	     Next nI
	
	     For nCarencia := 1 To Len(aDados)
		   If nI>8
			   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(Alltrim(aDados[nCarencia][2])+"-"+dtoc(aDados[nCarencia][3]))
		   nI++
	     Next nCarencia
	
	     For nRodape := 1 To Len(aFooter)
		   If nI>8
			   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(aFooter[nRodape])
		   nI++
	     Next nRodape
	  ElseIf nLayOut == 2
         Dados->SEP01     := "#DCC##EMB#"
         Dados->CODSISCOP := "0"
         Dados->UNIBENEF  := SubStr(BA1->BA1_CODINT,2)
         Dados->EMPRESA   := BA1->BA1_CODEMP
         Dados->INSCRICAO := BA1->BA1_MATRIC
         Dados->GRAUDEPEN := BA1->BA1_TIPREG
         Dados->DIGITO    := BA1->BA1_DIGITO
       
         Dados->DTNACTO    := cDataNasc
    	 Do Case 
	  	   Case BI3->BI3_NATJCO='2'
			   Dados->CONTRATACA	:=	"Fisica"
		   Case BI3->BI3_NATJCO='3'
			   Dados->CONTRATACA	:=	"Juridica"
		   Case BI3->BI3_NATJCO='4'
			   Dados->CONTRATACA	:=	"Adesao"
	     EndCase
         Dados->DTVALID    := cDataValid
	
   	     Dados->NOMEUSUARI	:=	BTS->BTS_NOMCAR
         Dados->DESPLA        := BI3->BI3_NREDUZ
//	     Aadd(aStruc,{"LOCALCOB"		,"C",04,0})  descobrir o que colocar aqui
         Do Case 
          Case BI3->BI3_ABRANG=="01"  // NACIONAL
     	     Dados->ABRANG := "NA"
          Case BI3->BI3_ABRANG=="02"  // GRUPO DE ESTADOS
     	     Dados->ABRANG := "RA"
          Case BI3->BI3_ABRANG=="03" // ESTADUAL
     	     Dados->ABRANG := "ES"
          Case BI3->BI3_ABRANG=="04" // REGIONAL MUNICIPIOS
     	     Dados->ABRANG := "RB"
          Case BI3->BI3_ABRANG=="05" // MUNICIPAL
     	     Dados->ABRANG := "MU"
     	  Other   
     	     Dados->ABRANG := BI3->BI3_ABRANG
        EndCase
        Dados->EMPRESA2   := BA1->BA1_CODEMP
//      Dados->DTTERMVIG :=
        Dados->NOMEEMP := PadR(Posicione("BG9",1,xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP),"BG9_NREDUZ"),18)
        Dados->SEP02     := "#ENC#"
 	    Dados->TARJAMAG1 :=	SubStr(BTS->BTS_NOMCAR,1,25)+";"
 	    cProCart := Space(03)  // criar campo no BI3 Identificando codigo do plano na carteirinha
	    Dados->TARJAMAG2 := BA1->BA1_CODINT+;
							BA1->BA1_CODEMP+;
							BA1->BA1_MATRIC+;
							BA1->BA1_TIPREG+;
							BA1->BA1_DIGITO+;
							"="+;//Campo separador
							Strzero(BA1->BA1_VIACAR,2)+;
							SubStr(cDataValid,3,2)+SubStr(cDataValid,1,2)+;
							"="+;//Campo separador
							BA1->BA1_CODINT+;
							cProCart+;
							SubStr(BI3->BI3_ABRANG,Len(BI3->BI3_ABRANG),1)+;
							"0000"+;
							"?"
	     Dados->SEP03 := "#END#@@@@@@"
	  EndIf   
	
      Dados->(MsUnlock())
      aadd(aRecno,BED->(Recno()))
      BED->(DbSkip())
   EndDo
   For nI := 1 to Len(aRecno)
      BED->(DbGoto(aRecno[nI]))
      BED->(RecLock("BED",.F.))
      BED->BED_STACAR := "2"  // gerado
      BED->(MsUnlock())
   Next
ElseIf _nTipo == 5  // re-impressao de lote   
   BED->(DbSetOrder(4))
   BED->(DbSeek(xFilial("BED")+BDE->BDE_CODIGO))
   While xFilial("BED") == BED->BED_FILIAL .and. BDE->BDE_CODIGO == BED->BED_CDIDEN

      BA3->(DbSetOrder(1))
      BA3->(DbSeek(xFilial()+BED->BED_CODINT+BED->BED_CODEMP+BED->BED_MATRIC+BED->BED_CONEMP+BED->BED_VERCON+BED->BED_SUBCON+BED->BED_VERSUB))

      BA1->(DbSetOrder(2))
      BA1->(DbSeek(xFilial()+BED->BED_CODINT+BED->BED_CODEMP+BED->BED_MATRIC+BED->BED_TIPREG+BED->BED_DIGITO))
    
      BTS->(DbSetOrder(1))
      BTS->(DbSeek(xFilial()+BA1->BA1_MATVID  ))
    
      BI3->(DbSetOrder(1))
      BI3->(DbSeek(xFilial()+BA3->BA3_CODINT+BA3->BA3_CODPLA+BA3->BA3_VERSAO))
    

      IncProc("Selecionando informa็๕es para cartใo magn้tico.") 		
	  //Mensagens para cabecalho
	  aHeader:= PLSM02TEXT(	3					,BA1->BA1_CODINT	,BA1->BA1_CODEMP	,;
							BA3->BA3_CONEMP	,BA3->BA3_SUBCON	,BA1->BA1_MATRIC	,;
							""	)//cBase = Ano+mes
	  //Mensagens para rodape
	  aFooter:= PLSM02TEXT(	4					,BA1->BA1_CODINT	,BA1->BA1_CODEMP	,;
							BA3->BA3_CONEMP	,BA3->BA3_SUBCON	,BA1->BA1_MATRIC	,;
							""	)//cBase = Ano+mes
	
      If nLayOut == 1
  	     cDataNasc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATNAS),2), cMes := StrZero(Month(BA1->BA1_DATNAS),2), cAno := StrZero(Year(BA1->BA1_DATNAS),4), cDia+"/"+cMes+"/"+cAno })
	     cDataInsc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATINC),2), cMes := StrZero(Month(BA1->BA1_DATINC),2), cAno := StrZero(Year(BA1->BA1_DATINC),4), cDia+"/"+cMes+"/"+cAno })
	     cDataValid:= Eval({ || cDia := StrZero(Day(BA1->BA1_DTVLCR),2), cMes := StrZero(Month(BA1->BA1_DTVLCR),2), cAno := StrZero(Year(BA1->BA1_DTVLCR),4), cDia+"/"+cMes+"/"+cAno })
	  Else
     	 cDataNasc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATNAS),2), cMes := StrZero(Month(BA1->BA1_DATNAS),2), cAno := StrZero(Year(BA1->BA1_DATNAS),4), cDia+cMes+SubStr(cAno,3) })
	     cDataInsc := Eval({ || cDia := StrZero(Day(BA1->BA1_DATINC),2), cMes := StrZero(Month(BA1->BA1_DATINC),2), cAno := StrZero(Year(BA1->BA1_DATINC),4), cDia+cMes+SubStr(cAno,3) })
	     cDataValid:= Eval({ || cDia := StrZero(Day(BA1->BA1_DTVLCR),2), cMes := StrZero(Month(BA1->BA1_DTVLCR),2), cAno := StrZero(Year(BA1->BA1_DTVLCR),4), cDia+cMes+SubStr(cAno,3) })
	  EndIf   
	
	  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  //ณRetorna a carencia dos produtos.ณ
	  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	  aDados := PLSLISMSGC(	BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG),;
							BA3->(BA3_CODINT+BA3_CODPLA),;
							BA3->BA3_VERSAO,BA1->BA1_DATCAR)
 
	
	  aRetNome:= PLSAVERNIV(BA1->BA1_CODINT,;
		 					BA1->BA1_CODEMP,;
							BA1->BA1_MATRIC,;
							IF(BA3->BA3_TIPOUS=="1","F","J"),;
							BA3->BA3_CONEMP,;
							BA3->BA3_VERCON,;
							BA3->BA3_SUBCON,;
							BA3->BA3_VERSUB,;
							1,;
							BA1->BA1_TIPREG) // Descricao
    

      nQtd ++
      Dados->(RecLock("Dados",.T.))
      If nLayOut == 1

	     //Tarja magnetica
	     Dados->TARJAMAG1	:= 	BA1->BA1_CODINT+;
							BA1->BA1_CODEMP+;
							BA1->BA1_MATRIC+;
							BA1->BA1_TIPREG+;
							BA1->BA1_DIGITO+;
							"="+;//Campo separador
							Strzero(BA1->BA1_VIACAR,2)+;
							SubStr(cDataValid,9,2)+SubStr(cDataValid,4,2)+;
							"="+;//Campo separador
							BA1->BA1_OPERES+;
							BI3->BI3_IDECAR+;//CODIGO DO PRODUTO NO INTERCAMBIO 
							SubStr(BI3->BI3_ABRANG,Len(BI3->BI3_ABRANG),1)+;
							BA3->BA3_TIPCON
	
	     Dados->TARJAMAG2	:=	BTS->BTS_NOMCAR

	   //Frente do Cartao
  	     Dados->SINGULAR		:=	BA1->BA1_CODINT
	     Dados->EMPRESA		:=	BA1->BA1_CODEMP
	     Dados->INSCRICAO	:=	BA1->BA1_MATRIC
	     Dados->GRAUDEPEN	:=	BA1->BA1_TIPREG
	     Dados->DIGITO		:=	BA1->BA1_DIGITO
	     Do Case 
	       Case BI3->BI3_NATJCO='2'
		   	Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Fisica"
		   Case BI3->BI3_NATJCO='3'
			Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Empresarial"
		   Case BI3->BI3_NATJCO='4'
			Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Adesao"
		   Case BI3->BI3_NATJCO='5'
			Dados->CONTRATACA	:=	BI3->BI3_NATJCO +"-Beneficente"
 	     EndCase
			
	
   	     Dados->NOMEUSUARI	:=	BTS->BTS_NOMCAR
	     Dados->DTNACTO		:=	cDataNasc
	     Dados->DTVALID		:=	cDataValid
	     Dados->DTINC		:=  cDataInsc
	     Dados->PLANO		:=	BA3->BA3_CODPLA
	     Dados->TPCONTRATO	:=	BI3->BI3_NATJCO
	     Dados->RZSOCIAL		:=	aRetNome[1][3]
	
	   //Verso do Cartao
 	     Dados->INFORMACOE	:=  "Informa็๕es"
	
	   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	   //ณCarrega informacoes das mensagens dinamicamente.ณ
	   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	     For nI := 1 To Len(aHeader)
	   	   If nI>8
			   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(aHeader[nI])
	     Next nI
	
	     For nCarencia := 1 To Len(aDados)
		   If nI>8
			   Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(Alltrim(aDados[nCarencia][2])+"-"+dtoc(aDados[nCarencia][3]))
		   nI++
	     Next nCarencia
	
	     For nRodape := 1 To Len(aFooter)
		   If nI>8
			Exit
		   EndIf	
		   Dados->&("MENSAGEM"+strzero(nI,1)) := Alltrim(aFooter[nRodape])
		   nI++
	     Next nRodape
	  ElseIf nLayOut == 2
         Dados->SEP01     := "#DCC##EMB#"
         Dados->CODSISCOP := "0"
         Dados->UNIBENEF  := SubStr(BA1->BA1_CODINT,2)
         Dados->EMPRESA   := BA1->BA1_CODEMP
         Dados->INSCRICAO := BA1->BA1_MATRIC
         Dados->GRAUDEPEN := BA1->BA1_TIPREG
         Dados->DIGITO    := BA1->BA1_DIGITO
       
         Dados->DTNACTO    := cDataNasc
    	 Do Case 
	  	   Case BI3->BI3_NATJCO='2'
			   Dados->CONTRATACA	:=	"Fisica"
		   Case BI3->BI3_NATJCO='3'
			   Dados->CONTRATACA	:=	"Juridica"
		   Case BI3->BI3_NATJCO='4'
			   Dados->CONTRATACA	:=	"Adesao"
	     EndCase
         Dados->DTVALID    := cDataValid
	
   	     Dados->NOMEUSUARI	:=	BTS->BTS_NOMCAR
         Dados->DESPLA        := BI3->BI3_NREDUZ
//	     Aadd(aStruc,{"LOCALCOB"		,"C",04,0})  descobrir o que colocar aqui
         Do Case 
          Case BI3->BI3_ABRANG=="01"  // NACIONAL
     	     Dados->ABRANG := "NA"
          Case BI3->BI3_ABRANG=="02"  // GRUPO DE ESTADOS
     	     Dados->ABRANG := "RA"
          Case BI3->BI3_ABRANG=="03" // ESTADUAL
     	     Dados->ABRANG := "ES"
          Case BI3->BI3_ABRANG=="04" // REGIONAL MUNICIPIOS
     	     Dados->ABRANG := "RB"
          Case BI3->BI3_ABRANG=="05" // MUNICIPAL
     	     Dados->ABRANG := "MU"
     	  Other   
     	     Dados->ABRANG := BI3->BI3_ABRANG
        EndCase
        Dados->EMPRESA2   := BA1->BA1_CODEMP
//      Dados->DTTERMVIG :=
        Dados->NOMEEMP := PadR(Posicione("BG9",1,xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP),"BG9_NREDUZ"),18)
        
        Dados->SEP02     := "#ENC#"
 	    Dados->TARJAMAG1 :=	SubStr(BTS->BTS_NOMCAR,1,25)+";"
 	    cProCart := Space(03)  // criar campo no BI3 Identificando codigo do plano na carteirinha
	    Dados->TARJAMAG2 := BA1->BA1_CODINT+;
							BA1->BA1_CODEMP+;
							BA1->BA1_MATRIC+;
							BA1->BA1_TIPREG+;
							BA1->BA1_DIGITO+;
							"="+;//Campo separador
							Strzero(BA1->BA1_VIACAR,2)+;
							SubStr(cDataValid,3,2)+SubStr(cDataValid,1,2)+;
							"="+;//Campo separador
							BA1->BA1_CODINT+;
							cProCart+;
							SubStr(BI3->BI3_ABRANG,Len(BI3->BI3_ABRANG),1)+;
							"0000"+;
							"?"
	     Dados->SEP03 := "#END#@@@@@@"
	  EndIf
      Dados->(MsUnlock())
      BED->(DbSkip())
   EndDo
EndIf

If cCodigo # NIL
   cArquivo := AllTrim(cCodigo)+".TXT"
EndIf

cArquivo:=Alltrim(cArquivo)

DbSelectArea("Dados")
If !EOF() .And. lOK .and. lImp   
    If nLayOut == 1
   	   Copy To &cArquivo DELIMITED
   	Else
   	   Copy To &cArquivo SDF
   	EndIf   
	
	FT_FUse(cArquivo)
		FT_FGotop()
		cNLin := ""
		While ( !FT_FEof() )
			cLinha  := FT_FREADLN()
			cValor	:=	cLinha
			cNLin	+=	StrTran(cValor,'"',"")+CRLF
			FT_FSkip()
		EndDo
     FT_FUse()  
	 nH:= FCreate(cArquivo)
	 FWrite(nH,cNLin,Len(cNLin))
	 FClose(nH)
	
	
	__CopyFile(cArquivo,cDirGrava+cArquivo)  
	MsgInfo("Dados gerados com sucesso. Arquivo: "+cDirGrava+cArquivo)
	If _nTipo = 2
	    If ValType(oDlg)=="O"
  		   oDlg:End()
  		EndIf   
	EndIf	
Else
    If ! lImp
   	   MsgStop("Nใo ha dados para a gera็ใo da carteirinha.")
   	Endif   
EndIf	
Close Dados
Ferase(cTrb+".DBF")

Return({lOK,{nQtd}})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณUPLSGET   บAutor  ณRafael M. Quadrotti บ Data ณ  02/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Apresenta cGetFile para selecao do arquivo.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UPLSGET()
	cDirPls := cGetFile("*.*","Selecione o diret๓rio",0,"SERVIDOR\",.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY)  
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณUPLSRETGETบAutor  ณRafael M. Quadrotti บ Data ณ  02/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o diretorio para geracao do arquivo                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UPLSRETGET()
Return cDirPls

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณPLSM02TEXTบAutor  ณRafael M. Quadrotti บ Data ณ  02/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna as mensagens para impressao.                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ Esta funcao executa uma selecao em tres tabelas para       บฑฑ
ฑฑบ          ณ encontrar a msg relacionada ao PRODUTO.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLSM02TEXT(	nTipo	,cCodInt	,cCodEmp	,cConEmp,;
							cSubCon	,cMatric	,cBase	)//cBase = Ano+mes
Local cQuery  	 := ""
Local cNTable1   := "" // Nome da tabela no SQL
Local cNTable2   := "" // Nome da tabela no SQL
Local cNTable3   := "" // Nome da tabela no SQL
Local aMsg		 := {} // Array de mensagens

DbSelectArea("BH1")
DbSetOrder(2)
cNTable1 := RetSqlName("BH1")
cNTable2 := RetSqlName("BA3")
cNTable3 := RetSqlName("BH2")

cQuery := "SELECT BH1.* ,BH2.* ,BA3.BA3_CODPLA,BA3.BA3_FILIAL,BA3.BA3_CODINT,BA3.BA3_CODEMP,BA3.BA3_MATRIC,BA3.BA3_CONEMP,BA3.BA3_VERCON,BA3.BA3_SUBCON,BA3.BA3_VERSUB "
cQuery += "FROM " +cNTable1+ " BH1 , " +cNTable2 +" BA3 , " +cNTable3 +" BH2 "

//BH1
cQuery += "WHERE BH1.BH1_FILIAL='"	+	xFilial("BH1")		+	"'    AND "
cQuery += "		 BH1.BH1_CODINT='"	+	cCodInt				+	"'    AND "
cQuery += "		 BH1.BH1_TIPO='"	+	Transform(nTipo,"9")+	"'    AND "
If !Empty(cCodEmp)
	cQuery += "(( '"+cCodEmp +"' BETWEEN BH1.BH1_EMPDE   AND BH1.BH1_EMPATE) OR (BH1.BH1_EMPATE='' AND BH1.BH1_EMPDE='') ) AND "
EndIf
If !Empty(cConEmp)
	cQuery += "(( '"+cConEmp +"' BETWEEN BH1.BH1_CONDE   AND BH1.BH1_CONATE)  OR (BH1.BH1_CONATE='' AND BH1.BH1_CONDE='') ) AND "
EndIf
If !Empty(cSubCon)
	cQuery += "(('"+cSuBCon +"' BETWEEN BH1.BH1_SUBDE   AND BH1.BH1_SUBATE)  OR (BH1.BH1_SUBATE='' AND BH1.BH1_SUBDE='') ) AND "
EndIf
If !Empty(cMatric)
	cQuery += "(('"+cMatric +"' BETWEEN BH1.BH1_MATDE   AND BH1.BH1_MATATE)  OR (BH1.BH1_MATATE='' AND BH1.BH1_MATDE='') ) AND "
EndIf
If !Empty(cBase)
	cQuery += "(('"+cBase   +"' BETWEEN BH1.BH1_BASEIN AND BH1.BH1_BASEFI) OR (BH1.BH1_BASEIN='' AND BH1.BH1_BASEFI='') ) AND "
EndIf
//BA3 PARA ENCONTRAR O PLANO
cQuery += "		 BA3.BA3_FILIAL='"	+	xFilial("BA3")	+	"'    AND "
cQuery += "		 BA3.BA3_CODINT='"	+	cCodInt  		+	"'    AND "
cQuery += "		 BA3.BA3_CODEMP='"	+	cCodEmp  		+	"'    AND "
cQuery += "		 BA3.BA3_MATRIC='"	+	cMatric  		+	"'    AND "
cQuery += "		((BA3.BA3_CODPLA BETWEEN BH1.BH1_PLAINI AND BH1.BH1_PLAFIM) OR (BH1.BH1_PLAINI='' AND BH1.BH1_PLAFIM='') ) AND "

//BH2 MENSAGENS PARA IMPRESSAO
cQuery += "		 BH2.BH2_FILIAL = '"	+	xFilial("BH2")	+	"'    AND "
cQuery += "		 BH2.BH2_CODIGO = BH1.BH1_CODIGO  AND "


cQuery += "		BH1.D_E_L_E_T_<>'*' AND BA3.D_E_L_E_T_<>'*' AND BH2.D_E_L_E_T_<>'*' "
cQuery += "ORDER BY " + BH1->(IndexKey())
DbSelectArea("BH2")

PLSQuery(cQuery,"MSG")

If MSG->(Eof())
	MSG->(DbCloseArea())
	Aadd(aMSG,"")
Else
	While 	!Eof()
		Aadd(aMSG,MSG->BH2_MSG01)
		DbSkip()
	End
	MSG->(DbCloseArea())
EndIf

Return aMsg


