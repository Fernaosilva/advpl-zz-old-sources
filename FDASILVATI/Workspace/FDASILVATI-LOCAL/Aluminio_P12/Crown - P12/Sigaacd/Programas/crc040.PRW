#include "apvt100.ch"
#include "protheus.ch"
                         
#DEFINE POSPRODUTO  1
#DEFINE POSQTD      2
#DEFINE POSNOTA     4
#DEFINE POSSERIE    5
#DEFINE POSFORNECE  6
#DEFINE POSLOJA     7
#DEFINE POSLOCALI   9
#DEFINE POSLOCAL   10
#DEFINE POSOP      11
#DEFINE POSNUMSEQ  12

//ÚÄÄÄÄÄAÄTÄEÄNÄCÄAÄOÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Antes de rodar as funcoes verifique se contem os requisitos:              ³
//³01-Campo                                                                  ³
//³CB0_OPRET    C   11   0   OP DE RETRABALHO                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	   ³ CRC040     ³ Autor ³ Fernando Alves      ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o   ³ Transfere pallet para retrabalho                           ³±±
±±³            ³ Os produtos que foram destinados a HFI podem ser retraba-  ³±±
±±             ³ lhados, sendeo enderecados a localizacao de sucatas atraves³±±
±±             ³ desta rotina, com a geracao de uma nova Ordem de Producao. ³±±
±±             ³ Anteriormente a etiqeuta HFI eh transferida para o endereco³±±
±±             ³ de retrabalho. Apos o apontamento da producao uma nova eti-³±±
±±             ³ queta eh gerada.                                           ³±±
±±³Parametros  ³ MV_ALMOHFI - Almoxarifado usado no HFI                     ³±±
±±³            ³ MV_ALMOSUC - Almoxarifado do Retrabalho                    ³±±
±±³            ³ MV_LOCAHFI - Localizacao do HFI                            ³±±
±±³            ³ MV_LOCASUC - Localizacao do Almoxarifado de Retrabalho     ³±±
±±³            ³ MV_LOCATMP - Localizacao Temporaria Alm. 01 p/ Transferen. ³±±
±±³            ³ MV_PRODSUC - Codigo do Produto na Area de Retrabalho       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	       ³ Crown Cork                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³25/08/06³Qtd padrao para Ops de retrabalho na CEA           ³±±
±±³Katia       ³13/07/07³Nao converte Produto acabado                       ³±±
±±³Marion      ³01/10/07³Travar 1 OP de retrabalho para cada palete         ³±±
±±³Alberto     ³03/01/08³Permitir apontar linha 3 quando for Manaus         ³±±
±±³Marion      ³27/10/08³Projeto Aruma                                      ³±±
±±³Luiz Cesar  ³11/03/10³Projeto Cadastro de Linhas de Producao             ³±±
±±³Alberto     ³20/10/14³Projeto A007/13-chamado 279402. Criacao de variavel³±±
±±³            ³        ³para corrigir erro apos atualicao da build.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³19/08/15³ CH:329255, Exibe alerta caso o produto esteja     ³±±
±±³            ³        ³ bloqueado para novas op's                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³24/02/16³ Chamado 342124. Projeto A011/15. Alteração do     ³±±
±±³            ³        ³ tratamento do retrabalho.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³11/03/16³ Chamado 343208. mudanca do vtalert fora do        ³±± 
±±³            ³        ³ Begin Transaction.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³23/03/16³ Chamado 343971. Altera da data de emissao da      ³±±
±±³            ³        ³ requisicao para mesma regra da geracao de         ³±±
±±³            ³        ³ etiqueta.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³03/07/17³ Chamado 362811. Protheus 12. Estava apresentando  ³±± 
±±³            ³        ³ error.log na chamada do empenho.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
User Function CRC040

Local cEti      := space(10)
Local bkey09,bkey01,bkey24

PRIVATE cNumOP    := CriaVar("C2_NUM")
PRIVATE aEtiqueta := {}
PRIVATE aList     := {}
PRIVATE cProduto  := ""
PRIVATE cAlmoxSUC := GetNewPar("MV_ALMOSUC","40")
PRIVATE cTmpLocal := padr(GetNewPar("MV_LOCATMP","T01"),15)
PRIVATE cLocalSUC := padr(GetNewPar("MV_LOCASUC","P40"),15)
PRIVATE cAlmoxHFI := GetNewPar("MV_ALMOHFI","98")
PRIVATE cHFILocal := padr(GetNewPar("MV_LOCAHFI","T98"),15)
PRIVATE cProdSuc  := padr(GetNewPar("MV_PRODSUC","SUCATALATA"),15)
PRIVATE aEtiquetas:= {}
PRIVATE cLinha   := " "
PRIVATE cTurno   := " "
PRIVATE _lOPok   := .F.
PRIVATE lmata712 := .F.  //Alberto - 20/10/14- Projeto A007/13 - CHAMADO 27940 
 
