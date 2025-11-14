#include "apvt100.ch"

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CRC041     ³ Autor ³ Adriano Marion      ³ Data ³ 01/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transfere pallet para retrabalho devolucao cliente..       ³±±
±±³          ³ Baseado no CRC040                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³11/03/10³Projeto Cadastro de Linhas de Producao        ³±±
±±³Alberto        ³22/07/11³Chamado 220493- Corrigir a data de geracao da ³±±
±±³               ³        ³op, pois se fosse gerada entre a meia noite e ³±±
±±³               ³        ³as 6 horas da manha, a data da producao       ³±±
±±³               ³        ³estava ficando anterior a data de emissao da  ³±±
±±³               ³        ³OP.                                           ³±±
±±³Alex Borges    ³07/03/16³ Chamado 342124. Projeto A011/15. Alteração do³±±
±±³               ³        ³ tratamento do retrabalho.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/03/16³ Chamado 343208. mudanca do vtalert fora do   ³±± 
±±³               ³        ³ Begin Transaction.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³23/03/16³ Chamado 343971. Altera da data de emissao da ³±±
±±³               ³        ³ requisicao para mesma regra da geracao de    ³±±
±±³               ³        ³ etiqueta.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³Fernando Silva ³26/05/18³ Chamado 379714. Erro LPCP107 autoexplde no   ³±±
±±³               ³        ³ ao array de geração de OP                    ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Fernando Silva ³28/05/18³ Chamado 379708. Exibição do numero da op     ³±±
±±³               ³        ³ depois da geração da OP pelo acd             ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CRC041

Local cEti      := space(10)
Local bkey09,bkey01,bkey24

PRIVATE cNumOP   := CriaVar("C2_NUM")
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
EndIf*/ //Alex Borges - 07/03/16 - Chamado 342124

vtsetkey(01,bkey01)
vtsetkey(09,bkey09)
vtsetkey(24,bkey24)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GeraOP     ³ Autor ³ Adriano Marion      ³ Data ³ 01/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Ordem de Producao                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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

// Procura numero de op disponivel no arquivo
SC2->(dbSetOrder(1))
while SC2->(dbSeek(xFilial("SC2")+cNumOP+"01"))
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
Endif */ // Alex Borges - 07/03/16 - Chamado 342124

lMSErroAuto := .F.
lMSHelpAuto := .T.

VTMSG("Gerando OP...",1)

aMata650  := {{"C2_NUM"      ,cNumOP           ,NIL},;
{"C2_ITEM"     ,"01"             ,NIL},;
{"C2_SEQUEN"   ,"001"            ,NIL},;
{"C2_PRODUTO"  ,cProduto         ,NIL},;
{"C2_LOCAL"    ,"01"             ,NIL},;
{"C2_CLINHA"   ,cLinha           ,NIL},;
{"C2_CTURNO"   ,cTurno           ,NIL},;
{"C2_QUANT"    ,nTot             ,NIL},;
{"C2_UM"       ,"MI"             ,NIL},;
{"C2_DATPRI"   ,U_RetData()      ,NIL},;//{"C2_DATPRI"   ,dDataBase        ,NIL},;  //Alberto -22/07/11- Correcao da data 
{"C2_DATPRF"   ,U_RetData()      ,NIL},;//{"C2_DATPRF"   ,dDataBase        ,NIL},;  //Alberto -22/07/11- Correcao da data 
{"C2_EMISSAO"  ,U_RetData()      ,NIL},;//{"C2_EMISSAO"  ,dDataBase        ,NIL},;  //Alberto -22/07/11- Correcao da data 
{"C2_TPOP"     ,"F"              ,NIL},;
{"C2_REVISAO"  ,"001"            ,NIL},;
{"C2_CRWTM"    ,"014"            ,NIL},;
{"AUTEXPLODE"  ,"S"              ,NIL}} //379714.A - 25/05/2018 - Fernando Silva REATIVADO FUNÇÃO ERRO GERAÇÃO DE OP 

//MsExecAuto({|x|mata650(x)},aMata650) // Alex Borges - 07/03/16 - Chamado 342124
msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)

If lMSErroAuto
	VTBEEP(2)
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
	U_GeraEmpOP(.T.,cNumOP)
							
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
				
				//VTALERT( "OP " +Alltrim(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)+" gerada com sucesso." , "OP GERADA" , .T. )  // Ricardo Lima - 11/03/16

				aEtiquetas := {}
				aList      := {}
				VtRestore(,,,,aSave)
				
			EndIf
		Next
	EndIf		
EndIf

/*aEval(aList,{|x| aadd(aTemp,x[1])})

U_CRCGrPA1(cNumOP+"01001",aTemp,"E")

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
VtRestore(,,,,aSave)  */ // Alex Borges - 07/03/16 - Chamado 342124

End Transaction
  
If !lMsErroAuto   // 379708.a - 26/05/2018 - Fernando Silva - Teste com !lMsErroAuto diferente para apresentar o numero da OP quando lMsErroAuto for difente de .T.
  VTALERT( "OP " +Alltrim(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)+" gerada com sucesso." , "OP GERADA" , .T. )  // Ricardo Lima - 11/03/16
endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRC040VldEt³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Validar a digitacao da etiqueta                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		       ³±±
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
If CB0->CB0_TM <> "015"
	VTBEEP(2)
	VTALERT("Somente etiquetas 015 (Devolucao de Cliente) devem ser lidas nessa rotina.","AVISO",.T.,4000)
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
±±³PROGRAMA: ³ Informa   ³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Monta Browse para Consulta das Localizacoes das Etiquetas   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³15032006³Posicionada a tabela CB0 para verificacao se a ³±±
±±³               ³        ³etiqueta e TM diferente de 005                 ³±±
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
±±³PROGRAMA: ³ Estorna   ³AUTOR: ³ Fernando Alves        ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Solicita Etiqueta para Estorno                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³15032006³Posicionada a tabela CB0 para verificacao se a ³±±
±±³               ³        ³etiqueta e TM diferente de 005                 ³±±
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
±±³PROGRAMA: ³ VldEstorno ³AUTOR: ³ Fernando Alves       ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Valida Estorno da Etiqueta Escolhida                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³15032006³Posicionada a tabela CB0 para verificacao se a ³±±
±±³               ³        ³etiqueta e TM diferente de 005                 ³±±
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
±±³PROGRAMA: ³ Ajuda      ³AUTOR: ³ Fernando Alves       ³ Data ³ 31/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao para Ajuda no RF                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Acd - Crown Embalagens CBV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe Geraldo³15032006³Posicionada a tabela CB0 para verificacao se a ³±±
±±³               ³        ³etiqueta e TM diferente de 005                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ajuda()

VTALERT("CTRL+I Informacao CTRL+X Estorna CTRL+A Ajuda","AJUDA")

Return