bkey09 := VTSetKey(09,{|| Informa()})
bkey01 := VTSetKey(01,{|| Ajuda()})
bKey24 := VTSetKey(24,{|| Estorna()})   // CTRL+X

While .t.
	cEti := space(10)
	cLinha   := " "
	cTurno   := " "
	VTCLEAR
	@ 0,0 VTSAY "Retrabalho"
	
    // Luiz Cesar - 11/03/2010 - Inserido Cadastro de Linhas de producao PBH
	@ 2,0 VTSAY 'Linha:' VTGET cLinha PICTURE "@!" F3 "PBH" VALID ExistCpo("PBH",cLinha)
	
	@ 3,0 VTSAY 'Turno:' VTGET cTurno PICTURE "@!" VALID cTurno $ "A|B|C|D|1|2|3"
	@ 4,0 VTSAY 'Etiqueta:'
	@ 5,0 VTGET cEti PICT "@!"  VALID VTLastkey() == 5 .or. CRC040VldEt(cEti)
	VTREAD
	
	If vtLastKey() == 27
		If len(aList) == 1 .and. VTYesNo('Confirma retrabalho palete ' + aList[1][1] + ' ?','Atencao')
			GeraOP()
		EndIf
		Exit
	EndIf
End

//Chama Funcao para gerar as Ops Intermediarias/Empenhos pois no Protheus 11 nao funciona mais o AUTEXPLODE
/*If _lOPok
	U_GeraEmpOP(.T.,cNumOP)
EndIf*/ //Alex Borges - 24/02/16 - Chamado 342124

vtsetkey(01,bkey01)
vtsetkey(09,bkey09)
vtsetkey(24,bkey24)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GeraOP     ³ Autor ³ Fernando Alves      ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia e Geracao de OP                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork        	    						          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function GeraOP()

Local aMata650 := {}
Local cTexto   := "Data: "+dtoc(dDataBase)+" Hora: "+dtoc(dDataBase)+chr(13)+chr(10)
Local aSave    := VTSAVE()
Local nX       := 0
Local aTemp    := {}
Local nTot     := 0
Local lErro    := .F.
Local aErro    :={}
Local cTMRequi := GETMV("CE_TMRETR")
Private lMSErroAuto := .F.


//Procura numero de op disponivel no arquivo
SC2->(dbSetOrder(1))
While SC2->(dbSeek(xFilial("SC2")+cNumOP+"01"))
	cNumOP := Soma1(cNumOP)
End

Begin Transaction

nTot += aEtiqueta[POSQTD]

/*// Transfere produtos para area de retrabalho
For nX := 1 to Len(aEtiquetas)

	VTMSG("Transferindo...",1)
	VTMSG(replicate('.',(nX/Len(aEtiquetas))*20),2)
	aEtiqueta := aClone(aEtiquetas[nX])

	CB0->(dbSetOrder(1))
	CB0->(dbSeek(xFilial("CB0")+aList[nX,1]))
	
	If !U_CRCTra(aEtiqueta,cAlmoxHFI,cHFILocal,cAlmoxSUC,cLocalSUC,cProdSuc,CB0->CB0_CODETI)
		VTBEEP(2)
		VTALERT("Houve problema na transferencia","ATENCAO",.T.)
		DisarmTransaction()
		Break
	Endif

	RecLock('CB0',.F.)
		CB0->CB0_CCAREA := "R"
	CB0->(MsUnLock())

	M->PA2_CODETI := aList[nX,1]
	M->PA2_DESSAI := "2"

	U_CRCGrPA2("SAIDAHFI")

	nTot += aEtiqueta[POSQTD]

Next

If SM0->M0_CODIGO+SM0->M0_CODFIL == "3301"
	_aArea := GetArea()

	If SB1->B1_TIPO <> 'PA'
		DbSelectArea("SB5")
		DbSetOrder(1)
		If DbSeek(xFilial("SB5") + cProduto)
			_nDif := (nTot / SB5->B5_QPA) + 1
			nTot  := Int(_nDif) * SB5->B5_QPA
		Endif
	Endif

	RestArea(_aArea)
Endif */ // Alex Borges - 24/02/16 - Chamado 342124

lMSErroAuto := .F.
lMSHelpAuto := .T.

VTMSG("Gerando OP...",1)
// Ricardo Lima - 23/03/16
aMata650  := {{"C2_NUM"      ,cNumOP           ,NIL},;
			  {"C2_ITEM"     ,"01"             ,NIL},;
			  {"C2_SEQUEN"   ,"001"            ,NIL},;
			  {"C2_PRODUTO"  ,cProduto         ,NIL},;
			  {"C2_LOCAL"    ,"01"             ,NIL},;
			  {"C2_CLINHA"   ,cLinha           ,NIL},;
			  {"C2_CTURNO"   ,cTurno           ,NIL},;
			  {"C2_QUANT"    ,nTot             ,NIL},;
			  {"C2_UM"       ,"MI"             ,NIL},;
			  {"C2_DATPRI"   ,/*dDataBase*/U_RetData() ,NIL},;
			  {"C2_DATPRF"   ,/*dDataBase*/U_RetData() ,NIL},;
			  {"C2_EMISSAO"  ,/*dDataBase*/U_RetData() ,NIL},;
			  {"C2_TPOP"     ,"F"              ,NIL},;
			  {"C2_REVISAO"  ,"001"            ,NIL},;
			  {"C2_CRWTM"    ,"004"            ,NIL},;
			  {"AUTEXPLODE"  ,"S"              ,NIL}}

//MsExecAuto({|x|mata650(x)},aMata650)
msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)

If lMSErroAuto
	VTALERT("Falha na geracao da OP para retrabalho.","AVISO",.T.,4000)
	VTDispFile(NomeAutoLog(),.t.)
	VtKeyboard(Chr(20))  // zera o get
	VtRestore(,,,,aSave)
	DisarmTransaction()
	Break
	Return .F.
Else
	lMSErroAuto := .F.
	lMSHelpAuto := .T.
	
	//Chama Funcao para gerar as Ops Intermediarias/Empenhos pois no Protheus 11 nao funciona mais o AUTEXPLODE
	//U_GeraEmpOP(.T.,cNumOP)
							
	If lMsErroAuto
		VTALERT("Falha na geracao do empenho.","AVISO",.T.,4000)
		VTDispFile(NomeAutoLog(),.t.)
		VtKeyboard(Chr(20))  // zera o get
		VtRestore(,,,,aSave)
		DisarmTransaction()
		Break
		Return .F.
	Else
	
		For nX := 1 to Len(aEtiquetas)
			
			dbSelectArea("CB0")
			CB0->(dbSetOrder(1))
			CB0->(dbSeek(xFilial("CB0")+aList[nX,1]))
			
			VTMSG("Gerando Requisicao...",1)
			
			// Ricardo Lima - 23/03/16			
			_aMata:= {{"D3_TM"     ,cTMRequi                                     ,nil},;
			          {"D3_COD"    ,CB0->CB0_CODPRO                              ,nil},;
			          {"D3_QUANT"  ,CB0->CB0_QTDE                                ,nil},;
			          {"D3_LOCAL"  ,cAlmoxHFI                                    ,nil},;
			          {"D3_LOCALIZ",cHFILocal 		                             ,nil},;
			          {"D3_OP"     ,SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN      ,nil},;
			          {"D3_ETIQ"   ,CB0->CB0_CODETI                              ,nil},;
			          {"D3_EMISSAO",/*dDataBase*/ U_RetData()                    ,nil}}
			        
			lMSErroAuto := .F.
			lMSHelpAuto := .T.
			
			MSEXECAUTO({|x|MATA240(x)},_aMata,3)
			
			If lMsErroAuto
				VTALERT("Falha na requisicao para retrabalho.","AVISO",.T.,4000)
				VTDispFile(NomeAutoLog(),.t.)
				VtKeyboard(Chr(20))  // zera o get
				VtRestore(,,,,aSave)
				DisarmTransaction()
				Break
				Return .F.
			Else
			    If CB0->(Reclock("CB0",.F.))
					CB0->CB0_NFSAI  := SD3->D3_DOC
					CB0->CB0_SERIES := "RET"
					CB0->CB0_CCAREA := "R"
					CB0->(msUnlock())
				EndIF
				
				M->PA2_CODETI := aList[nX,1]
				M->PA2_DESSAI := "2"
		
				U_CRCGrPA2("SAIDAHFI")
		
				nTot += aEtiqueta[POSQTD]
				
				aTemp := {}
				aEval(aList,{|x| aadd(aTemp,x[1])})
				
				U_CRCGrPA1(cNumOP+"01001",aTemp,"E")
				
				//VTALERT( "OP " +Alltrim(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)+" gerada com sucesso." , "OP GERADA" , .T. ) // Ricardo Lima - 11/03/16

				aEtiquetas := {}
				aList      := {}
				VtRestore(,,,,aSave)
				
			EndIf
		Next
	EndIf		
EndIf

/*aTemp := {}
aEval(aList,{|x| aadd(aTemp,x[1])})

U_CRCGrPA1(cNumOP+"01001",aTemp,"E")
End Transaction

If lMsErroAuto
	VTDispFile(NomeAutoLog(),.t.)
	VtKeyboard(Chr(20))  // zera o get
	VtRestore(,,,,aSave)
	Return .t.
EndIf

//VTBEEP(3)
//VTALERT("OP: "+cNumOP+"01001, foi gerada com sucesso.","OP GERADA",.T.)
aEtiquetas := {}
aList      := {}
VtRestore(,,,,aSave)  */

End Transaction

If !lMsErroAuto
  VTALERT( "OP " +Alltrim(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)+" gerada com sucesso." , "OP GERADA" , .T. ) // Ricardo Lima - 11/03/16
endif

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRC040VldEt³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Validar a digitacao da etiqueta                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³15032006³Posicionada a tabela CB0 para verificacao se a ³±±
±±³               ³        ³etiqueta e TM diferente de 005                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CRC040VldEt(cEti)

If Empty(cEti)
	Return .f.
EndIf

_xArea := {}
_xArea := Getarea()

dbSelectArea("CB0")
dbSetOrder(1)
dbSeek(xFilial("CB0")+ALLTRIM(cEti))

If CB0->CB0_TM $ "005/015"
	VTBEEP(2)
	VTALERT("Etiqueta 005/015 nao pode ser lida nessa rotina. Favor utlizar a rotina de retrabalho Dev. cliente.","AVISO",.T.,4000)
	VtKeyBoard(chr(20))
	Return .f.
EndIf

// RICARDO LIMA - 19/08/15
dbSelectArea("SB1")
dbSetOrder(1)
IF dbSeek(xFilial("SB1") + CB0->CB0_CODPRO )
 IF SB1->B1_A_BLQOP = 'S'
  	VTBEEP(2)
	VTALERT("o Produto: " + ALLTRIM(SB1->B1_COD) + ", está Bloqueado para Geração de Novas OP's, Consulte o Setor Comercial.","AVISO",.T.,4000)
	VtKeyBoard(chr(20))
	Return .f.
 ENDIF
ENDIF
//

RestArea(_xArea)

If aScan(aList,{|x| x[1] == cEti}) > 0
	VTBEEP(2)
	VTALERT("Etiqueta ja foi lida.","AVISO",.T.,4000)
	VtKeyBoard(chr(20))
	Return .f.
EndIf

aEtiqueta := CBRetEti(cEti,"01")

If Empty(aEtiqueta)
	VTBEEP(2)
	VTALERT("Etiqueta invalida.","AVISO",.T.,2000)
	VtKeyBoard(chr(20))
	Return .f.
EndIF

If aEtiqueta[POSLOCAL] # cAlmoxHFI
	VTBEEP(2)
	VTALERT("Pallet deve ser enviado para HFI e depois para retrabalho.","AVISO",.T.,4000)
	VtKeyBoard(chr(20))
	Return .f.
EndIf

If len(aList) > 0
	VTBEEP(2)
	VTALERT("Somente 1 etiqueta deve ser lida para cada Retrabalho.","AVISO",.T.,4000)
	VtKeyBoard(chr(20))
	Return .f.
EndIf

If !U_CRCArea('RETRABALHO',cEti)
	VtKeyBoard(chr(20))
	Return .f.
EndIf

If empty(cProduto)
	cProduto := aEtiqueta[POSPRODUTO]
Endif

If cProduto # aEtiqueta[POSPRODUTO]
	VTBEEP(2)
	VTALERT("Produto diferente do informado inicialmente.","AVISO",.T.,5000)
	VtKeyBoard(chr(20))
	Return .f.
EndIf

aadd(aList,{cEti,aEtiqueta[POSLOCALI]})
aadd(aEtiquetas,aEtiqueta)
VtKeyBoard(chr(20))

Return .f.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Informa    ³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao de Auxilio - Utilizada pela CRC040                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Informa()

Local aCab  := {"Etiqueta","Localizacao Original"}
Local aSize := {15,21}
Local aSave := VTSAVE()

VtClear()
VTaBrowse(0,0,7,19,aCab,aList,aSize)
VtRestore(,,,,aSave)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Estorna    ³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Estonro de Leitura                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Estorna()

Local aTela
Local cEtiqueta

aTela := VTSave()
VTClear()

cEtiqueta := Space(20)

@ 00,00 VtSay Padc("Estorno da Leitura",VTMaxCol())
@ 02,00 VtSay "Etiqueta:"
@ 03,00 VtGet cEtiqueta pict "@!" Valid VldEstorno(cEtiqueta)
VtRead
vtRestore(,,,,aTela)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Informa    ³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao de Auxilio - Utilizada pela CRC040                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VldEstorno(cEtiqueta)

Local nPos,cKey,nQtd,cProd,nPosID

If Empty(cEtiqueta)
	Return .f.
EndIF

nPos := Ascan(aList, {|x| AllTrim(x[1]) == AllTrim(cEtiqueta)})

If nPos == 0
	VTBeep(2)
	VTALERT("Etiqueta nao encontrada","AVISO",.T.,4000)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

If ! VTYesNo("Confirma o estorno desta Etiqueta?","Atencao",.t.)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

aDel(aList,nPos)
aSize(aList,Len(aList)-1)
aDel(aEtiquetas,nPos)
aSize(aEtiquetas,Len(aEtiquetas)-1)
VtKeyboard(Chr(20))  // zera o get

Return .f.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ Ajuda     ³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao de Auxilio - Utilizada pela CRC040                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ajuda()

VTALERT("CTRL+I Informacao CTRL+X Estorna CTRL+A Ajuda","AJUDA")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ GeraEmpOP ³AUTOR: ³ Felipe Geraldo        ³ Data ³ 22/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao que gera OPs Intermediarias / Empenhos pois no P11   ³±±
±±³			 ³ nao eh possivel mais passar o parametro AUTEXPLODE nos para-³±± 
±±³			 ³ da msexecauto da MATA650 (Geracao de OP)					   ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Parametros:												   ³±±
±±³			 ³ -> Parametro 1 - Obrigatorio = Logico - Falso se for via ACD³±±
±±³			 ³ / Verdadeiro se for via smartclient	               		   ³±±
±±³			 ³ -> Parametro 2 - NAO Obrigatorio = Caracter - Numero da OP, ³±±
±±³			 ³ se for via ACD eh importante enviar esse parametro		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GeraEmpOP(_lTelnet,_cNumOP)

//Variaveis Locais
Local _aAreaAnt := GetArea()
Local _lGerar   := .T.
Local _nOps     := 0

//Variaveis Prvadas Obrigatórios para execução da Rotina MA650Process() - Nao remover
Private l650Auto  := .F.
Private lConsTerc := .T.
Private lConsNPT  := .T.
Private aOPOpc 	  := {}
Private aOpc1     := {}
Private aOpc7     := {}
Private aDataOpc  := {}
Private aDataOpc1 := {}
Private aDataOpc7 := {}
Private lZrHeader := .T.  //Alberto - 20/10/14- Projeto A007/13 - CHAMADO 27940
Private lmata712  := .F.  //Alberto - 20/10/14- Projeto A007/13 - CHAMADO 27940 

//Inicializacao de Variaveis
Default _lTelnet := .F.
Default _cNumOP  := ""

If _lTelnet //Se for via coletor/telnet
	VTMSG("Aguarde, gerando empenhos",1)
	a650RegOPI(@_lGerar, @_nOps) 
	MA650Process(,_nOps)
	If ALLTRIM(funname()) <> 'U_CRC040' .OR. ALLTRIM(funname()) <> 'U_CRC041'// Alex Borges - 24/02/16 - Chamado 342124
		VTBEEP(3)
		//VTALERT( "OP: " + _cNumOP + "01001, foi gerada com sucesso." , "OP GERADA" , .T. )
	EndIf
Else //Se for via smartclient
	a650RegOPI(@_lGerar, @_nOps) 
	Processa({|_lEnd| MA650Process(@_lEnd,_nOps)},"Aguarde, gerando Empenhos..." , "Atualizando Ordens de Produção",.F.)
EndIf

Return nil
